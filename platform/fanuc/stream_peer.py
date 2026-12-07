"""Stream Motion on a connected, site-provisioned datagram descriptor."""
import importlib
import os
import socket
import time
from fanuc import Fanuc, HERE, catalog

class StreamEndpoint:
    def __init__(self, key, *, sock=None, interlock=None):
        self.route = catalog(HERE / 'routes.json')[key]
        if self.route['transport'] != 'stream-motion':
            raise ValueError('not a FANUC Stream Motion contract')
        self.api = Fanuc(self.route['version'])
        self.layout = self.api.stream_packets[self.route['type']]
        self.lock = interlock
        if self.route['requires_interlock'] and self.lock is None:
            self.lock = importlib.import_module('uwros_fanuc_interlock')
        self.socket = sock if sock is not None else socket.socket(fileno=os.dup(int(os.environ['FANUC_STREAM_FD'])))
        try:
            if self.socket.getsockopt(socket.SOL_SOCKET, socket.SO_TYPE) != socket.SOCK_DGRAM:
                raise ValueError('a connected datagram descriptor is required')
            self.socket.getpeername()
        except BaseException:
            self.socket.close()
            raise

    def arm_device_watchdog(self, data, deadline):
        value = self.api._unframe(self.route['request'], data)
        return self.lock.arm(self.route['endpoint'], value, deadline)

    def safe_stop(self):
        self.lock.stop(self.route['endpoint'])

    def transact(self, data, deadline):
        timeout = (deadline - time.monotonic_ns()) / 1e9
        if timeout <= 0:
            raise TimeoutError('expired Stream Motion deadline')
        self.socket.settimeout(timeout)
        if self.route['role'] == 'read':
            if data:
                raise ValueError('state request must be empty')
            packet, _, flags, _ = self.socket.recvmsg(self.layout['size'])
            if flags & socket.MSG_TRUNC:
                raise ValueError('oversized Stream Motion packet')
            self.api.validate_packet(self.route['type'], packet, network=True)
            return b'\0' + packet
        if not data or data[0] != 0:
            raise ValueError('invalid FANUC command frame')
        packet = memoryview(data)[1:]
        self.api.validate_packet(self.route['type'], packet, network=True)
        if self.socket.send(packet) != len(packet):
            raise OSError('incomplete FANUC datagram')
        return b''

    def close(self):
        self.socket.close()
