unit wros_state;
{$mode objfpc}
interface
const
  FieldKind = 0;
  FieldCount = 1;
  FieldPosition = 2;
  FieldVelocity = 3;
  FieldEffort = 4;
  FieldNameLength = 5;
  FieldNameByte = 6;
  FieldFrameLength = 7;
  FieldFrameByte = 8;
  FieldSec = 9;
  FieldNanosec = 10;
  FieldStampLow = 11;
  FieldStampHigh = 12;
  FieldTime = 13;
  FieldError = 14;
  FieldBatteryCharge = 15;
  FieldBaseTranslation = 16;
  FieldBaseOrientation = 17;
  FieldBaseLinearVelocity = 18;
  FieldBaseAngularVelocity = 19;
  FieldImuOrientation = 20;
  FieldImuAngularVelocity = 21;
  FieldImuLinearAcceleration = 22;
  FieldImuMagneticField = 23;
  FieldMotorPosition = 24;
  FieldMotorVelocity = 25;
  FieldMotorTorque = 26;
  FieldJointPosition = 27;
  FieldJointVelocity = 28;
function ReadState(const Data: array of Byte; Profile, Field: LongWord;
                   Index: LongWord = 0; Octet: LongWord = 0): Double;
implementation
function Project(Data: Pointer; Size, Profile, Field, Index, Octet: LongWord): Double;
  cdecl; external name 'wros_state_read';
function ReadState(const Data: array of Byte; Profile, Field, Index, Octet: LongWord): Double;
begin
  if (Length(Data) < 8) or (Length(Data) > 15380) then
    Exit(Project(nil, 0, Profile, Field, Index, Octet));
  Result := Project(@Data[0], Length(Data), Profile, Field, Index, Octet);
end;
end.
