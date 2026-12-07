"""Validate the method-bound payload immediately before the robot-side operation."""
import json
import math

def unique(pairs):
    result={}
    for name,value in pairs:
        if name in result:raise ValueError("duplicate Booster parameter")
        result[name]=value
    return result
def finite(value):
    if isinstance(value,dict):return all(finite(v) for v in value.values())
    if isinstance(value,list):return all(finite(v) for v in value)
    return not isinstance(value,float) or math.isfinite(value)
def request_parameters(route, value):
    if route["role"]=="call":
        msg=value["msg"]
        if msg["api_id"]!=route["method"]:raise ValueError("method differs from the granted Booster route")
        raw=msg["body"]
        params=json.loads(raw,object_pairs_hook=unique) if raw else {}
        if not isinstance(params,dict) or not finite(params):raise ValueError("invalid Booster parameter object")
        name=route["operation"]
        if name=="GetUpWithMode" and (type(params.get("mode")) is not int or params["mode"] not in (2,4)):
            raise ValueError("recovery requires the walking or soccer mode")
        if name=="Dance" and (set(params)!={"dance_id"} or type(params["dance_id"]) is not int or params["dance_id"] not in {0,1,2,3,4,5,6,7,1000}):
            raise ValueError("unknown upper-body gesture")
        keys=set(params)
        def integer(v):return type(v) is int
        def numbers(values):return all(type(v) in (float,int) for v in values)
        def posture(value):
            if not isinstance(value,dict) or set(value)!={"position","orientation"}:return False
            return all(isinstance(value[k],dict) and set(value[k])==fields and numbers(value[k].values())
                       for k,fields in (("position",{"x","y","z"}),("orientation",{"roll","pitch","yaw"})))
        if name=="ChangeMode" and route["endpoint"]=="/booster_rpc_service":
            if keys!={"mode"} or not integer(params["mode"]) or params["mode"] not in (0,1,2,4):
                raise ValueError("unsupported operating mode")
        if name=="WholeBodyDance":
            if keys!={"dance_id"} or not integer(params["dance_id"]) or params["dance_id"] not in {0,1,2,3,7,8,9,11,12,13}:
                raise ValueError("unsupported whole-body dance")
        if name=="ResetOdometry" and keys and (keys!={"x","y","theta"} or not numbers(params.values())):
            raise ValueError("invalid planar odometry reset")
        if name in {"LieDown","ExitWBCGait"} and keys:raise ValueError("expected empty request")
        if name=="RecordTrajectory" and (keys!={"enable"} or type(params["enable"]) is not bool):
            raise ValueError("invalid recording switch")
        if name=="UnloadCustomTrainedTraj" and (keys!={"tid"} or not isinstance(params["tid"],str) or not 1<=len(params["tid"])<=128):
            raise ValueError("invalid trajectory identifier")
        if name=="SwitchHandEndEffectorControlMode" and (keys!={"switch_on"} or type(params["switch_on"]) is not bool):
            raise ValueError("invalid end-effector switch")
        if name=="PlaySound" and (keys!={"sound_file_path"} or not isinstance(params["sound_file_path"],str) or not params["sound_file_path"]):
            raise ValueError("empty sound path")
        if name in {"MoveHandEndEffector","MoveDualHandEndEffector"}:
            duration=params.get("time_millis")
            if not integer(duration) or duration<=0:raise ValueError("invalid motion duration")
            if name=="MoveDualHandEndEffector":
                if keys!={"left_target_posture","right_target_posture","time_millis"} or not all(posture(params[k]) for k in keys-{"time_millis"}):
                    raise ValueError("invalid dual end-effector posture")
            else:
                if not posture(params.get("target_posture")) or type(params.get("has_aux")) is not bool or type(params.get("new_version")) is not bool:
                    raise ValueError("invalid end-effector posture")
                fixed={"target_posture","has_aux","new_version","hand_index","time_millis"}
                if keys!=fixed|({"aux_posture"} if params["has_aux"] else set()) or (params["has_aux"] and not posture(params["aux_posture"])):
                    raise ValueError("invalid auxiliary posture")
                if not integer(params["hand_index"]) or params["hand_index"] not in (0,1):
                    raise ValueError("invalid hand index")
        if name=="ControlDexterousHand":
            if (keys!={"finger_params","hand_index","hand_type"} or not integer(params["hand_index"])
                    or params["hand_index"] not in (0,1) or not integer(params["hand_type"])
                    or not isinstance(params["finger_params"],list) or not params["finger_params"]):
                raise ValueError("invalid hand selection")
            for finger in params["finger_params"]:
                if not isinstance(finger,dict) or set(finger)!={"seq","angle","force","speed"} or not all(integer(v) for v in finger.values()):
                    raise ValueError("invalid finger parameters")
        if name=="Move" and (set(params)!={"vx","vy","vyaw"} or any(type(v) not in (float,int) for v in params.values())):
            raise ValueError("expected three finite planar velocity components")
        return params
    if route["endpoint"]=="/joint_ctrl":
        if (value["cmd_type"] not in (0,1) or not value["motor_cmd"] or not finite(value)
                or any(j["tau"]!=0 or j["kp"]<0 or j["kd"]<0 or not 0<=j["weight"]<=1 for j in value["motor_cmd"])):
            raise ValueError("expected finite, position-controlled joints within the attached device profile")
    return value

def site_rpc_body(route, message):
    """Apply the robot-side identity and media-file grants before issuing a vendor RPC."""
    import os
    import uuid
    from pathlib import PurePosixPath

    raw = message["body"]
    params = json.loads(raw) if raw else {}
    for field in ("source_uri", "file_path", "output_path", "sound_file_path"):
        value = params.get(field)
        if value:
            allowed = json.loads(os.environ.get("BOOSTER_MEDIA_FILES", "[]"))
            if (not isinstance(value,str) or not PurePosixPath(value).is_absolute()
                    or str(PurePosixPath(value)) != value or ".." in PurePosixPath(value).parts
                    or not isinstance(allowed,list) or value not in allowed):
                raise PermissionError("media path lacks a site file grant")
    if not route["endpoint"].startswith("/booster/audio/"):
        return raw
    changed = False
    if route["operation"] != "RegisterClient":
        identity = os.environ.get("BOOSTER_AUDIO_CLIENT_ID")
        if not identity or params.get("client_id",identity)!=identity:
            raise PermissionError("audio request lacks the site's registered client identity")
        if "client_id" not in params:
            params["client_id"] = identity
            changed = True
    elif "client_id" in params:
        raise ValueError("audio registration supplies its own identity")
    if "request_id" not in params:
        params["request_id"] = uuid.uuid4().hex
        changed = True
    elif not isinstance(params["request_id"],str) or not 1 <= len(params["request_id"].encode()) <= 256:
        raise ValueError("invalid audio request ID")
    return json.dumps(params,ensure_ascii=False,separators=(",",":")) if changed else raw
