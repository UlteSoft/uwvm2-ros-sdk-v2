"""A synchronous transport for the generated Spot gRPC stubs.

Bind each approved RPC path to an independent attachment exchange. An exchange
takes a single attachment body and a remaining timeout in seconds. It must
enforce its own attachment rights, deadline, limits and driver interlocks.
There is no endpoint discovery, device connection or implicit fallback.
"""

from __future__ import annotations

import json
import math
import threading
import time
from pathlib import Path

if __package__:
    from .spot import MAX_FRAME, Spot
else:
    from spot import MAX_FRAME, Spot


class AttachmentChannel:
    """Synchronous stub calls with ordered streams. No futures, metadata or TLS options."""

    def __init__(self, exchanges, *, version="spot-sdk@5.2.0", timeout=30):
        self._sdk = Spot(version)
        self._timeout = self._duration(timeout)
        routes = json.loads(Path(__file__).with_name("routes.json").read_bytes())
        self._routes = {
            r["endpoint"]: r
            for r in routes.values()
            if r["version"] == version and r.get("transport") == "grpc"
        }
        self._bound = {}
        for path, send in exchanges.items():
            if path not in self._routes or self._routes[path]["policy"] == "operator":
                raise PermissionError(path)
            if not callable(send):
                raise TypeError(path)
            self._bound[path] = (send, threading.Lock())

    @staticmethod
    def _duration(value):
        if type(value) not in (float, int) or value <= 0 or not math.isfinite(value):
            raise ValueError("a finite positive timeout is required")
        return value

    def _factory(self, path, stream, request_serializer, response_deserializer, _registered_method=False):
        # Generated stubs construct all their methods up front. Unbound calls
        # must be rejected on invocation, including calls without an iterator.
        route = self._routes.get(path)
        if route and stream != route["stream"]:
            raise ValueError("RPC cardinality mismatch")
        if not callable(request_serializer) or not callable(response_deserializer):
            raise TypeError("missing protobuf codec")

        def call(request, timeout=None):
            if path not in self._bound:
                raise PermissionError(path)
            transport, guard = self._bound[path]
            deadline = time.monotonic() + (self._timeout if timeout is None else self._duration(timeout))

            def send(body):
                remaining = deadline - time.monotonic()
                if remaining <= 0:
                    raise TimeoutError(path)
                if len(body) > MAX_FRAME:
                    raise ValueError("oversize request")
                reply = transport(body, remaining)
                if not isinstance(reply, bytes) or len(reply) > MAX_FRAME or not reply or reply[0]:
                    raise ValueError("invalid attachment response")
                if time.monotonic() > deadline:
                    raise TimeoutError(path)
                return reply[1:]

            def encode(item):
                # Verify the descriptor and the selected release before invoking
                # the generated serializer. A type with the same wire layout is insufficient.
                if not hasattr(item, "DESCRIPTOR"):
                    raise TypeError(route["request"])
                self._sdk.encode(route["request"], item)
                return request_serializer(item)

            def decode(data):
                result = response_deserializer(data)
                self._sdk.encode(route["response"], result)
                return result

            if not stream:
                return decode(send(b"\0" + encode(request)))
            items = self._items(stream, request, send, encode, decode, guard, transport)
            if stream & 2:
                return items
            try:
                first = next(items, None)
                if first is None or next(items, None) is not None:
                    raise ValueError("expected a single RPC response")
                return first
            finally:
                items.close()

        return call

    @staticmethod
    def _items(stream, request, send, encode, decode, guard, transport):
        if not guard.acquire(blocking=False):
            raise RuntimeError("stream is already in use")
        active = False
        try:
            opening = b"" if stream & 1 else encode(request)
            if send(b"\0\1" + opening) != b"\0":
                raise ValueError("stream open was not acknowledged")
            active = True
            source = iter(request) if stream & 1 else None
            pending = None
            while True:
                if source is not None:
                    if pending is None:
                        try:
                            pending = b"\0\2" + encode(next(source))
                        except StopIteration:
                            pending = b"\0\4"
                    status = send(pending)
                    if status == b"\0":
                        if pending == b"\0\4":
                            source = None
                        pending = None
                        if source is not None and not stream & 2:
                            continue
                    elif status != b"\3":
                        raise ValueError("invalid stream acknowledgement")
                response = send(b"\0\3")
                if response[:1] == b"\1":
                    yield decode(response[1:])
                elif response == b"\2":
                    active = False
                    if source is not None:
                        raise ValueError("stream closed before all requests were accepted")
                    return
                elif response != b"\3":
                    raise ValueError("invalid receive status")
                elif pending is not None or source is None:
                    time.sleep(0.001)
        finally:
            try:
                if active:
                    # Close an abandoned stream even after its call deadline.
                    # Never replace an existing transport error with cleanup failure.
                    try:
                        transport(b"\0\5", 0.1)
                    except Exception:
                        pass
            finally:
                guard.release()

    def unary_unary(self, path, *args, **kwargs):
        return self._factory(path, 0, *args, **kwargs)

    def stream_unary(self, path, *args, **kwargs):
        return self._factory(path, 1, *args, **kwargs)

    def unary_stream(self, path, *args, **kwargs):
        return self._factory(path, 2, *args, **kwargs)

    def stream_stream(self, path, *args, **kwargs):
        return self._factory(path, 3, *args, **kwargs)
