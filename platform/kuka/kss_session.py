"""Bounded calls on the vendor Robot and handlers owned by a commissioned WrosDeployer site."""
import ctypes as C
from concurrent.futures import Future, TimeoutError as FutureTimeout
import threading
import time


class Status(C.Structure):
    _fields_ = [('code', C.c_uint32), ('message', C.c_char * 256)]


class Values(C.Structure):
    _fields_ = [('counter', C.c_uint64), ('integral', C.c_int64), ('scalar', C.c_double),
                ('values', C.c_double * 255), ('parameter', C.c_uint32), ('size', C.c_uint32),
                ('index', C.c_uint16), ('channel', C.c_uint8), ('gpio_kind', C.c_uint8),
                ('digital', C.c_uint8)]


def integer(value, low, high):
    if type(value) is not int or not low <= value <= high:
        raise ValueError("KUKA SDK integer outside the declared range")
    return value


class Session:
    def __init__(self, library, robot, owner, handlers=None):
        if not robot or owner is None:
            raise ValueError('a live commissioned KUKA Robot owner is required')
        self.library, self.robot, self.owner, self.handlers = library, robot, owner, handlers
        self.lock = threading.Lock()
        self.expired = threading.Event()
        self.call = library.u2ros_kuka_call
        self.call.argtypes = [C.c_void_p, C.c_void_p, C.c_char_p, C.POINTER(Values), C.c_uint32,
                              C.POINTER(Status), C.POINTER(Values)]
        self.call.restype = C.c_int

    def retire(self, timeout):
        """Prevent new calls and report when it is safe for the site to release this Robot."""
        self.expired.set()
        if not self.lock.acquire(timeout=max(0.0, min(float(timeout), threading.TIMEOUT_MAX))):
            return False
        self.lock.release()
        return True

    def invoke(self, symbol, request, deadline):
        inputs, result, data = Values(), Status(), Values()
        if symbol in ('GetLastMotionState', 'GetControlSignal'):
            inputs.channel = integer(request['channel'], 0, 255)
            inputs.index = integer(request['index'], 0, 65535)
            if symbol == 'GetControlSignal':
                values = request['values']
                if len(values) > len(inputs.values) or type(request['digital']) is not bool:
                    raise ValueError("invalid KUKA control signal")
                inputs.size = len(values)
                inputs.values[:inputs.size] = values
                inputs.digital = request['digital']
                inputs.integral = integer(request['integral'], -(1 << 63), (1 << 63) - 1)
                inputs.scalar = request['scalar']
        else:
            parameter = {'StartControlling':'control_mode', 'SwitchControlMode':'control_mode',
                         'ReceiveMotionState':'timeout_ms', 'SetCycleTime':'cycle_time'}.get(symbol)
            if set(request) != ({parameter} if parameter else set()):
                raise ValueError('unexpected KUKA SDK request fields')
            if parameter:
                inputs.parameter = integer(request[parameter], 0, (1 << 32) - 1)

        if self.expired.is_set():
            raise TimeoutError("KUKA SDK session requires recommissioning")
        wait = (deadline - time.monotonic_ns()) / 1e9
        if wait <= 0 or not self.lock.acquire(timeout=min(wait, threading.TIMEOUT_MAX)):
            raise TimeoutError('KUKA SDK deadline')
        # A controller can disappear during a vendor call. Keep its native objects alive and
        # keep new work out of this Robot while the independent site watchdog handles the loss.
        if self.expired.is_set():
            self.lock.release()
            raise TimeoutError('KUKA SDK session requires recommissioning')
        future = Future()
        def execute():
            try:
                remaining = (deadline - time.monotonic_ns()) // 1_000_000
                if remaining < 1:
                    raise TimeoutError('KUKA SDK deadline')
                rc = self.call(self.robot, self.handlers, symbol.encode('ascii'), C.byref(inputs),
                               min(remaining, (1 << 32)-1), C.byref(result), C.byref(data))
                if rc:
                    raise OSError(rc, 'KUKA SDK invocation failed')
                if time.monotonic_ns() >= deadline:
                    self.expired.set()
                    raise TimeoutError('KUKA SDK result expired')
                future.set_result(None)
            except BaseException as exc:
                future.set_exception(exc)
            finally:
                self.lock.release()

        # Field access and counters are local to the C++ object, while a management call
        # can wait indefinitely in vendor code even when the vendor API accepts no timeout.
        if symbol in ('getIpoc', 'getDelay', 'GetLastMotionState', 'GetControlSignal', 'HasMonitoringSubscription'):
            execute()
        else:
            try:
                threading.Thread(target=execute, name='kuka-sdk-call', daemon=True).start()
            except BaseException:
                self.lock.release()
                raise
        try:
            future.result(timeout=max(0, (deadline-time.monotonic_ns())/1e9))
        except (FutureTimeout, TimeoutError):
            self.expired.set()
            raise TimeoutError('KUKA SDK deadline; recommission this Robot') from None

        if symbol == 'HasMonitoringSubscription':
            return {'active': bool(result.code)}
        if symbol in ('getIpoc', 'getDelay'):
            return {'value': data.counter}
        status = {'return_code': result.code, 'message': result.message.decode('utf-8')}
        if symbol not in ('GetLastMotionState', 'GetControlSignal'):
            return status
        gpio = {'gpio_kind': data.gpio_kind, 'digital': bool(data.digital),
                'integral': data.integral, 'scalar': data.scalar}
        if symbol == 'GetLastMotionState':
            return dict(gpio, values=data.values[:data.size])
        return dict(status, **gpio)
