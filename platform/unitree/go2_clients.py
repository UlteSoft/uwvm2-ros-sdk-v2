"""Go2 RPC clients for SDK2 Python revision 814556d15970.

An exchange receives (service, version, operation, JSON text, no_reply).
Use a separately provisioned, permission-checked exchange for the client.
It returns a status for one-way calls, and (status, JSON text) otherwise.
These clients neither initialize DDS nor change the guest import policy.
"""

import json


class _Client:
    def __init__(self, exchange):
        if not callable(exchange):
            raise TypeError("an authorized exchange is required")
        self._exchange = exchange

    def _request(self, operation, values=None, *, one_way=False, key=None):
        packet = json.dumps(values if values is not None else {}, allow_nan=False)
        result = self._exchange(self.service, self.version, operation, packet, one_way)
        if one_way:
            return result
        status, body = result
        if key is None:
            return status
        return status, None if status else json.loads(body)[key]


class SportClient(_Client):
    service = "sport"
    version = "1.0.0.1"

    def Euler(self, roll, pitch, yaw):
        return self._request(1007, dict(x=roll, y=pitch, z=yaw))

    def Move(self, vx, vy, vyaw):
        return self._request(1008, dict(x=vx, y=vy, z=vyaw), one_way=True)

    def SpeedLevel(self, level):
        return self._request(1015, dict(data=level))

    def SwitchJoystick(self, on):
        return self._request(1027, dict(data=on))

    def AutoRecoverySet(self, enabled):
        return self._request(2054, dict(data=enabled))

    def AutoRecoveryGet(self):
        return self._request(2055, key="data")


def _sport_method(name, op, needs_flag):
    if needs_flag:

        def invoke(self, flag):
            return self._request(op, dict(data=flag))
    else:

        def invoke(self):
            return self._request(op)

    invoke.__name__ = name
    invoke.__qualname__ = "SportClient." + name
    return invoke


_NO_ARGS = {
    "Damp": 1001,
    "BalanceStand": 1002,
    "StopMove": 1003,
    "StandUp": 1004,
    "StandDown": 1005,
    "RecoveryStand": 1006,
    "Sit": 1009,
    "RiseSit": 1010,
    "Hello": 1016,
    "Stretch": 1017,
    "Content": 1020,
    "Dance1": 1022,
    "Dance2": 1023,
    "Scrape": 1029,
    "FrontFlip": 1030,
    "FrontJump": 1031,
    "FrontPounce": 1032,
    "Heart": 1036,
    "LeftFlip": 2041,
    "BackFlip": 2043,
    "FreeWalk": 2045,
    "StaticWalk": 1061,
    "TrotRun": 1062,
    "SwitchAvoidMode": 2058,
}
_FLAGS = {
    "Pose": 1028,
    "FreeBound": 2046,
    "FreeJump": 2047,
    "FreeAvoid": 2048,
    "ClassicWalk": 2049,
    "WalkUpright": 2050,
    "CrossStep": 2051,
    "HandStand": 2044,
}
for _name, _op in {**_NO_ARGS, **_FLAGS}.items():
    setattr(SportClient, _name, _sport_method(_name, _op, _name in _FLAGS))


class VuiClient(_Client):
    service = "vui"
    version = "1.0.0.1"

    def SetSwitch(self, enable):
        return self._request(1001, dict(enable=enable))

    def GetSwitch(self):
        return self._request(1002, key="enable")

    def SetVolume(self, level):
        return self._request(1003, dict(volume=level))

    def GetVolume(self):
        return self._request(1004, key="volume")

    def SetBrightness(self, level):
        return self._request(1005, dict(brightness=level))

    def GetBrightness(self):
        return self._request(1006, key="brightness")


class ObstaclesAvoidClient(_Client):
    service = "obstacles_avoid"
    version = "1.0.0.2"

    def SwitchSet(self, on):
        return self._request(1001, dict(enable=on))

    def SwitchGet(self):
        return self._request(1002, key="enable")

    def UseRemoteCommandFromApi(self, isRemoteCommandsFromApi):
        return self._request(1004, dict(is_remote_commands_from_api=isRemoteCommandsFromApi))

    def _move(self, mode, x, y, yaw):
        return self._request(1003, dict(x=x, y=y, yaw=yaw, mode=mode), one_way=True)

    def Move(self, vx, vy, vyaw):
        return self._move(0, vx, vy, vyaw)

    def MoveToAbsolutePosition(self, vx, vy, vyaw):
        return self._move(2, vx, vy, vyaw)

    def MoveToIncrementPosition(self, vx, vy, vyaw):
        return self._move(1, vx, vy, vyaw)
