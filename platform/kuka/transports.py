"""Adapters for connected endpoints that a WrosDeployer site has already commissioned."""
import queue
import socket
import threading
import time
def remaining(deadline):
    if deadline == (1 << 63) - 1:
        return None
    if deadline > (1 << 63) - 1:
        raise ValueError("deadline outside the signed clock domain")
    seconds=(deadline-time.monotonic_ns())/1e9
    if seconds<=0:raise TimeoutError('KUKA endpoint deadline')
    return seconds
class Datagram:
    def __init__(self,connection,role,limit):
        if connection.family not in (socket.AF_INET,socket.AF_INET6) or connection.getsockopt(socket.SOL_SOCKET,socket.SO_TYPE)!=socket.SOCK_DGRAM:
            raise ValueError('KUKA native data requires a connected UDP socket')
        connection.getpeername()
        self.connection,self.role,self.limit=connection,role,limit
    def exchange(self,body,deadline):
        fd=self.connection;fd.settimeout(remaining(deadline))
        if self.role=='read':
            if body:raise ValueError('data-plane read expects no payload')
            result,ancillary,flags,peer=fd.recvmsg(self.limit)
            if flags&socket.MSG_TRUNC:raise ValueError('truncated KUKA datagram')
            return result
        if self.role!='publish' or not len(body)<=self.limit:raise ValueError('invalid KUKA data-plane write')
        if fd.send(body)!=len(body):raise OSError('incomplete KUKA datagram')
        return b''
    def close(self):pass  # The site lease owns the linked socket and its lifetime.

class Grpc:
    def __init__(self,channel,info):
        self.channel=channel;self.method=info['symbol'];self.streaming=info['server_stream']
        self.stream=None;self.worker=None;self.stopped=threading.Event();self.pending=queue.Queue(1)
        self.request=None
    def _pump(self):
        try:
            for item in self.stream:
                if not self._deliver((True,item)):return
        except Exception as err:self._deliver((False,err));return
        self._deliver((False,EOFError('KUKA gRPC event stream ended')))
    def _deliver(self,entry):
        while not self.stopped.is_set():
            try:self.pending.put(entry,timeout=.05);return True
            except queue.Full:pass
        return False
    def exchange(self,body,deadline):
        if not self.streaming:
            return self.channel.unary_unary(self.method)(body,timeout=remaining(deadline))
        if self.stream is None:
            remaining(deadline);self.request=bytes(body)
            self.stream=self.channel.unary_stream(self.method)(self.request)
            self.worker=threading.Thread(target=self._pump,daemon=True);self.worker.start()
        elif body!=self.request:raise ValueError('an active EAC event stream has a fixed subscription')
        try:success,item=self.pending.get(timeout=remaining(deadline))
        except queue.Empty:raise TimeoutError('KUKA gRPC event deadline') from None
        if not success:
            self.close()
            raise item
        return item
    def close(self):
        self.stopped.set()
        if self.stream is not None:self.stream.cancel()
        if self.worker is not None:self.worker.join(timeout=1)
