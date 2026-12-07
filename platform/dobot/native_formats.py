# Command formatting derived from the three pinned Dobot-Arm clients. Licenses are installed alongside this file.
class Capture:
    def sendRecvMsg(self, value):
        return value

class FourAxisDashboard(Capture):

    def EnableRobot(self, *dynParams):
        string = 'EnableRobot('
        for i in range(len(dynParams)):
            if i == len(dynParams) - 1:
                string = string + str(dynParams[i])
            else:
                string = string + str(dynParams[i]) + ','
        string = string + ')'
        return self.sendRecvMsg(string)

    def DisableRobot(self):
        string = 'DisableRobot()'
        return self.sendRecvMsg(string)

    def ClearError(self):
        string = 'ClearError()'
        return self.sendRecvMsg(string)

    def ResetRobot(self):
        string = 'ResetRobot()'
        return self.sendRecvMsg(string)

    def SpeedFactor(self, speed):
        string = 'SpeedFactor({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def User(self, index):
        string = 'User({:d})'.format(index)
        return self.sendRecvMsg(string)

    def Tool(self, index):
        string = 'Tool({:d})'.format(index)
        return self.sendRecvMsg(string)

    def RobotMode(self):
        string = 'RobotMode()'
        return self.sendRecvMsg(string)

    def PayLoad(self, weight, inertia):
        string = 'PayLoad({:f},{:f})'.format(weight, inertia)
        return self.sendRecvMsg(string)

    def DO(self, index, status):
        string = 'DO({:d},{:d})'.format(index, status)
        return self.sendRecvMsg(string)

    def AccJ(self, speed):
        string = 'AccJ({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def AccL(self, speed):
        string = 'AccL({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def SpeedJ(self, speed):
        string = 'SpeedJ({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def SpeedL(self, speed):
        string = 'SpeedL({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def Arch(self, index):
        string = 'Arch({:d})'.format(index)
        return self.sendRecvMsg(string)

    def CP(self, ratio):
        string = 'CP({:d})'.format(ratio)
        return self.sendRecvMsg(string)

    def LimZ(self, value):
        string = 'LimZ({:d})'.format(value)
        return self.sendRecvMsg(string)

    def RunScript(self, project_name):
        string = 'RunScript({:s})'.format(project_name)
        return self.sendRecvMsg(string)

    def StopScript(self):
        string = 'StopScript()'
        return self.sendRecvMsg(string)

    def PauseScript(self):
        string = 'PauseScript()'
        return self.sendRecvMsg(string)

    def ContinueScript(self):
        string = 'ContinueScript()'
        return self.sendRecvMsg(string)

    def GetHoldRegs(self, id, addr, count, type=None):
        if type is not None:
            string = 'GetHoldRegs({:d},{:d},{:d},{:s})'.format(id, addr, count, type)
        else:
            string = 'GetHoldRegs({:d},{:d},{:d})'.format(id, addr, count)
        return self.sendRecvMsg(string)

    def SetHoldRegs(self, id, addr, count, table, type=None):
        if type is not None:
            string = 'SetHoldRegs({:d},{:d},{:d},{:d})'.format(id, addr, count, table)
        else:
            string = 'SetHoldRegs({:d},{:d},{:d},{:d},{:s})'.format(id, addr, count, table, type)
        return self.sendRecvMsg(string)

    def GetErrorID(self):
        string = 'GetErrorID()'
        return self.sendRecvMsg(string)

    def DOExecute(self, offset1, offset2):
        string = 'DOExecute({:d},{:d}'.format(offset1, offset2) + ')'
        return self.sendRecvMsg(string)

    def ToolDO(self, offset1, offset2):
        string = 'ToolDO({:d},{:d}'.format(offset1, offset2) + ')'
        return self.sendRecvMsg(string)

    def ToolDOExecute(self, offset1, offset2):
        string = 'ToolDOExecute({:d},{:d}'.format(offset1, offset2) + ')'
        return self.sendRecvMsg(string)

    def SetArmOrientation(self, offset1):
        string = 'SetArmOrientation({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def SetPayload(self, offset1, *dynParams):
        string = 'SetPayload({:f}'.format(offset1)
        for params in dynParams:
            string = string + ',' + str(params) + ','
        string = string + ')'
        return self.sendRecvMsg(string)

    def PositiveSolution(self, offset1, offset2, offset3, offset4, user, tool):
        string = 'PositiveSolution({:f},{:f},{:f},{:f},{:d},{:d}'.format(offset1, offset2, offset3, offset4, user, tool) + ')'
        return self.sendRecvMsg(string)

    def InverseSolution(self, offset1, offset2, offset3, offset4, user, tool, *dynParams):
        string = 'InverseSolution({:f},{:f},{:f},{:f},{:d},{:d}'.format(offset1, offset2, offset3, offset4, user, tool)
        for params in dynParams:
            string = string + repr(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def SetCollisionLevel(self, offset1):
        string = 'SetCollisionLevel({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def GetAngle(self):
        string = 'GetAngle()'
        return self.sendRecvMsg(string)

    def GetPose(self):
        string = 'GetPose()'
        return self.sendRecvMsg(string)

    def EmergencyStop(self):
        string = 'EmergencyStop()'
        return self.sendRecvMsg(string)

    def ModbusCreate(self, ip, port, slave_id, isRTU):
        string = 'ModbusCreate({:s},{:d},{:d},{:d}'.format(ip, port, slave_id, isRTU) + ')'
        return self.sendRecvMsg(string)

    def ModbusClose(self, offset1):
        string = 'ModbusClose({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def GetInBits(self, offset1, offset2, offset3):
        string = 'GetInBits({:d},{:d},{:d}'.format(offset1, offset2, offset3) + ')'
        return self.sendRecvMsg(string)

    def GetInRegs(self, offset1, offset2, offset3, *dynParams):
        string = 'GetInRegs({:d},{:d},{:d}'.format(offset1, offset2, offset3)
        for params in dynParams:
            string = string + params[0]
        string = string + ')'
        return self.sendRecvMsg(string)

    def GetCoils(self, offset1, offset2, offset3):
        string = 'GetCoils({:d},{:d},{:d}'.format(offset1, offset2, offset3) + ')'
        return self.sendRecvMsg(string)

    def SetCoils(self, offset1, offset2, offset3, offset4):
        string = 'SetCoils({:d},{:d},{:d}'.format(offset1, offset2, offset3) + ',' + repr(offset4) + ')'
        return self.sendRecvMsg(string)

    def DI(self, offset1):
        string = 'DI({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def ToolDI(self, offset1):
        string = 'DI({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def DOGroup(self, *dynParams):
        return self.sendRecvMsg('DOGroup(' + ','.join(map(str, dynParams)) + ')')

    def BrakeControl(self, offset1, offset2):
        string = 'BrakeControl({:d},{:d}'.format(offset1, offset2) + ')'
        return self.sendRecvMsg(string)

    def StartDrag(self):
        string = 'StartDrag()'
        return self.sendRecvMsg(string)

    def StopDrag(self):
        string = 'StopDrag()'
        return self.sendRecvMsg(string)

    def LoadSwitch(self, offset1):
        string = 'LoadSwitch({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def wait(self, t):
        string = 'wait({:d}'.format(t) + ')'
        return self.sendRecvMsg(string)

    def pause(self):
        string = 'pause()'
        return self.sendRecvMsg(string)

    def Continue(self):
        string = 'continue()'
        return self.sendRecvMsg(string)

class FourAxisMove(Capture):

    def MovJ(self, x, y, z, r, *dynParams):
        string = 'MovJ({:f},{:f},{:f},{:f}'.format(x, y, z, r)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def MovL(self, x, y, z, r, *dynParams):
        string = 'MovL({:f},{:f},{:f},{:f}'.format(x, y, z, r)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def JointMovJ(self, j1, j2, j3, j4, *dynParams):
        string = 'JointMovJ({:f},{:f},{:f},{:f}'.format(j1, j2, j3, j4)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def Jump(self, x, y, z, r, User=None, Tool=None, SpeedL=None, AccL=None, Start=None, End=None, ZLimit=None, auxJoint=None):
        string = 'Jump({:f},{:f},{:f},{:f}'.format(x, y, z, r)
        if User is not None:
            string = string + ',User={}'.format(User)
        if Tool is not None:
            string = string + ',Tool={}'.format(Tool)
        if SpeedL is not None:
            string = string + ',SpeedL={}'.format(SpeedL)
        if AccL is not None:
            string = string + ',AccL={}'.format(AccL)
        if Start is not None:
            string = string + ',Start={:f}'.format(Start)
        if End is not None:
            string = string + ',End={:f}'.format(End)
        if ZLimit is not None:
            string = string + ',ZLimit={:f}'.format(ZLimit)
        if auxJoint is not None:
            string = string + ',auxJoint={:f}'.format(auxJoint)
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelMovJ(self, x, y, z, r, *dynParams):
        string = 'RelMovJ({:f},{:f},{:f},{:f}'.format(x, y, z, r)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelMovL(self, offsetX, offsetY, offsetZ, offsetR, *dynParams):
        string = 'RelMovL({:f},{:f},{:f},{:f}'.format(offsetX, offsetY, offsetZ, offsetR)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def MovLIO(self, x, y, z, r, *dynParams):
        string = 'MovLIO({:f},{:f},{:f},{:f}'.format(x, y, z, r)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def MovJIO(self, x, y, z, r, *dynParams):
        string = 'MovJIO({:f},{:f},{:f},{:f}'.format(x, y, z, r)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def Arc(self, x1, y1, z1, r1, x2, y2, z2, r2, *dynParams):
        string = 'Arc({:f},{:f},{:f},{:f},{:f},{:f},{:f},{:f}'.format(x1, y1, z1, r1, x2, y2, z2, r2)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def Circle(self, x1, y1, z1, r1, x2, y2, z2, r2, count, *dynParams):
        string = 'Circle({:f},{:f},{:f},{:f},{:f},{:f},{:f},{:f},{:d}'.format(x1, y1, z1, r1, x2, y2, z2, r2, count)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def MoveJog(self, axis_id=None, *dynParams):
        if axis_id is not None:
            string = 'MoveJog({:s}'.format(axis_id)
        else:
            string = 'MoveJog('
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def Sync(self):
        string = 'Sync()'
        return self.sendRecvMsg(string)

    def RelMovJUser(self, offset_x, offset_y, offset_z, offset_r, user, *dynParams):
        string = 'RelMovJUser({:f},{:f},{:f},{:f}, {:d}'.format(offset_x, offset_y, offset_z, offset_r, user)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelMovLUser(self, offset_x, offset_y, offset_z, offset_r, user, *dynParams):
        string = 'RelMovLUser({:f},{:f},{:f},{:f}, {:d}'.format(offset_x, offset_y, offset_z, offset_r, user)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelJointMovJ(self, offset1, offset2, offset3, offset4, *dynParams):
        string = 'RelJointMovJ({:f},{:f},{:f},{:f}'.format(offset1, offset2, offset3, offset4)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def MovJExt(self, offset1, *dynParams):
        string = 'MovJExt({:f}'.format(offset1)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def SyncAll(self):
        string = 'SyncAll()'
        return self.sendRecvMsg(string)

class SixAxisV3Dashboard(Capture):

    def EnableRobot(self, load=0.0, centerX=0.0, centerY=0.0, centerZ=0.0):
        string = 'EnableRobot('
        if load != 0:
            string = string + '{:f}'.format(load)
            if centerX != 0 or centerY != 0 or centerZ != 0:
                string = string + ',{:f},{:f},{:f}'.format(centerX, centerY, centerZ)
        string = string + ')'
        return self.sendRecvMsg(string)

    def DisableRobot(self):
        string = 'DisableRobot()'
        return self.sendRecvMsg(string)

    def ClearError(self):
        string = 'ClearError()'
        return self.sendRecvMsg(string)

    def ResetRobot(self):
        string = 'ResetRobot()'
        return self.sendRecvMsg(string)

    def SpeedFactor(self, speed):
        string = 'SpeedFactor({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def User(self, index):
        string = 'User({:d})'.format(index)
        return self.sendRecvMsg(string)

    def Tool(self, index):
        string = 'Tool({:d})'.format(index)
        return self.sendRecvMsg(string)

    def RobotMode(self):
        string = 'RobotMode()'
        return self.sendRecvMsg(string)

    def PayLoad(self, weight, inertia):
        string = 'PayLoad({:f},{:f})'.format(weight, inertia)
        return self.sendRecvMsg(string)

    def DO(self, index, status):
        string = 'DO({:d},{:d})'.format(index, status)
        return self.sendRecvMsg(string)

    def DOExecute(self, offset1, offset2):
        string = 'DOExecute({:d},{:d}'.format(offset1, offset2) + ')'
        return self.sendRecvMsg(string)

    def ToolDO(self, offset1, offset2):
        string = 'ToolDO({:d},{:d}'.format(offset1, offset2) + ')'
        return self.sendRecvMsg(string)

    def ToolDOExecute(self, offset1, offset2):
        string = 'ToolDOExecute({:d},{:d}'.format(offset1, offset2) + ')'
        return self.sendRecvMsg(string)

    def AO(self, index, val):
        string = 'AO({:d},{:f})'.format(index, val)
        return self.sendRecvMsg(string)

    def AOExecute(self, index, val):
        string = 'AOExecute({:d},{:f})'.format(index, val)
        return self.sendRecvMsg(string)

    def AccJ(self, speed):
        string = 'AccJ({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def AccL(self, speed):
        string = 'AccL({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def SpeedJ(self, speed):
        string = 'SpeedJ({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def SpeedL(self, speed):
        string = 'SpeedL({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def Arch(self, index):
        string = 'Arch({:d})'.format(index)
        return self.sendRecvMsg(string)

    def CP(self, ratio):
        string = 'CP({:d})'.format(ratio)
        return self.sendRecvMsg(string)

    def LimZ(self, value):
        string = 'LimZ({:d})'.format(value)
        return self.sendRecvMsg(string)

    def SetArmOrientation(self, offset1):
        string = 'SetArmOrientation({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def PowerOn(self):
        string = 'PowerOn()'
        return self.sendRecvMsg(string)

    def RunScript(self, project_name):
        string = 'RunScript({:s})'.format(project_name)
        return self.sendRecvMsg(string)

    def StopScript(self):
        string = 'StopScript()'
        return self.sendRecvMsg(string)

    def PauseScript(self):
        string = 'PauseScript()'
        return self.sendRecvMsg(string)

    def ContinueScript(self):
        string = 'ContinueScript()'
        return self.sendRecvMsg(string)

    def GetHoldRegs(self, id, addr, count, type):
        string = 'GetHoldRegs({:d},{:d},{:d},{:s})'.format(id, addr, count, type)
        return self.sendRecvMsg(string)

    def SetHoldRegs(self, id, addr, count, table, type=None):
        if type is not None:
            string = 'SetHoldRegs({:d},{:d},{:d},{:s},{:s})'.format(id, addr, count, table, type)
        else:
            string = 'SetHoldRegs({:d},{:d},{:d},{:s})'.format(id, addr, count, table)
        return self.sendRecvMsg(string)

    def GetErrorID(self):
        string = 'GetErrorID()'
        return self.sendRecvMsg(string)

    def SetPayload(self, offset1, *dynParams):
        string = 'SetPayload({:f}'.format(offset1)
        for params in dynParams:
            string = string + str(params) + ','
        string = string + ')'
        return self.sendRecvMsg(string)

    def PositiveSolution(self, offset1, offset2, offset3, offset4, offset5, offset6, user, tool):
        string = 'PositiveSolution({:f},{:f},{:f},{:f},{:f},{:f},{:d},{:d}'.format(offset1, offset2, offset3, offset4, offset5, offset6, user, tool) + ')'
        return self.sendRecvMsg(string)

    def InverseSolution(self, offset1, offset2, offset3, offset4, offset5, offset6, user, tool, *dynParams):
        string = 'InverseSolution({:f},{:f},{:f},{:f},{:f},{:f},{:d},{:d}'.format(offset1, offset2, offset3, offset4, offset5, offset6, user, tool)
        for params in dynParams:
            string = string + repr(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def SetCollisionLevel(self, offset1):
        string = 'SetCollisionLevel({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def GetAngle(self):
        string = 'GetAngle()'
        return self.sendRecvMsg(string)

    def GetPose(self):
        string = 'GetPose()'
        return self.sendRecvMsg(string)

    def EmergencyStop(self):
        string = 'EmergencyStop()'
        return self.sendRecvMsg(string)

    def ModbusCreate(self, ip, port, slave_id, isRTU):
        string = 'ModbusCreate({:s},{:d},{:d},{:d}'.format(ip, port, slave_id, isRTU) + ')'
        return self.sendRecvMsg(string)

    def ModbusClose(self, offset1):
        string = 'ModbusClose({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def SetSafeSkin(self, offset1):
        string = 'SetSafeSkin({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def SetObstacleAvoid(self, offset1):
        string = 'SetObstacleAvoid({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def GetTraceStartPose(self, offset1):
        string = 'GetTraceStartPose({:s}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def GetPathStartPose(self, offset1):
        string = 'GetPathStartPose({:s}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def HandleTrajPoints(self, offset1):
        string = 'HandleTrajPoints({:s}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def GetSixForceData(self):
        string = 'GetSixForceData()'
        return self.sendRecvMsg(string)

    def SetCollideDrag(self, offset1):
        string = 'SetCollideDrag({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def SetTerminalKeys(self, offset1):
        string = 'SetTerminalKeys({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def SetTerminal485(self, offset1, offset2, offset3, offset4):
        string = 'SetTerminal485({:d},{:d},{:s},{:d}'.format(offset1, offset2, offset3, offset4) + ')'
        return self.sendRecvMsg(string)

    def GetTerminal485(self):
        string = 'GetTerminal485()'
        return self.sendRecvMsg(string)

    def TCPSpeed(self, offset1):
        string = 'TCPSpeed({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def TCPSpeedEnd(self):
        string = 'TCPSpeedEnd()'
        return self.sendRecvMsg(string)

    def GetInBits(self, offset1, offset2, offset3):
        string = 'GetInBits({:d},{:d},{:d}'.format(offset1, offset2, offset3) + ')'
        return self.sendRecvMsg(string)

    def GetInRegs(self, offset1, offset2, offset3, *dynParams):
        string = 'GetInRegs({:d},{:d},{:d}'.format(offset1, offset2, offset3)
        for params in dynParams:
            string = string + params[0]
        string = string + ')'
        return self.sendRecvMsg(string)

    def GetCoils(self, offset1, offset2, offset3):
        string = 'GetCoils({:d},{:d},{:d}'.format(offset1, offset2, offset3) + ')'
        return self.sendRecvMsg(string)

    def SetCoils(self, offset1, offset2, offset3, offset4):
        string = 'SetCoils({:d},{:d},{:d}'.format(offset1, offset2, offset3) + ',' + repr(offset4) + ')'
        return self.sendRecvMsg(string)

    def DI(self, offset1):
        string = 'DI({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def ToolDI(self, offset1):
        string = 'DI({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def DOGroup(self, *dynParams):
        return self.sendRecvMsg('DOGroup(' + ','.join(map(str, dynParams)) + ')')

    def BrakeControl(self, offset1, offset2):
        string = 'BrakeControl({:d},{:d}'.format(offset1, offset2) + ')'
        return self.sendRecvMsg(string)

    def StartDrag(self):
        string = 'StartDrag()'
        return self.sendRecvMsg(string)

    def StopDrag(self):
        string = 'StopDrag()'
        return self.sendRecvMsg(string)

    def LoadSwitch(self, offset1):
        string = 'LoadSwitch({:d}'.format(offset1) + ')'
        return self.sendRecvMsg(string)

    def wait(self, t):
        string = 'wait({:d})'.format(t)
        return self.sendRecvMsg(string)

    def pause(self):
        string = 'pause()'
        return self.sendRecvMsg(string)

    def Continue(self):
        string = 'continue()'
        return self.sendRecvMsg(string)

class SixAxisV3Move(Capture):

    def MovJ(self, x, y, z, rx, ry, rz, *dynParams):
        string = 'MovJ({:f},{:f},{:f},{:f},{:f},{:f}'.format(x, y, z, rx, ry, rz)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def MovL(self, x, y, z, rx, ry, rz, *dynParams):
        string = 'MovL({:f},{:f},{:f},{:f},{:f},{:f}'.format(x, y, z, rx, ry, rz)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def JointMovJ(self, j1, j2, j3, j4, j5, j6, *dynParams):
        string = 'JointMovJ({:f},{:f},{:f},{:f},{:f},{:f}'.format(j1, j2, j3, j4, j5, j6)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelMovJ(self, offset1, offset2, offset3, offset4, offset5, offset6, *dynParams):
        string = 'RelMovJ({:f},{:f},{:f},{:f},{:f},{:f}'.format(offset1, offset2, offset3, offset4, offset5, offset6)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelMovL(self, offsetX, offsetY, offsetZ, *dynParams):
        string = 'RelMovL({:f},{:f},{:f}'.format(offsetX, offsetY, offsetZ)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def MovLIO(self, x, y, z, a, b, c, *dynParams):
        string = 'MovLIO({:f},{:f},{:f},{:f},{:f},{:f}'.format(x, y, z, a, b, c)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def MovJIO(self, x, y, z, a, b, c, *dynParams):
        string = 'MovJIO({:f},{:f},{:f},{:f},{:f},{:f}'.format(x, y, z, a, b, c)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def Arc(self, x1, y1, z1, a1, b1, c1, x2, y2, z2, a2, b2, c2, *dynParams):
        string = 'Arc({:f},{:f},{:f},{:f},{:f},{:f},{:f},{:f},{:f},{:f},{:f},{:f}'.format(x1, y1, z1, a1, b1, c1, x2, y2, z2, a2, b2, c2)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def Circle3(self, x1, y1, z1, a1, b1, c1, x2, y2, z2, a2, b2, c2, count, *dynParams):
        string = 'Circle3({:f},{:f},{:f},{:f},{:f},{:f},{:f},{:f},{:f},{:f},{:f},{:f},{:d}'.format(x1, y1, z1, a1, b1, c1, x2, y2, z2, a2, b2, c2, count)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def ServoJ(self, j1, j2, j3, j4, j5, j6, t=0.1, lookahead_time=50, gain=500):
        string = 'ServoJ({:f},{:f},{:f},{:f},{:f},{:f},t={:f},lookahead_time={:f},gain={:f})'.format(j1, j2, j3, j4, j5, j6, t, lookahead_time, gain)
        return self.sendRecvMsg(string)

    def ServoJS(self, j1, j2, j3, j4, j5, j6):
        string = 'ServoJS({:f},{:f},{:f},{:f},{:f},{:f})'.format(j1, j2, j3, j4, j5, j6)
        return self.sendRecvMsg(string)

    def ServoP(self, x, y, z, a, b, c):
        string = 'ServoP({:f},{:f},{:f},{:f},{:f},{:f})'.format(x, y, z, a, b, c)
        return self.sendRecvMsg(string)

    def MoveJog(self, axis_id, *dynParams):
        string = 'MoveJog({:s}'.format(axis_id)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def StartTrace(self, trace_name):
        string = f'StartTrace({trace_name})'
        return self.sendRecvMsg(string)

    def StartPath(self, trace_name, const, cart):
        string = f'StartPath({trace_name}, {const}, {cart})'
        return self.sendRecvMsg(string)

    def StartFCTrace(self, trace_name):
        string = f'StartFCTrace({trace_name})'
        return self.sendRecvMsg(string)

    def Sync(self):
        string = 'Sync()'
        return self.sendRecvMsg(string)

    def RelMovJTool(self, offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz, tool, *dynParams):
        string = 'RelMovJTool({:f},{:f},{:f},{:f},{:f},{:f}, {:d}'.format(offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz, tool)
        for params in dynParams:
            string = string + ', SpeedJ={:d}, AccJ={:d}, User={:d}'.format(params[0], params[1], params[2])
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelMovLTool(self, offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz, tool, *dynParams):
        string = 'RelMovLTool({:f},{:f},{:f},{:f},{:f},{:f}, {:d}'.format(offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz, tool)
        for params in dynParams:
            string = string + ', SpeedJ={:d}, AccJ={:d}, User={:d}'.format(params[0], params[1], params[2])
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelMovJUser(self, offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz, user, *dynParams):
        string = 'RelMovJUser({:f},{:f},{:f},{:f},{:f},{:f}, {:d}'.format(offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz, user)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelMovLUser(self, offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz, user, *dynParams):
        string = 'RelMovLUser({:f},{:f},{:f},{:f},{:f},{:f}, {:d}'.format(offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz, user)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelJointMovJ(self, offset1, offset2, offset3, offset4, offset5, offset6, *dynParams):
        string = 'RelJointMovJ({:f},{:f},{:f},{:f},{:f},{:f}'.format(offset1, offset2, offset3, offset4, offset5, offset6)
        for params in dynParams:
            string = string + ',' + str(params)
        string = string + ')'
        return self.sendRecvMsg(string)

class SixAxisV4Dashboard(Capture):

    def _fmt(self, v):
        if isinstance(v, (list, tuple)):
            return '{' + ','.join([self._fmt(x) for x in v]) + '}'
        if isinstance(v, float):
            return '{:f}'.format(v)
        if isinstance(v, int):
            return '{:d}'.format(v)
        return str(v)

    def _build_cmd(self, name, *args, **kwargs):
        parts = []
        for a in args:
            parts.append(self._fmt(a))
        for k, v in kwargs.items():
            parts.append(f'{k}={self._fmt(v)}')
        return f'{name}(' + ','.join(parts) + ')'

    def EnableRobot(self, load=0.0, centerX=0.0, centerY=0.0, centerZ=0.0, isCheck=-1):
        string = 'EnableRobot('
        if load != 0:
            string = string + '{:f}'.format(load)
            if centerX != 0 or centerY != 0 or centerZ != 0:
                string = string + ',{:f},{:f},{:f}'.format(centerX, centerY, centerZ)
                if isCheck != -1:
                    string = string + ',{:d}'.format(isCheck)
        string = string + ')'
        return self.sendRecvMsg(string)

    def DisableRobot(self):
        string = 'DisableRobot()'
        return self.sendRecvMsg(string)

    def ClearError(self):
        string = 'ClearError()'
        return self.sendRecvMsg(string)

    def PowerOn(self):
        string = 'PowerOn()'
        return self.sendRecvMsg(string)

    def RunScript(self, project_name):
        string = 'RunScript({:s})'.format(project_name)
        return self.sendRecvMsg(string)

    def Stop(self):
        string = 'Stop()'
        return self.sendRecvMsg(string)

    def Pause(self):
        string = 'Pause()'
        return self.sendRecvMsg(string)

    def Continue(self):
        string = 'Continue()'
        return self.sendRecvMsg(string)

    def EmergencyStop(self, mode):
        string = 'EmergencyStop({:d})'.format(mode)
        return self.sendRecvMsg(string)

    def BrakeControl(self, axisID, value):
        string = 'BrakeControl({:d},{:d})'.format(axisID, value)
        return self.sendRecvMsg(string)

    def SpeedFactor(self, speed):
        string = 'SpeedFactor({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def User(self, index):
        string = 'User({:d})'.format(index)
        return self.sendRecvMsg(string)

    def SetUser(self, index, table):
        string = 'SetUser({:d},{:s})'.format(index, table)
        return self.sendRecvMsg(string)

    def CalcUser(self, index, matrix_direction, table):
        string = 'CalcUser({:d},{:d},{:s})'.format(index, matrix_direction, table)
        return self.sendRecvMsg(string)

    def Tool(self, index):
        string = 'Tool({:d})'.format(index)
        return self.sendRecvMsg(string)

    def SetTool(self, index, table):
        string = 'SetTool({:d},{:s})'.format(index, table)
        return self.sendRecvMsg(string)

    def CalcTool(self, index, matrix_direction, table):
        string = 'CalcTool({:d},{:d},{:s})'.format(index, matrix_direction, table)
        return self.sendRecvMsg(string)

    def SetPayload(self, load=0.0, X=0.0, Y=0.0, Z=0.0, name='F'):
        string = 'SetPayload('
        if name != 'F':
            string = string + '{:s}'.format(name)
        elif load != 0:
            string = string + '{:f}'.format(load)
            if X != 0 or Y != 0 or Z != 0:
                string = string + ',{:f},{:f},{:f}'.format(X, Y, Z)
        string = string + ')'
        return self.sendRecvMsg(string)

    def AccJ(self, speed):
        string = 'AccJ({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def AccL(self, speed):
        string = 'AccL({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def VelJ(self, speed):
        string = 'VelJ({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def VelL(self, speed):
        string = 'VelL({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def CP(self, ratio):
        string = 'CP({:d})'.format(ratio)
        return self.sendRecvMsg(string)

    def SetCollisionLevel(self, level):
        string = 'SetCollisionLevel({:d})'.format(level)
        return self.sendRecvMsg(string)

    def SetBackDistance(self, distance):
        string = 'SetBackDistance({:d})'.format(distance)
        return self.sendRecvMsg(string)

    def SetPostCollisionMode(self, mode):
        string = 'SetPostCollisionMode({:d})'.format(mode)
        return self.sendRecvMsg(string)

    def StartDrag(self):
        string = 'StartDrag()'
        return self.sendRecvMsg(string)

    def StopDrag(self):
        string = 'StopDrag()'
        return self.sendRecvMsg(string)

    def DragSensivity(self, index, value):
        string = 'DragSensivity({:d},{:d})'.format(index, value)
        return self.sendRecvMsg(string)

    def EnableSafeSkin(self, status):
        string = 'EnableSafeSkin({:d})'.format(status)
        return self.sendRecvMsg(string)

    def SetSafeSkin(self, part, status):
        string = 'SetSafeSkin({:d},{:d})'.format(part, status)
        return self.sendRecvMsg(string)

    def SetSafeWallEnable(self, index, value):
        string = 'SetSafeWallEnable({:d},{:d})'.format(index, value)
        return self.sendRecvMsg(string)

    def SetWorkZoneEnable(self, index, value):
        string = 'SetWorkZoneEnable({:d},{:d})'.format(index, value)
        return self.sendRecvMsg(string)

    def RobotMode(self):
        string = 'RobotMode()'
        return self.sendRecvMsg(string)

    def PositiveKin(self, J1, J2, J3, J4, J5, J6, user=-1, tool=-1):
        string = 'PositiveKin({:f},{:f},{:f},{:f},{:f},{:f}'.format(J1, J2, J3, J4, J5, J6)
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def InverseKin(self, X, Y, Z, Rx, Ry, Rz, user=-1, tool=-1, useJointNear=-1, JointNear=''):
        string = 'InverseKin({:f},{:f},{:f},{:f},{:f},{:f}'.format(X, Y, Z, Rx, Ry, Rz)
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if useJointNear != -1:
            params.append('useJointNear={:d}'.format(useJointNear))
        if JointNear != '':
            params.append('JointNear={:s}'.format(JointNear))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def GetAngle(self):
        string = 'GetAngle()'
        return self.sendRecvMsg(string)

    def GetPose(self, user=-1, tool=-1):
        string = 'GetPose('
        params = []
        state = True
        if user != -1:
            params.append('user={:d}'.format(user))
            state = not state
        if tool != -1:
            params.append('tool={:d}'.format(tool))
            state = not state
        if not state:
            return 'need to be set or not set at the same time. They are global user coordinate system and global tool coordinate system if not set'
        for i, param in enumerate(params):
            if i == len(params) - 1:
                string = string + param
            else:
                string = string + param + ','
        string = string + ')'
        return self.sendRecvMsg(string)

    def GetErrorID(self):
        string = 'GetErrorID()'
        return self.sendRecvMsg(string)

    def DO(self, index, status, time=-1):
        string = 'DO({:d},{:d}'.format(index, status)
        params = []
        if time != -1:
            params.append('{:d}'.format(time))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def DOInstant(self, index, status):
        string = 'DOInstant({:d},{:d})'.format(index, status)
        return self.sendRecvMsg(string)

    def GetDO(self, index):
        string = 'GetDO({:d})'.format(index)
        return self.sendRecvMsg(string)

    def DOGroup(self, *index_value):
        string = 'DOGroup({:d}'.format(index_value[0])
        for ii in index_value[1:]:
            string = string + ',' + str(ii)
        string = string + ')'
        return self.sendRecvMsg(string)

    def GetDOGroup(self, *index_value):
        string = 'GetDOGroup({:d}'.format(index_value[0])
        for ii in index_value[1:]:
            string = string + ',' + str(ii)
        string = string + ')'
        return self.sendRecvMsg(string)

    def ToolDO(self, index, status):
        string = 'ToolDO({:d},{:d})'.format(index, status)
        return self.sendRecvMsg(string)

    def ToolDOInstant(self, index, status):
        string = 'ToolDOInstant({:d},{:d})'.format(index, status)
        return self.sendRecvMsg(string)

    def GetToolDO(self, index):
        string = 'GetToolDO({:d})'.format(index)
        return self.sendRecvMsg(string)

    def AO(self, index, value):
        string = 'AO({:d},{:f})'.format(index, value)
        return self.sendRecvMsg(string)

    def AOInstant(self, index, value):
        string = 'AOInstant({:d},{:f})'.format(index, value)
        return self.sendRecvMsg(string)

    def GetAO(self, index):
        string = 'GetAO({:d})'.format(index)
        return self.sendRecvMsg(string)

    def DI(self, index):
        string = 'DI({:d})'.format(index)
        return self.sendRecvMsg(string)

    def DIGroup(self, *index_value):
        string = 'DIGroup({:d}'.format(index_value[0])
        for ii in index_value[1:]:
            string = string + ',' + str(ii)
        string = string + ')'
        return self.sendRecvMsg(string)

    def ToolDI(self, index):
        string = 'ToolDI({:d})'.format(index)
        return self.sendRecvMsg(string)

    def AI(self, index):
        string = 'AI({:d})'.format(index)
        return self.sendRecvMsg(string)

    def ToolAI(self, index):
        string = 'ToolAI({:d})'.format(index)
        return self.sendRecvMsg(string)

    def SetTool485(self, index, parity='', stopbit=-1, identify=-1):
        string = 'SetTool485({:d}'.format(index)
        params = []
        if parity != '':
            params.append(parity)
        if string != -1:
            params.append('{:d}'.format(stopbit))
            if identify != -1:
                params.append('{:d}'.format(identify))
        elif identify != -1:
            params.append('1,{:d}'.format(identify))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def SetToolPower(self, status, identify=-1):
        string = 'SetToolPower({:d}'.format(status)
        params = []
        if identify != -1:
            params.append('{:d}'.format(identify))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def SetToolMode(self, mode, type, identify=-1):
        string = 'SetToolMode({:d},{:d}'.format(mode, type)
        params = []
        if identify != -1:
            params.append('{:d}'.format(identify))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def ModbusCreate(self, ip, port, slave_id, isRTU=-1):
        string = 'ModbusCreate({:s},{:d},{:d}'.format(ip, port, slave_id)
        params = []
        if isRTU != -1:
            params.append('{:d}'.format(isRTU))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def ModbusRTUCreate(self, slave_id, baud, parity='', data_bit=8, stop_bit=-1):
        string = 'ModbusRTUCreate({:d},{:d}'.format(slave_id, baud)
        params = []
        if parity != '':
            params.append('{:s}'.format(parity))
        if data_bit != 8:
            params.append('{:d}'.format(data_bit))
        if stop_bit != -1:
            params.append('{:d}'.format(stop_bit))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def ModbusClose(self, index):
        string = 'ModbusClose({:d})'.format(index)
        return self.sendRecvMsg(string)

    def GetInBits(self, index, addr, count):
        string = 'GetInBits({:d},{:d},{:d})'.format(index, addr, count)
        return self.sendRecvMsg(string)

    def GetInRegs(self, index, addr, count, valType=''):
        string = 'GetInRegs({:d},{:d},{:d}'.format(index, addr, count)
        params = []
        if valType != '':
            params.append('{:s}'.format(valType))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def GetCoils(self, index, addr, count):
        string = 'GetCoils({:d},{:d},{:d})'.format(index, addr, count)
        return self.sendRecvMsg(string)

    def SetCoils(self, index, addr, count, valTab):
        string = 'SetCoils({:d},{:d},{:d},{:s})'.format(index, addr, count, valTab)
        return self.sendRecvMsg(string)

    def GetHoldRegs(self, index, addr, count, valType=''):
        string = 'GetHoldRegs({:d},{:d},{:d}'.format(index, addr, count)
        params = []
        if valType != '':
            params.append('{:s}'.format(valType))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def SetHoldRegs(self, index, addr, count, valTab, valType=''):
        string = 'SetHoldRegs({:d},{:d},{:d},{:s}'.format(index, addr, count, valTab)
        params = []
        if valType != '':
            params.append('{:s}'.format(valType))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def GetInputBool(self, address):
        string = 'GetInputBool({:d})'.format(address)
        return self.sendRecvMsg(string)

    def GetInputInt(self, address):
        string = 'GetInputInt({:d})'.format(address)
        return self.sendRecvMsg(string)

    def GetInputFloat(self, address):
        string = 'GetInputFloat({:d})'.format(address)
        return self.sendRecvMsg(string)

    def GetOutputBool(self, address):
        string = 'GetOutputBool({:d})'.format(address)
        return self.sendRecvMsg(string)

    def GetOutputInt(self, address):
        string = 'GetOutputInt({:d})'.format(address)
        return self.sendRecvMsg(string)

    def GetOutputFloat(self, address):
        string = 'GetInputFloat({:d})'.format(address)
        return self.sendRecvMsg(string)

    def SetOutputBool(self, address, value):
        string = 'GetInputFloat({:d},{:d})'.format(address, value)
        return self.sendRecvMsg(string)

    def SetOutputInt(self, address, value):
        string = 'SetOutputInt({:d},{:d})'.format(address, value)
        return self.sendRecvMsg(string)

    def SetOutputFloat(self, address, value):
        string = 'SetOutputFloat({:d},{:d})'.format(address, value)
        return self.sendRecvMsg(string)

    def MovJ(self, a1, b1, c1, d1, e1, f1, coordinateMode, user=-1, tool=-1, a=-1, v=-1, cp=-1):
        string = ''
        if coordinateMode == 0:
            string = 'MovJ(pose={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(a1, b1, c1, d1, e1, f1)
        elif coordinateMode == 1:
            string = 'MovJ(joint={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(a1, b1, c1, d1, e1, f1)
        else:
            return ''
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1:
            params.append('cp={:d}'.format(cp))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def MovL(self, a1, b1, c1, d1, e1, f1, coordinateMode, user=-1, tool=-1, a=-1, v=-1, speed=-1, cp=-1, r=-1):
        string = ''
        if coordinateMode == 0:
            string = 'MovL(pose={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(a1, b1, c1, d1, e1, f1)
        elif coordinateMode == 1:
            string = 'MovL(joint={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(a1, b1, c1, d1, e1, f1)
        else:
            return ''
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1 and speed != -1:
            params.append('speed={:d}'.format(speed))
        elif speed != -1:
            params.append('speed={:d}'.format(speed))
        elif v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1 and r != -1:
            params.append('r={:d}'.format(r))
        elif r != -1:
            params.append('r={:d}'.format(r))
        elif cp != -1:
            params.append('cp={:d}'.format(cp))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def ServoJ(self, J1, J2, J3, J4, J5, J6, t=-1.0, aheadtime=-1.0, gain=-1.0):
        string = ''
        string = 'ServoJ({:f},{:f},{:f},{:f},{:f},{:f}'.format(J1, J2, J3, J4, J5, J6)
        params = []
        if t != -1:
            params.append('t={:f}'.format(t))
        if aheadtime != -1:
            params.append('aheadtime={:f}'.format(aheadtime))
        if gain != -1:
            params.append('gain={:f}'.format(gain))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def ServoP(self, X, Y, Z, RX, RY, RZ, t=-1.0, aheadtime=-1.0, gain=-1.0):
        string = ''
        string = 'ServoP({:f},{:f},{:f},{:f},{:f},{:f}'.format(X, Y, Z, RX, RY, RZ)
        params = []
        if t != -1:
            params.append('t={:f}'.format(t))
        if aheadtime != -1:
            params.append('aheadtime={:f}'.format(aheadtime))
        if gain != -1:
            params.append('gain={:f}'.format(gain))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def MovLIO(self, a1, b1, c1, d1, e1, f1, coordinateMode, Mode, Distance, Index, Status, user=-1, tool=-1, a=-1, v=-1, speed=-1, cp=-1, r=-1):
        string = ''
        if coordinateMode == 0:
            string = 'MovLIO(pose={{{:f},{:f},{:f},{:f},{:f},{:f}}},{{{:d},{:d},{:d},{:d}}}'.format(a1, b1, c1, d1, e1, f1, Mode, Distance, Index, Status)
        elif coordinateMode == 1:
            string = 'MovLIO(joint={{{:f},{:f},{:f},{:f},{:f},{:f}}},{{{:d},{:d},{:d},{:d}}}'.format(a1, b1, c1, d1, e1, f1, Mode, Distance, Index, Status)
        else:
            return ''
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1 and speed != -1:
            params.append('speed={:d}'.format(speed))
        elif speed != -1:
            params.append('speed={:d}'.format(speed))
        elif v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1 and r != -1:
            params.append('r={:d}'.format(r))
        elif r != -1:
            params.append('r={:d}'.format(r))
        elif cp != -1:
            params.append('cp={:d}'.format(cp))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def MovJIO(self, a1, b1, c1, d1, e1, f1, coordinateMode, Mode, Distance, Index, Status, user=-1, tool=-1, a=-1, v=-1, cp=-1):
        string = ''
        if coordinateMode == 0:
            string = 'MovJIO(pose={{{:f},{:f},{:f},{:f},{:f},{:f}}},{{{:d},{:d},{:d},{:d}}}'.format(a1, b1, c1, d1, e1, f1, Mode, Distance, Index, Status)
        elif coordinateMode == 1:
            string = 'MovJIO(joint={{{:f},{:f},{:f},{:f},{:f},{:f}}},{{{:d},{:d},{:d},{:d}}}'.format(a1, b1, c1, d1, e1, f1, Mode, Distance, Index, Status)
        else:
            return ''
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1:
            params.append('cp={:d}'.format(cp))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def Arc(self, a1, b1, c1, d1, e1, f1, a2, b2, c2, d2, e2, f2, coordinateMode, user=-1, tool=-1, a=-1, v=-1, speed=-1, cp=-1, r=-1):
        string = ''
        if coordinateMode == 0:
            string = 'Arc(pose={{{:f},{:f},{:f},{:f},{:f},{:f}}},pose={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(a1, b1, c1, d1, e1, f1, a2, b2, c2, d2, e2, f2)
        elif coordinateMode == 1:
            string = 'Arc(joint={{{:f},{:f},{:f},{:f},{:f},{:f}}},joint={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(a1, b1, c1, d1, e1, f1, a2, b2, c2, d2, e2, f2)
        else:
            return ''
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1 and speed != -1:
            params.append('speed={:d}'.format(speed))
        elif speed != -1:
            params.append('speed={:d}'.format(speed))
        elif v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1 and r != -1:
            params.append('r={:d}'.format(r))
        elif r != -1:
            params.append('r={:d}'.format(r))
        elif cp != -1:
            params.append('cp={:d}'.format(cp))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def Circle(self, a1, b1, c1, d1, e1, f1, a2, b2, c2, d2, e2, f2, coordinateMode, count, user=-1, tool=-1, a=-1, v=-1, speed=-1, cp=-1, r=-1):
        string = ''
        if coordinateMode == 0:
            string = 'Circle(pose={{{:f},{:f},{:f},{:f},{:f},{:f}}},pose={{{:f},{:f},{:f},{:f},{:f},{:f}}},{:d}'.format(a1, b1, c1, d1, e1, f1, a2, b2, c2, d2, e2, f2, count)
        elif coordinateMode == 1:
            string = 'Circle(joint={{{:f},{:f},{:f},{:f},{:f},{:f}}},joint={{{:f},{:f},{:f},{:f},{:f},{:f}}},{:d}'.format(a1, b1, c1, d1, e1, f1, a2, b2, c2, d2, e2, f2, count)
        else:
            return ''
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1 and speed != -1:
            params.append('speed={:d}'.format(speed))
        elif speed != -1:
            params.append('speed={:d}'.format(speed))
        elif v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1 and r != -1:
            params.append('r={:d}'.format(r))
        elif r != -1:
            params.append('r={:d}'.format(r))
        elif cp != -1:
            params.append('cp={:d}'.format(cp))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def MoveJog(self, axis_id='', coordtype=-1, user=-1, tool=-1):
        string = 'MoveJog({:s}'.format(axis_id)
        params = []
        if coordtype != -1:
            params.append('coordtype={:d}'.format(coordtype))
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def GetStartPose(self, trace_name):
        string = 'GetStartPose({:s})'.format(trace_name)
        return self.sendRecvMsg(string)

    def StartPath(self, trace_name, isConst=-1, multi=-1.0, user=-1, tool=-1):
        string = 'StartPath({:s}'.format(trace_name)
        params = []
        if isConst != -1:
            params.append('isConst={:d}'.format(isConst))
        if multi != -1:
            params.append('multi={:f}'.format(multi))
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelMovJTool(self, offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz, user=-1, tool=-1, a=-1, v=-1, cp=-1):
        string = 'RelMovJTool({:f},{:f},{:f},{:f},{:f},{:f}'.format(offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz)
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1:
            params.append('cp={:d}'.format(cp))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelMovLTool(self, offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz, user=-1, tool=-1, a=-1, v=-1, speed=-1, cp=-1, r=-1):
        string = 'RelMovLTool({:f},{:f},{:f},{:f},{:f},{:f}'.format(offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz)
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1 and speed != -1:
            params.append('speed={:d}'.format(speed))
        elif speed != -1:
            params.append('speed={:d}'.format(speed))
        elif v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1 and r != -1:
            params.append('r={:d}'.format(r))
        elif r != -1:
            params.append('r={:d}'.format(r))
        elif cp != -1:
            params.append('cp={:d}'.format(cp))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelMovJUser(self, offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz, user=-1, tool=-1, a=-1, v=-1, cp=-1):
        string = 'RelMovJUser({:f},{:f},{:f},{:f},{:f},{:f}'.format(offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz)
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1:
            params.append('cp={:d}'.format(cp))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelMovLUser(self, offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz, user=-1, tool=-1, a=-1, v=-1, speed=-1, cp=-1, r=-1):
        string = 'RelMovLUser({:f},{:f},{:f},{:f},{:f},{:f}'.format(offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz)
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1 and speed != -1:
            params.append('speed={:d}'.format(speed))
        elif speed != -1:
            params.append('speed={:d}'.format(speed))
        elif v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1 and r != -1:
            params.append('r={:d}'.format(r))
        elif r != -1:
            params.append('r={:d}'.format(r))
        elif cp != -1:
            params.append('cp={:d}'.format(cp))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelJointMovJ(self, offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz, a=-1, v=-1, cp=-1):
        string = 'RelJointMovJ({:f},{:f},{:f},{:f},{:f},{:f}'.format(offset_x, offset_y, offset_z, offset_rx, offset_ry, offset_rz)
        params = []
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1:
            params.append('cp={:d}'.format(cp))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def GetCurrentCommandID(self):
        string = 'GetCurrentCommandID()'
        return self.sendRecvMsg(string)

    def SetResumeOffset(self, distance):
        string = 'SetResumeOffset({:f})'.format(distance)
        return self.sendRecvMsg(string)

    def PathRecovery(self):
        string = 'PathRecovery()'
        return self.sendRecvMsg(string)

    def PathRecoveryStop(self):
        string = 'PathRecoveryStop()'
        return self.sendRecvMsg(string)

    def PathRecoveryStatus(self):
        string = 'PathRecoveryStatus()'
        return self.sendRecvMsg(string)

    def LogExportUSB(self, range):
        string = 'LogExportUSB({:d})'.format(range)
        return self.sendRecvMsg(string)

    def GetExportStatus(self):
        string = 'GetExportStatus()'
        return self.sendRecvMsg(string)

    def EnableFTSensor(self, status):
        string = 'EnableFTSensor({:d})'.format(status)
        return self.sendRecvMsg(string)

    def SixForceHome(self):
        string = 'SixForceHome()'
        return self.sendRecvMsg(string)

    def GetForce(self, tool=-1):
        if tool == -1:
            string = 'GetForce()'
        else:
            string = 'GetForce({:d})'.format(tool)
        return self.sendRecvMsg(string)

    def ForceDriveMode(self, x, y, z, rx, ry, rz, user=-1):
        string = ''
        string = 'ForceDriveMode(' + '{' + '{:d},{:d},{:d},{:d},{:d},{:d}'.format(x, y, z, rx, ry, rz) + '}'
        if user != -1:
            string = string + ',{:d}'.format(user)
        string = string + ')'
        return self.sendRecvMsg(string)

    def ForceDriveSpeed(self, speed):
        string = 'ForceDriveSpeed({:d})'.format(speed)
        return self.sendRecvMsg(string)

    def FCForceMode(self, x, y, z, rx, ry, rz, fx, fy, fz, frx, fry, frz, reference=-1, user=-1, tool=-1):
        string = 'FCForceMode(' + '{' + '{:d},{:d},{:d},{:d},{:d},{:d}'.format(x, y, z, rx, ry, rz) + '},' + '{' + '{:g},{:g},{:g},{:g},{:g},{:g}'.format(fx, fy, fz, frx, fry, frz) + '}'
        params = []
        if reference != -1:
            params.append('reference={:d}'.format(reference))
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        for ii in params:
            string = string + ',' + ii
        string = string + ')'
        return self.sendRecvMsg(string)

    def FCSetDeviation(self, x, y, z, rx, ry, rz, controltype=-1):
        string = 'FCSetDeviation(' + '{' + '{:g},{:g},{:g},{:g},{:g},{:g}'.format(x, y, z, rx, ry, rz) + '}'
        if controltype != -1:
            string = string + ',{:d}'.format(controltype)
        string = string + ')'
        return self.sendRecvMsg(string)

    def FCSetForceLimit(self, x, y, z, rx, ry, rz):
        string = 'FCSetForceLimit({:g},{:g},{:g},{:g},{:g},{:g})'.format(x, y, z, rx, ry, rz)
        return self.sendRecvMsg(string)

    def FCSetMass(self, x, y, z, rx, ry, rz):
        string = 'FCSetMass({:g},{:g},{:g},{:g},{:g},{:g})'.format(x, y, z, rx, ry, rz)
        return self.sendRecvMsg(string)

    def FCSetStiffness(self, x, y, z, rx, ry, rz):
        string = 'FCSetStiffness({:g},{:g},{:g},{:g},{:g},{:g})'.format(x, y, z, rx, ry, rz)
        return self.sendRecvMsg(string)

    def FCSetDamping(self, x, y, z, rx, ry, rz):
        string = 'FCSetDamping({:g},{:g},{:g},{:g},{:g},{:g})'.format(x, y, z, rx, ry, rz)
        return self.sendRecvMsg(string)

    def FCOff(self):
        string = 'FCOff()'
        return self.sendRecvMsg(string)

    def FCSetForceSpeedLimit(self, x, y, z, rx, ry, rz):
        string = 'FCSetForceSpeedLimit({:g},{:g},{:g},{:g},{:g},{:g})'.format(x, y, z, rx, ry, rz)
        return self.sendRecvMsg(string)

    def FCSetForce(self, x, y, z, rx, ry, rz):
        string = 'FCSetForce({:g},{:g},{:g},{:g},{:g},{:g})'.format(x, y, z, rx, ry, rz)
        return self.sendRecvMsg(string)

    def RequestControl(self):
        string = 'RequestControl()'
        return self.sendRecvMsg(string)

    def RelPointTool(self, coordinateMode, a1, b1, c1, d1, e1, f1, x, y, z, rx, ry, rz):
        string = ''
        if coordinateMode == 0:
            string = 'RelPointTool(pose={{{:f},{:f},{:f},{:f},{:f},{:f}}},'.format(a1, b1, c1, d1, e1, f1)
        elif coordinateMode == 1:
            string = 'RelPointTool(joint={{{:f},{:f},{:f},{:f},{:f},{:f}}},'.format(a1, b1, c1, d1, e1, f1)
        string = string + '{' + '{:f},{:f},{:f},{:f},{:f},{:f}'.format(x, y, z, rx, ry, rz) + '}'
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelPointUser(self, coordinateMode, a1, b1, c1, d1, e1, f1, x, y, z, rx, ry, rz):
        string = ''
        string = ''
        if coordinateMode == 0:
            string = 'RelPointUser(pose={{{:f},{:f},{:f},{:f},{:f},{:f}}},'.format(a1, b1, c1, d1, e1, f1)
        elif coordinateMode == 1:
            string = 'RelPointUser(joint={{{:f},{:f},{:f},{:f},{:f},{:f}}},'.format(a1, b1, c1, d1, e1, f1)
        string = string + '{' + '{:f},{:f},{:f},{:f},{:f},{:f}'.format(x, y, z, rx, ry, rz) + '}'
        string = string + ')'
        return self.sendRecvMsg(string)

    def RelJoint(self, j1, j2, j3, j4, j5, j6, offset1, offset2, offset3, offset4, offset5, offset6):
        string = 'RelJoint({:f},{:f},{:f},{:f},{:f},{:f},{{{:f},{:f},{:f},{:f},{:f},{:f}}})'.format(j1, j2, j3, j4, j5, j6, offset1, offset2, offset3, offset4, offset5, offset6)
        return self.sendRecvMsg(string)

    def ArcIO(self, a1, b1, c1, d1, e1, f1, a2, b2, c2, d2, e2, f2, coordinateMode, *io_params, user=-1, tool=-1, a=-1, v=-1, speed=-1, cp=-1, r=-1, mode=-1):
        string = ''
        if coordinateMode == 0:
            string = 'ArcIO(pose={{{:f},{:f},{:f},{:f},{:f},{:f}}},pose={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(a1, b1, c1, d1, e1, f1, a2, b2, c2, d2, e2, f2)
        elif coordinateMode == 1:
            string = 'ArcIO(joint={{{:f},{:f},{:f},{:f},{:f},{:f}}},joint={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(a1, b1, c1, d1, e1, f1, a2, b2, c2, d2, e2, f2)
        else:
            return ''
        for io_param in io_params:
            if isinstance(io_param, (list, tuple)) and len(io_param) == 4:
                string += ',{{{:d},{:d},{:d},{:d}}}'.format(*io_param)
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1 and speed != -1:
            params.append('speed={:d}'.format(speed))
        elif speed != -1:
            params.append('speed={:d}'.format(speed))
        elif v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1 and r != -1:
            params.append('r={:d}'.format(r))
        elif r != -1:
            params.append('r={:d}'.format(r))
        elif cp != -1:
            params.append('cp={:d}'.format(cp))
        if mode != -1:
            params.append('mode={:d}'.format(mode))
        for ii in params:
            string += ',' + ii
        string += ')'
        return self.sendRecvMsg(string)

    def ArcTrackParams(self, sampleTime, coordinateType, upDownCompensationMin, upDownCompensationMax, upDownCompensationOffset, leftRightCompensationMin, leftRightCompensationMax, leftRightCompensationOffset):
        string = 'ArcTrackParams({:d},{:d},{:f},{:f},{:f},{:f},{:f},{:f})'.format(sampleTime, coordinateType, upDownCompensationMin, upDownCompensationMax, upDownCompensationOffset, leftRightCompensationMin, leftRightCompensationMax, leftRightCompensationOffset)
        return self.sendRecvMsg(string)

    def ArcTrackEnd(self):
        return self.sendRecvMsg('ArcTrackEnd()')

    def CheckOddMovC(self, j1a, j2a, j3a, j4a, j5a, j6a, j1b, j2b, j3b, j4b, j5b, j6b, j1c, j2c, j3c, j4c, j5c, j6c, user=-1, tool=-1, a=-1, v=-1, cp=-1):
        string = 'CheckOddMovC(joint={{{:f},{:f},{:f},{:f},{:f},{:f}}},joint={{{:f},{:f},{:f},{:f},{:f},{:f}}},joint={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(j1a, j2a, j3a, j4a, j5a, j6a, j1b, j2b, j3b, j4b, j5b, j6b, j1c, j2c, j3c, j4c, j5c, j6c)
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1:
            params.append('cp={:d}'.format(cp))
        if params:
            string += ',' + ','.join(params)
        string += ')'
        return self.sendRecvMsg(string)

    def CheckOddMovJ(self, j1a, j2a, j3a, j4a, j5a, j6a, j1b, j2b, j3b, j4b, j5b, j6b, user=-1, tool=-1, a=-1, v=-1, cp=-1):
        string = 'CheckOddMovJ(joint={{{:f},{:f},{:f},{:f},{:f},{:f}}},joint={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(j1a, j2a, j3a, j4a, j5a, j6a, j1b, j2b, j3b, j4b, j5b, j6b)
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1:
            params.append('cp={:d}'.format(cp))
        if params:
            string += ',' + ','.join(params)
        string += ')'
        return self.sendRecvMsg(string)

    def CheckOddMovL(self, j1a, j2a, j3a, j4a, j5a, j6a, j1b, j2b, j3b, j4b, j5b, j6b, user=-1, tool=-1, a=-1, v=-1, cp=-1):
        string = 'CheckOddMovL(joint={{{:f},{:f},{:f},{:f},{:f},{:f}}},joint={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(j1a, j2a, j3a, j4a, j5a, j6a, j1b, j2b, j3b, j4b, j5b, j6b)
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1:
            params.append('cp={:d}'.format(cp))
        if params:
            string += ',' + ','.join(params)
        string += ')'
        return self.sendRecvMsg(string)

    def CnvInit(self, index):
        string = 'CnvInit({:d})'.format(index)
        return self.sendRecvMsg(string)

    def CnvMovL(self, j1, j2, j3, j4, j5, j6, user=-1, tool=-1, a=-1, v=-1, cp=-1, r=-1):
        string = 'CnvMovL(pose={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(j1, j2, j3, j4, j5, j6)
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1:
            params.append('cp={:d}'.format(cp))
        if r != -1:
            params.append('r={:d}'.format(r))
        if params:
            string += ',' + ','.join(params)
        string += ')'
        return self.sendRecvMsg(string)

    def CnvMovC(self, j1a, j2a, j3a, j4a, j5a, j6a, j1b, j2b, j3b, j4b, j5b, j6b, user=-1, tool=-1, a=-1, v=-1, cp=-1, r=-1, mode=1):
        string = 'CnvMovC(pose={{{:f},{:f},{:f},{:f},{:f},{:f}}},pose={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(j1a, j2a, j3a, j4a, j5a, j6a, j1b, j2b, j3b, j4b, j5b, j6b)
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1:
            params.append('v={:d}'.format(v))
        if cp != -1:
            params.append('cp={:d}'.format(cp))
        if r != -1:
            params.append('r={:d}'.format(r))
        if mode != 1:
            params.append('mode={:d}'.format(mode))
        if params:
            string += ',' + ','.join(params)
        string += ')'
        return self.sendRecvMsg(string)

    def CreateTray(self, trayName, dims, points):
        string = 'CreateTray(' + trayName + ','
        dims_str = '{' + ','.join([str(int(d)) for d in dims]) + '}'
        string += dims_str + ','
        pts_str = []
        for pt in points:
            pts_str.append('pose={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(*pt))
        string += '{' + ','.join(pts_str) + '}'
        string += ')'
        return self.sendRecvMsg(string)

    def EndRTOffset(self):
        return self.sendRecvMsg('EndRTOffset()')

    def StartRTOffset(self):
        return self.sendRecvMsg('StartRTOffset()')

    def FCCollisionSwitch(self, enable):
        return self.sendRecvMsg('FCCollisionSwitch({:d})'.format(enable))

    def SetFCCollision(self, force, torque):
        return self.sendRecvMsg('SetFCCollision({:g},{:g})'.format(force, torque))

    def GetCnvObject(self, objId):
        return self.sendRecvMsg('GetCnvObject({:d})'.format(objId))

    def DOGroupDEC(self, group, value):
        return self.sendRecvMsg('DOGroupDEC({:d},{:d})'.format(group, value))

    def GetDOGroupDEC(self, group, value):
        return self.sendRecvMsg('GetDOGroupDEC({:d},{:d})'.format(group, value))

    def DIGroupDEC(self, group, value):
        return self.sendRecvMsg('DIGroupDEC({:d},{:d})'.format(group, value))

    def MovS(self, file=None, coordinateMode=-1, points=None, user=-1, tool=-1, v=-1, speed=-1, a=-1, freq=-1):
        string = 'MovS('
        if file is not None:
            string += 'file={:s}'.format(file)
        elif points is not None and coordinateMode != -1:
            pts_str = []
            for pt in points:
                if coordinateMode == 0:
                    pts_str.append('pose={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(*pt))
                elif coordinateMode == 1:
                    pts_str.append('joint={{{:f},{:f},{:f},{:f},{:f},{:f}}}'.format(*pt))
            string += ','.join(pts_str)
        else:
            return ''
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if speed != -1:
            params.append('speed={:d}'.format(speed))
        elif v != -1:
            params.append('v={:d}'.format(v))
        if a != -1:
            params.append('a={:d}'.format(a))
        if freq != -1:
            params.append('freq={:f}'.format(freq))
        if len(params) > 0:
            if file is not None or (points is not None and len(points) > 0):
                string += ','
            string += ','.join(params)
        string += ')'
        return self.sendRecvMsg(string)

    def OffsetPara(self, x, y, z, rx, ry, rz):
        string = 'OffsetPara({:f},{:f},{:f},{:f},{:f},{:f})'.format(x, y, z, rx, ry, rz)
        return self.sendRecvMsg(string)

    def GetTrayPoint(self, *args, **kwargs):
        return self.sendRecvMsg(self._build_cmd('GetTrayPoint', *args, **kwargs))

    def RunTo(self, a1, b1, c1, d1, e1, f1, moveType, user=-1, tool=-1, a=-1, v=-1):
        string = ''
        if moveType == 0:
            string = 'RunTo(pose={{{:f},{:f},{:f},{:f},{:f},{:f}}},moveType=0'.format(a1, b1, c1, d1, e1, f1)
        elif moveType == 1:
            string = 'RunTo(joint={{{:f},{:f},{:f},{:f},{:f},{:f}}},moveType=1'.format(a1, b1, c1, d1, e1, f1)
        else:
            return ''
        params = []
        if user != -1:
            params.append('user={:d}'.format(user))
        if tool != -1:
            params.append('tool={:d}'.format(tool))
        if a != -1:
            params.append('a={:d}'.format(a))
        if v != -1:
            params.append('v={:d}'.format(v))
        for ii in params:
            string += ',' + ii
        string += ')'
        return self.sendRecvMsg(string)

    def SetArcTrackOffset(self, offsetX, offsetY, offsetZ, offsetRx, offsetRy, offsetRz):
        string = 'SetArcTrackOffset({{{:f},{:f},{:f},{:f},{:f},{:f}}})'.format(offsetX, offsetY, offsetZ, offsetRx, offsetRy, offsetRz)
        return self.sendRecvMsg(string)

    def SetCnvPointOffset(self, xOffset, yOffset):
        return self.sendRecvMsg('SetCnvPointOffset({:f},{:f})'.format(xOffset, yOffset))

    def SetCnvTimeCompensation(self, time):
        return self.sendRecvMsg('SetCnvTimeCompensation({:d})'.format(time))

    def StartSyncCnv(self):
        return self.sendRecvMsg('StartSyncCnv()')

    def StopSyncCnv(self):
        return self.sendRecvMsg('StopSyncCnv()')

    def Sleep(self, count):
        return self.sendRecvMsg('Sleep({:d})'.format(count))

    def RelPointWeldLine(self, StartX, EndX, Y, Z, WorkAngle, TravelAngle, P1, P2):
        string = 'RelPointWeldLine({:f},{:f},{:f},{:f},{:f},{:f},{{{:f},{:f},{:f},{:f},{:f},{:f}}},{{{:f},{:f},{:f},{:f},{:f},{:f}}})'.format(StartX, EndX, Y, Z, WorkAngle, TravelAngle, P1[0], P1[1], P1[2], P1[3], P1[4], P1[5], P2[0], P2[1], P2[2], P2[3], P2[4], P2[5])
        return self.sendRecvMsg(string)

    def RelPointWeldArc(self, StartX, EndX, Y, Z, WorkAngle, TravelAngle, P1, P2, P3):
        string = 'RelPointWeldArc({:f},{:f},{:f},{:f},{:f},{:f},{{{:f},{:f},{:f},{:f},{:f},{:f}}},{{{:f},{:f},{:f},{:f},{:f},{:f}}},{{{:f},{:f},{:f},{:f},{:f},{:f}}})'.format(StartX, EndX, Y, Z, WorkAngle, TravelAngle, P1[0], P1[1], P1[2], P1[3], P1[4], P1[5], P2[0], P2[1], P2[2], P2[3], P2[4], P2[5], P3[0], P3[1], P3[2], P3[3], P3[4], P3[5])
        return self.sendRecvMsg(string)

    def WeaveStart(self):
        return self.sendRecvMsg('WeaveStart()')

    def WeaveParams(self, weldType, frequency, leftAmplitude, rightAmplitude, direction, stopMode, stopTime1, stopTime2, stopTime3, stopTime4, radius, radian, **kwargs):
        string = 'WeaveParams({:d},{:f},{:f},{:f},{:d},{:d},{:d},{:d},{:d},{:d},{:f},{:f}'.format(weldType, frequency, leftAmplitude, rightAmplitude, direction, stopMode, stopTime1, stopTime2, stopTime3, stopTime4, radius, radian)
        if kwargs:
            for key, value in kwargs.items():
                string += ',{}={}'.format(key, value)
        string += ')'
        return self.sendRecvMsg(string)

    def WeaveEnd(self):
        return self.sendRecvMsg('WeaveEnd()')

    def WeldArcSpeedStart(self):
        return self.sendRecvMsg('WeldArcSpeedStart()')

    def WeldArcSpeed(self, speed):
        return self.sendRecvMsg('WeldArcSpeed({:f})'.format(speed))

    def WeldArcSpeedEnd(self):
        return self.sendRecvMsg('WeldArcSpeedEnd()')

    def WeldWeaveStart(self, weldType, frequency, leftAmplitude, rightAmplitude, direction, stopMode, stopTime1, stopTime2, stopTime3, stopTime4, radius, radian):
        string = 'WeldWeaveStart({:d},{:f},{:f},{:f},{:d},{:d},{:d},{:d},{:d},{:d},{:f},{:f})'.format(weldType, frequency, leftAmplitude, rightAmplitude, direction, stopMode, stopTime1, stopTime2, stopTime3, stopTime4, radius, radian)
        return self.sendRecvMsg(string)

