"""Check both public stages against GitHub's primary and secondary download limits."""
import argparse
import io
import runpy
from pathlib import Path
from unittest import mock
import urllib.error
import urllib.request


class Responses:
    def __init__(self, replies):
        self.replies = iter(replies)
        self.count = 0

    def open(self, request, timeout):
        self.count += 1
        reply = next(self.replies)
        if isinstance(reply, bytes):
            return io.BytesIO(reply)
        status, headers, body = reply
        raise urllib.error.HTTPError(request.full_url, status, "GitHub", headers, io.BytesIO(body))


def exercise(stage):
    fetch = runpy.run_path(str(stage))["read_github"]
    request = urllib.request.Request("https://api.github.com/repos/UlteSoft/uwvm2-ros-sdk-v2/git/blobs/" + "0" * 40)
    reset = (403, {"X-RateLimit-Remaining": "0", "X-RateLimit-Reset": "1676"}, b"")
    secondary = (429, {"Retry-After": "75"}, b"")
    for replies, expected in (
            ([reset, b"verified input"], [677]),
            ([secondary, b"verified input"], [75]),
            ([(429, {}, b""), (429, {}, b""), b"verified input"], [60, 120])):
        endpoint = Responses(replies)
        with mock.patch("time.time", return_value=1000), mock.patch("time.sleep") as sleep:
            assert fetch(endpoint, request, lambda response: response.read()) == b"verified input"
            assert [call.args[0] for call in sleep.call_args_list] == expected
            assert endpoint.count == len(replies)
    endpoint = Responses([(403, {}, b"Forbidden")])
    with mock.patch("time.sleep") as sleep:
        try:
            fetch(endpoint, request, lambda response: response.read())
        except urllib.error.HTTPError as error:
            assert error.code == 403
        else:
            raise AssertionError("a permanent error must be reported")
        sleep.assert_not_called()
    endpoint = Responses([reset, reset, reset])
    with mock.patch("time.time", return_value=1000), mock.patch("time.sleep") as sleep:
        try:
            fetch(endpoint, request, lambda response: response.read())
        except OSError as error:
            assert "retry in 677 seconds" in str(error)
        else:
            raise AssertionError("the final response must report the server's remaining wait")
        assert [call.args[0] for call in sleep.call_args_list] == [677, 677]


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True)
    sdk = parser.parse_args().sdk.resolve(strict=True)
    for name in ("install.py", "install/install.py"):
        exercise(sdk / name)
        print(f"{name}: 5 rate-limit scenarios passed")
