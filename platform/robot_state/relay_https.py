"""One-shot mTLS delivery for committed Robot State inbox records."""
import argparse
import hashlib
import http.client
import json
import os
from pathlib import Path
import re
import ssl
import sys
from urllib.parse import urlsplit

if __name__ == "__main__" and not __package__:
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from robot_state.delivery import commit, decode
from robot_state.unattended import (_receipt_object, absolute, check, encode, ownership,
                                    private_read)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def arguments(parser):
    parser.add_argument("--url", required=True)
    for option in ("tls-root", "identity", "key", "state"):
        parser.add_argument("--" + option, type=absolute, required=True)


class Channel:
    """Connect only to the configured HTTPS endpoint, without proxies or redirects."""

    def __init__(self, url, tls_root, identity, key):
        check(url.isascii() and all(32 < ord(c) < 127 for c in url) and
              not any(c in url for c in ("?", "#", "@", "\\")), "expected an HTTPS URL without credentials")
        self.url = urlsplit(url)
        check(self.url.scheme == "https" and self.url.hostname and self.url.port != 0 and
              self.url.path.startswith("/") and not self.url.path.startswith("//"), "invalid HTTPS endpoint")
        for path in (tls_root, identity, key):
            with ownership(path.parent, inspect_only=True):
                private_read(path)
        ca = private_read(tls_root)
        self.binding = digest(encode([url, digest(ca)]))
        ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
        ctx.minimum_version = ssl.TLSVersion.TLSv1_2
        ctx.hostname_checks_common_name = False
        ctx.load_verify_locations(cadata=ca.decode("ascii"))
        ctx.load_cert_chain(identity, key, password=lambda: b"")
        self.context = ctx

    def post(self, payload, request_type, response_type, request_id, *, est=False):
        headers = {"Content-Type": request_type, "Accept": response_type,
                   "Idempotency-Key": request_id, "Connection": "close"}
        if est:
            headers["Content-Transfer-Encoding"] = "base64"
        connection = http.client.HTTPSConnection(self.url.hostname, self.url.port, context=self.context, timeout=None)
        try:
            connection.request("POST", self.url.path, payload, headers)
            with connection.getresponse() as response:
                meta = response.headers
                check(response.status == 200 and len(meta.get_all("Content-Type", [])) == 1 and
                      meta.get_content_type() == response_type and "Content-Encoding" not in meta,
                      "unexpected endpoint response")
                if est:
                    check(meta.get_param("smime-type") == "certs-only" and
                          meta.get("Content-Transfer-Encoding", "").lower() == "base64", "expected EST certs-only")
                return response.read()
        finally:
            connection.close()


def dispatch(channel, queue, state):
    """Never overwrite inbox evidence. A failed event remains eligible for retry."""
    delivered = skipped = 0
    failure = None
    check(queue != state, "receipt directory must be separate")
    with ownership(queue, inspect_only=True), ownership(state) as fd:
        for path in sorted(queue.iterdir()):
            if re.fullmatch(r"\.incoming-[0-9a-f]{32}", path.name):
                continue
            try:
                data = private_read(path)
                event = decode(data)
                key = event["event_id"]
                check(path.name == key + ".json" and event["event"] == "FAIL" and data == encode(event),
                      "inconsistent inbox record")
                ack = {"schema": "wros-duty-ack/1", "event_id": key, "sha256": digest(data)}
                receipt = encode({"endpoint": channel.binding, "ack": ack})
                if os.path.lexists(state / path.name):
                    check(private_read(state / path.name) == receipt, "receipt conflict")
                    skipped += 1
                    continue
                reply = channel.post(data, "application/json", "application/json", key)
                check(json.loads(reply, object_pairs_hook=_receipt_object) == ack, "receipt mismatch")
                commit(state, fd, path.name, receipt)
                delivered += 1
            except (OSError, http.client.HTTPException, ValueError, RuntimeError) as error:
                # A rejected record must not starve unrelated alerts in this batch.
                failure = error
        if failure is not None:
            raise failure
    return {"acknowledged": delivered, "previously_acknowledged": skipped}


def run(args):
    return dispatch(Channel(args.url, args.tls_root, args.identity, args.key), args.queue, args.state)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    arguments(parser)
    parser.add_argument("--queue", type=absolute, required=True)
    options = parser.parse_args()
    try:
        print(json.dumps(run(options)))
    except Exception as error:
        print("DELIVERY_UNCONFIRMED", type(error).__name__, file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
