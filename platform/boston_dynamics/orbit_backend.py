"""Read-only Orbit v1 site peer. Credentials and HTTPS origin stay on the host."""
from http.client import HTTPSConnection
import json
import os
from pathlib import Path
import ssl
import time
from urllib.parse import quote, urlsplit

from spot import protobuf

PROFILE = "orbit-api@1.0.0"
ROBOTS = "/api/fleet/v1/robots"
WALKS = "/api/facilities/v1/site-walks"
LIST_ROBOTS = "/wros.orbit.v1.Fleet/ListRobots"
GET_ROBOT = "/wros.orbit.v1.Fleet/GetRobot"
LIST_WALKS = "/wros.orbit.v1.Facilities/ListSiteWalks"
MAX_JSON = 1 << 20


def remaining(deadline):
    if deadline == (1 << 63) - 1:
        return None
    if deadline > (1 << 63) - 1:
        raise ValueError("deadline outside the signed clock domain")
    left = (deadline - time.monotonic_ns()) / 1e9
    if left <= 0:
        raise TimeoutError("Orbit deadline expired")
    return left


def identifier(value):
    if (not isinstance(value, str) or not value or len(value.encode()) > 512
            or value in (".", "..") or any(c in value for c in "/\\")
            or not value.isprintable()):
        raise ValueError("invalid Orbit identifier")
    return value


def project(target, source, field):
    if not isinstance(source, dict):
        raise ValueError("expected an Orbit object")
    target.id = identifier(source.get("id"))
    label = source.get(field)
    if label is not None:
        if not isinstance(label, str) or len(label.encode()) > 4096:
            raise ValueError("invalid Orbit label")
        setattr(target, field, label)


class OrbitEndpoint:
    def __init__(self, route):
        self.method = route["endpoint"]
        if (route["version"] != PROFILE or route["transport"] != "orbit"
                or route["policy"] != "observe" or route["stream"]
                or self.method not in (LIST_ROBOTS, GET_ROBOT, LIST_WALKS)):
            raise ValueError("unrecognized Orbit route")
        self.parse = protobuf(route["request"], PROFILE).FromString
        self.response = protobuf(route["response"], PROFILE)
        origin = urlsplit(os.environ["ORBIT_URL"])
        if (origin.scheme != "https" or not origin.hostname or origin.username is not None
                or origin.path not in ("", "/") or origin.query or origin.fragment or origin.port == 0):
            raise ValueError("ORBIT_URL must be an HTTPS origin")
        self.host, self.port = origin.hostname, origin.port
        self.token_file = Path(os.environ["ORBIT_TOKEN_FILE"])
        self.context = ssl.create_default_context(cafile=os.environ.get("ORBIT_CA_FILE"))

    def _get(self, path, deadline):
        token = self.token_file.read_text(encoding="ascii").strip()
        if not token or not token.isprintable() or any(c.isspace() for c in token):
            raise ValueError("invalid Orbit token")
        # A fresh socket per request avoids carrying a partial reply across transactions.
        conn = HTTPSConnection(self.host, self.port, timeout=remaining(deadline), context=self.context)
        try:
            conn.request("GET", path, headers={"Authorization": "Bearer " + token,
                                                "Accept": "application/json"})
            reply = conn.getresponse()
            if reply.status != 200:
                raise OSError(f"Orbit HTTP status {reply.status}")
            if reply.headers.get_content_type() != "application/json":
                raise ValueError("expected Orbit JSON")
            if reply.length is not None and reply.length > MAX_JSON:
                raise ValueError("oversized Orbit response")
            data = bytearray()
            while True:
                wait = remaining(deadline)
                if conn.sock is not None:
                    conn.sock.settimeout(wait)
                part = reply.read1(min(65536, MAX_JSON + 1 - len(data)))
                if not part:
                    break
                data.extend(part)
                if len(data) > MAX_JSON:
                    raise ValueError("oversized Orbit response")
            if reply.length:
                raise ValueError("truncated Orbit response")
            remaining(deadline)
            return json.loads(data.decode("utf-8"))
        finally:
            conn.close()

    def transact(self, body, deadline):
        remaining(deadline)
        if not body or body[0] or len(body) > 1024:
            raise ValueError("invalid Orbit request frame")
        request = self.parse(bytes(body[1:]))
        request.DiscardUnknownFields()
        if request.SerializeToString(deterministic=True) != body[1:]:
            raise ValueError("noncanonical Orbit request")
        response = self.response()
        if self.method == GET_ROBOT:
            robot_id = identifier(request.id)
            data = self._get(ROBOTS + "/" + quote(robot_id, safe=""), deadline)
            project(response, data, "nickname")
            if response.id != robot_id:
                raise ValueError("Orbit robot id mismatch")
        else:
            limit, offset = request.limit or 25, request.offset
            if limit > 100:
                raise ValueError("Orbit limit exceeds 100")
            path, field = (WALKS, "name") if self.method == LIST_WALKS else (ROBOTS, "nickname")
            data = self._get(f"{path}?limit={limit}&offset={offset}", deadline)
            if not isinstance(data, dict):
                raise ValueError("expected an Orbit page")
            items, page = data.get("items"), data.get("page")
            if (not isinstance(items, list) or len(items) > limit or not isinstance(page, dict)
                    or any(type(page.get(k)) is not int for k in ("limit", "offset", "count"))
                    or page["offset"] != offset or not 0 < page["limit"] <= limit
                    or len(items) > page["limit"] or not 0 <= page["count"] <= 0xffffffff
                    or (items and offset + len(items) > page["count"])):
                raise ValueError("invalid Orbit page metadata")
            response.page.count = page["count"]
            response.page.limit = page["limit"]
            response.page.offset = offset
            for item in items:
                project(response.items.add(), item, field)
        remaining(deadline)
        return b"\0" + response.SerializeToString(deterministic=True)

    def close(self):
        pass
