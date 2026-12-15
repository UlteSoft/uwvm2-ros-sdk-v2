using System;
using System.Runtime.InteropServices;

namespace UwRosV2.Platform {
    public sealed class ObservationRecord {
        private byte[] wire;
        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;
        private readonly int[] positions = new int[2];
        public byte Rank;
        public uint Dims;

        public static ObservationRecord Sample() {
            ObservationRecord rec = new ObservationRecord();
            rec.Rank = (byte)(2);
            rec.Dims = 640u;
            return rec;
        }

        public static ObservationRecord Decode(byte[] data) {
            if (data == null) return null;
            ObservationRecord rec = new ObservationRecord();
            rec.wire = data = (byte[])data.Clone();
            ulong bits;
            if (!Observation.ProjectAt(data, data.Length, 1, 0, 0, out bits, out rec.positions[0])) return null;
            rec.Rank = unchecked((byte)bits);
            if (!Observation.ProjectAt(data, data.Length, 1, 1, 1, out bits, out rec.positions[1])) return null;
            rec.Dims = unchecked((uint)bits);
            return rec;
        }

        public int Encode(byte[] dst) {
            byte[] baseFrame = wire ?? Observation.SampleFrame();
            if (dst == null || dst.Length < baseFrame.Length) return -1;
            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);
            int at0 = wire == null ? 4 : positions[0];
            dst[at0] = unchecked((byte)this.Rank);
            int at1 = wire == null ? 16 : positions[1];
            { byte[] fb = BitConverter.GetBytes(this.Dims);
              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
              Array.Copy(fb, 0, dst, at1, 4); }
            if (baseFrame[1] == 0) Array.Reverse(dst, at1, 4);
            return baseFrame.Length;
        }
    }

    public static class DriverEnvelope {
        public static int EncodeCommand(ulong seq, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.Length;
            if (dst == null || dst.Length < 8 + plen) return -1;
            for (int i = 0; i < 8; ++i) dst[i] = (byte)((seq >> (i * 8)) & 0xffUL);
            if (plen > 0) Array.Copy(payload, 0, dst, 8, plen);
            return 8 + plen;
        }

        public static bool DecodeFeedback(byte[] frame, out ulong seq, out byte[] payload) {
            seq = 0UL; payload = null;
            if (frame == null || frame.Length < 8) return false;
            for (int i = 0; i < 8; ++i) seq |= ((ulong)frame[i]) << (i * 8);
            payload = new byte[frame.Length - 8];
            if (payload.Length > 0) Array.Copy(frame, 8, payload, 0, payload.Length);
            return true;
        }
    }

    public sealed class RobotClient {
        public const string ExtensionModule = "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1";
        public const uint DefaultVersion = 196864u;
        public const uint DefaultProfileId = 3259767355u;
        public const bool HasProfile = true;
        public const bool HasRt = false;
        public const ulong BigEndianCdrFlag = 1UL << 32;
        public const ulong RmwBufferFlag = 1UL << 33;
        public const int ProfileCount = 1;
        public const int WireTypeCount = 1;
        public const int OfficialRecordCount = 18;
        public const int OfficialConstantCount = 13;
        public const int RouteCount = 3;
        public const int RouteSampleCount = 3;
        public const int FeedbackRouteCount = 1;
        public const int CommandRouteCount = 2;
        public const int RtOpCount = 0;
        public const int NativeMethodCount = 16;
        public const uint PROFILE_ISAAC_ROS_3_1_0 = 3259767355u;
        public const uint WIRE_TYPE_ISAAC_ROS_TENSOR_LIST_INTERFACES_TENSORSHAPE = 1u;
        public const int CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_UNKNOWN = 0;
        public const int CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_SUCCESS = 1;
        public const int CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_FAILED = 2;
        public const int CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT32 = 9;
        public const int CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_UINT8 = 2;
        public const int CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_UNKNOWN_COST = 1000;
        public const int CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_RANK_DEFAULT = 2;
        public const int CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_ENABLED = 1;
        public const int CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_TRACKING_LOST = 3;
        public const int CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT64 = 10;
        public const int CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_INT32 = 5;
        public const int CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_DISABLED = 0;
        public const int CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_FREE_COST = 0;

        private static string OfficialRecordChunk(int idx) {
            switch (idx) {
                case 0: return ",isaac_ros_tensor_list_interfaces/TensorShape,isaac_ros_tensor_list_interfaces/msg/TensorShape,isaac_ros_tensor_list_interfaces/msg/Tensor,isaac_ros_tensor_list_interfaces/msg/TensorList,isaac_ros_visual_slam_interfaces/msg/VisualSlamStatus,isaac_ros_visual_slam_interfaces/srv/Reset_Request,isaac_ros_visual_slam_interfaces/srv/Reset_Response,isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Request,isaac_ros_visual_slam_interfaces/srv/SetOdometryPose_Response,isaac_ros_apriltag_interfaces/msg/AprilTagDetection,isaac_ros_apriltag_interfaces/msg/AprilTagDetectionArray,nvblox_msgs/msg/DistanceMapSlice,nvblox_msgs/msg/Mesh,isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Request,isaac_ros_visual_slam_interfaces/srv/GetAllPoses_Response,nvblox_msgs/srv/FilePath_Request,nvblox_msgs/srv/FilePath_Response,isaac_ros_apriltag_interfaces/msg/AprilTagInfo,";
                default: return "";
            }
        }
        private static string RouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/nvidia_isaac_ros/read,/nvidia_isaac_ros/call,/nvidia_isaac_ros/publish,";
                default: return "";
            }
        }
        private static string FeedbackRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/nvidia_isaac_ros/read,";
                default: return "";
            }
        }
        private static string CommandRouteChunk(int idx) {
            switch (idx) {
                case 0: return ",/nvidia_isaac_ros/call,/nvidia_isaac_ros/publish,";
                default: return "";
            }
        }
        public static bool HasOfficialRecord(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 1; ++i) if (OfficialRecordChunk(i).Contains(needle)) return true;
            return false;
        }
        public static bool HasRoute(string endpoint) {
            if (string.IsNullOrEmpty(endpoint) || endpoint.IndexOf(',') >= 0) return false;
            string needle = "," + endpoint + ",";
            for (int i = 0; i < 1; ++i) if (RouteChunk(i).Contains(needle)) return true;
            return false;
        }
        public static string RouteRole(string endpoint) {
            if (string.IsNullOrEmpty(endpoint) || endpoint.IndexOf(',') >= 0) return null;
            string needle = "," + endpoint + ",";
            for (int i = 0; i < 1; ++i) if (FeedbackRouteChunk(i).Contains(needle)) return "feedback";
            for (int i = 0; i < 1; ++i) if (CommandRouteChunk(i).Contains(needle)) return "command";
            return null;
        }
        public static ulong AgpPageCount(ulong totalLen, uint pageCap) {
            if (totalLen == 0UL || pageCap == 0u) return 0UL;
            ulong c = pageCap;
            return (totalLen - 1UL) / c + 1UL;
        }
        public static string RtOpName(uint typeId) {
            return null;
        }

        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_ros_version")]
        public static extern uint RawVersion();
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_ros_profile")]
        public static extern uint RawProfile();
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_ros_wire_decode")]
        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_ros_wire_encode")]
        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_ros_feedback_submit")]
        public static extern uint RawFeedbackSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_ros_feedback_take")]
        public static extern uint RawFeedbackTake(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_ros_command_submit")]
        public static extern uint RawCommandSubmit(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);
        [DllImport("wros_platform", EntryPoint = "wros_plat_nvidia_isaac_ros_command_result")]
        public static extern uint RawCommandResult(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);

        public readonly uint MemoryIndex;
        public readonly ulong Capability;

        public RobotClient(uint memoryIndex = 0u, ulong capability = 0UL) {
            this.MemoryIndex = memoryIndex;
            this.Capability = capability;
        }

        public uint Version() => RawVersion();
        public uint Profile() => RawProfile();

        private delegate uint NativeCall(ulong arg0, uint mem, ulong s, ulong sl, ulong d, ulong dl, ulong w);

        private uint InvokeIo(ulong arg0, byte[] src, byte[] dst, out int writtenOut, NativeCall fn) {
            writtenOut = 0;
            if (this.MemoryIndex != 0) return 22u;
            int sLen = src == null ? 0 : src.Length;
            int dLen = dst == null ? 0 : dst.Length;
            IntPtr sPtr = Marshal.AllocHGlobal(Math.Max(1, sLen));
            IntPtr dPtr = Marshal.AllocHGlobal(Math.Max(1, dLen));
            IntPtr wPtr = Marshal.AllocHGlobal(8);
            try {
                if (sLen > 0) Marshal.Copy(src, 0, sPtr, sLen);
                Marshal.WriteInt64(wPtr, 0L);
                ulong sAddr = unchecked((ulong)sPtr.ToInt64());
                ulong dAddr = unchecked((ulong)dPtr.ToInt64());
                ulong wAddr = unchecked((ulong)wPtr.ToInt64());
                uint st = fn(arg0, this.MemoryIndex, sAddr, (ulong)sLen, dAddr, (ulong)dLen, wAddr);
                int got = (int)Marshal.ReadInt64(wPtr);
                writtenOut = got;
                if (got > 0 && dst != null) Marshal.Copy(dPtr, dst, 0, Math.Min(got, dLen));
                return st;
            } finally {
                Marshal.FreeHGlobal(wPtr);
                Marshal.FreeHGlobal(dPtr);
                Marshal.FreeHGlobal(sPtr);
            }
        }

        public uint EncodeWire(uint typeId, bool bigEndian, byte[] src, byte[] dst, out int written) {
            ulong sel = ((ulong)typeId) | (bigEndian ? BigEndianCdrFlag : 0UL);
            return InvokeIo(sel, src, dst, out written, RawEncode);
        }

        public uint DecodeWire(uint typeId, bool rmwBuffer, byte[] src, byte[] dst, out int written) {
            ulong sel = ((ulong)typeId) | (rmwBuffer ? RmwBufferFlag : 0UL);
            return InvokeIo(sel, src, dst, out written, RawDecode);
        }
        public uint FeedbackSubmit(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawFeedbackSubmit);
        public uint FeedbackTake(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawFeedbackTake);
        public uint CommandSubmit(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawCommandSubmit);
        public uint CommandResult(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawCommandResult);
        public uint SubmitCommandSeq(ulong seq, byte[] payload, byte[] dst, out int written) {
            int plen = payload == null ? 0 : payload.Length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.EncodeCommand(seq, payload, env);
            return CommandSubmit(env, dst, out written);
        }
        public uint SubmitFeedbackSeq(ulong seq, byte[] payload, byte[] dst, out int written) {
            int plen = payload == null ? 0 : payload.Length;
            byte[] env = new byte[8 + plen];
            DriverEnvelope.EncodeCommand(seq, payload, env);
            return FeedbackSubmit(env, dst, out written);
        }
        public uint EncodeObservationWire(ObservationRecord rec, uint typeId, bool bigEndian, byte[] dst, out int written) {
            written = 0;
            if (rec == null) return 22u;
            byte[] raw = new byte[rec.EncodedSize];
            int n = rec.Encode(raw);
            if (n <= 0) return 22u;
            return EncodeWire(typeId, bigEndian, raw, dst, out written);
        }
    }

    public sealed class AgpPage {
        public uint Flags; public ulong TotalLen; public uint PageOffset; public uint PageLen; public byte[] Payload;
        public static int Encode(uint flags, ulong totalLen, uint pageOffset, byte[] payload, byte[] dst) {
            int plen = payload == null ? 0 : payload.Length;
            if ((ulong)pageOffset + (ulong)plen > totalLen || dst == null || dst.Length < 24 + plen) return -1;
            dst[0] = 0x41; dst[1] = 0x47; dst[2] = 0x50; dst[3] = 0x01;
            for (int i = 0; i < 4; ++i) dst[4 + i] = (byte)((flags >> (i * 8)) & 0xffu);
            for (int i = 0; i < 8; ++i) dst[8 + i] = (byte)((totalLen >> (i * 8)) & 0xffUL);
            for (int i = 0; i < 4; ++i) dst[16 + i] = (byte)((pageOffset >> (i * 8)) & 0xffu);
            uint plU = unchecked((uint)plen);
            for (int i = 0; i < 4; ++i) dst[20 + i] = (byte)((plU >> (i * 8)) & 0xffu);
            if (plen > 0) Array.Copy(payload, 0, dst, 24, plen);
            return 24 + plen;
        }
        public static AgpPage Decode(byte[] frame) {
            if (frame == null || frame.Length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return null;
            uint fl = 0u, off = 0u, pl = 0u; ulong tl = 0UL;
            for (int i = 0; i < 4; ++i) fl |= ((uint)frame[4 + i]) << (i * 8);
            for (int i = 0; i < 8; ++i) tl |= ((ulong)frame[8 + i]) << (i * 8);
            for (int i = 0; i < 4; ++i) off |= ((uint)frame[16 + i]) << (i * 8);
            for (int i = 0; i < 4; ++i) pl |= ((uint)frame[20 + i]) << (i * 8);
            if (24UL + (ulong)pl != (ulong)frame.Length || (ulong)off + (ulong)pl > tl) return null;
            byte[] pay = new byte[frame.Length - 24];
            if (pay.Length > 0) Array.Copy(frame, 24, pay, 0, pay.Length);
            return new AgpPage { Flags = fl, TotalLen = tl, PageOffset = off, PageLen = pl, Payload = pay };
        }
    }
    public static class DomainSpec {
        public const int DomainDof = 8;
        public const int DomainControlHz = 120;
        public const int NITROS_GRAPH_UNCONFIGURED = 1;
        public const int NITROS_GRAPH_ACTIVE = 3;
        public const int NITROS_GPU_ZERO_COPY = 1;
        public const int VSLAM_TRACKING_OK = 1;
        public const int VSLAM_TRACKING_LOST = 2;
        public const int NVBLOX_ESDF_READY = 1;
        public const int APRILTAG_DETECTOR_ON = 1;
        public const int ISAAC_ROS_SUCCESS = 0;
        internal static int ReadI32Le(byte[] b, int off) =>
            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));
        internal static void WriteI32Le(byte[] b, int off, int v) {
            uint u = unchecked((uint)v);
            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);
            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);
        }
    }

    public sealed class NitrosGraphConfigCmd {
        public const int Magic = 1464997377;
        public int GraphStateReq;
        public int ZeroCopyGpuBit;
        public int PoolSlotsCnt;
        public int CudaDeviceIdx;
        public int FpsTargetHz;
        public static NitrosGraphConfigCmd Sample() {
            NitrosGraphConfigCmd r = new NitrosGraphConfigCmd();
            r.GraphStateReq = 3;
            r.ZeroCopyGpuBit = 1;
            r.PoolSlotsCnt = 32;
            r.CudaDeviceIdx = 0;
            r.FpsTargetHz = 60;
            return r;
        }
        public bool Validate() {
            if (GraphStateReq < 1 || GraphStateReq > 4) return false;
            if (ZeroCopyGpuBit < 0 || ZeroCopyGpuBit > 1) return false;
            if (PoolSlotsCnt < 4 || PoolSlotsCnt > 128) return false;
            if (CudaDeviceIdx < 0 || CudaDeviceIdx > 7) return false;
            if (FpsTargetHz < 10 || FpsTargetHz > 240) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, GraphStateReq);
            DomainSpec.WriteI32Le(outBuf, 8, ZeroCopyGpuBit);
            DomainSpec.WriteI32Le(outBuf, 12, PoolSlotsCnt);
            DomainSpec.WriteI32Le(outBuf, 16, CudaDeviceIdx);
            DomainSpec.WriteI32Le(outBuf, 20, FpsTargetHz);
            return 24;
        }
        public static NitrosGraphConfigCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            NitrosGraphConfigCmd r = new NitrosGraphConfigCmd();
            r.GraphStateReq = DomainSpec.ReadI32Le(data, 4);
            r.ZeroCopyGpuBit = DomainSpec.ReadI32Le(data, 8);
            r.PoolSlotsCnt = DomainSpec.ReadI32Le(data, 12);
            r.CudaDeviceIdx = DomainSpec.ReadI32Le(data, 16);
            r.FpsTargetHz = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class VisualSlamPoseQueryCmd {
        public const int Magic = 1464997378;
        public int TrackingOpCode;
        public int ImuFusionBit;
        public int InitXMm;
        public int InitYMm;
        public int InitYawMrad;
        public static VisualSlamPoseQueryCmd Sample() {
            VisualSlamPoseQueryCmd r = new VisualSlamPoseQueryCmd();
            r.TrackingOpCode = 1;
            r.ImuFusionBit = 1;
            r.InitXMm = 0;
            r.InitYMm = 0;
            r.InitYawMrad = 0;
            return r;
        }
        public bool Validate() {
            if (TrackingOpCode < 0 || TrackingOpCode > 4) return false;
            if (ImuFusionBit < 0 || ImuFusionBit > 1) return false;
            if (InitXMm < -100000 || InitXMm > 100000) return false;
            if (InitYMm < -100000 || InitYMm > 100000) return false;
            if (InitYawMrad < -3142 || InitYawMrad > 3142) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, TrackingOpCode);
            DomainSpec.WriteI32Le(outBuf, 8, ImuFusionBit);
            DomainSpec.WriteI32Le(outBuf, 12, InitXMm);
            DomainSpec.WriteI32Le(outBuf, 16, InitYMm);
            DomainSpec.WriteI32Le(outBuf, 20, InitYawMrad);
            return 24;
        }
        public static VisualSlamPoseQueryCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            VisualSlamPoseQueryCmd r = new VisualSlamPoseQueryCmd();
            r.TrackingOpCode = DomainSpec.ReadI32Le(data, 4);
            r.ImuFusionBit = DomainSpec.ReadI32Le(data, 8);
            r.InitXMm = DomainSpec.ReadI32Le(data, 12);
            r.InitYMm = DomainSpec.ReadI32Le(data, 16);
            r.InitYawMrad = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class NvbloxMeshSliceCmd {
        public const int Magic = 1464997379;
        public int EsdfSliceEnable;
        public int VoxelSizeMm;
        public int SliceHeightMm;
        public int ClearRadiusMm;
        public int MeshRateHz;
        public static NvbloxMeshSliceCmd Sample() {
            NvbloxMeshSliceCmd r = new NvbloxMeshSliceCmd();
            r.EsdfSliceEnable = 1;
            r.VoxelSizeMm = 50;
            r.SliceHeightMm = 450;
            r.ClearRadiusMm = 8000;
            r.MeshRateHz = 10;
            return r;
        }
        public bool Validate() {
            if (EsdfSliceEnable < 0 || EsdfSliceEnable > 1) return false;
            if (VoxelSizeMm < 10 || VoxelSizeMm > 500) return false;
            if (SliceHeightMm < -500 || SliceHeightMm > 3000) return false;
            if (ClearRadiusMm < 500 || ClearRadiusMm > 50000) return false;
            if (MeshRateHz < 1 || MeshRateHz > 60) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, EsdfSliceEnable);
            DomainSpec.WriteI32Le(outBuf, 8, VoxelSizeMm);
            DomainSpec.WriteI32Le(outBuf, 12, SliceHeightMm);
            DomainSpec.WriteI32Le(outBuf, 16, ClearRadiusMm);
            DomainSpec.WriteI32Le(outBuf, 20, MeshRateHz);
            return 24;
        }
        public static NvbloxMeshSliceCmd Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            NvbloxMeshSliceCmd r = new NvbloxMeshSliceCmd();
            r.EsdfSliceEnable = DomainSpec.ReadI32Le(data, 4);
            r.VoxelSizeMm = DomainSpec.ReadI32Le(data, 8);
            r.SliceHeightMm = DomainSpec.ReadI32Le(data, 12);
            r.ClearRadiusMm = DomainSpec.ReadI32Le(data, 16);
            r.MeshRateHz = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class NitrosPerfTelemetry {
        public const int Magic = 1464997380;
        public int VslamStateCode;
        public int TrackedFeatures;
        public int TensorHeightPx;
        public int TensorWidthPx;
        public int PipelineLatUs;
        public static NitrosPerfTelemetry Sample() {
            NitrosPerfTelemetry r = new NitrosPerfTelemetry();
            r.VslamStateCode = 1;
            r.TrackedFeatures = 420;
            r.TensorHeightPx = 480;
            r.TensorWidthPx = 640;
            r.PipelineLatUs = 4800;
            return r;
        }
        public bool Validate() {
            if (VslamStateCode < 0 || VslamStateCode > 4) return false;
            if (TrackedFeatures < 0 || TrackedFeatures > 8192) return false;
            if (TensorHeightPx < 64 || TensorHeightPx > 4096) return false;
            if (TensorWidthPx < 64 || TensorWidthPx > 4096) return false;
            if (PipelineLatUs < 100 || PipelineLatUs > 100000) return false;
            return true;
        }
        public int Encode(byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;
            DomainSpec.WriteI32Le(outBuf, 0, Magic);
            DomainSpec.WriteI32Le(outBuf, 4, VslamStateCode);
            DomainSpec.WriteI32Le(outBuf, 8, TrackedFeatures);
            DomainSpec.WriteI32Le(outBuf, 12, TensorHeightPx);
            DomainSpec.WriteI32Le(outBuf, 16, TensorWidthPx);
            DomainSpec.WriteI32Le(outBuf, 20, PipelineLatUs);
            return 24;
        }
        public static NitrosPerfTelemetry Decode(byte[] data) {
            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;
            NitrosPerfTelemetry r = new NitrosPerfTelemetry();
            r.VslamStateCode = DomainSpec.ReadI32Le(data, 4);
            r.TrackedFeatures = DomainSpec.ReadI32Le(data, 8);
            r.TensorHeightPx = DomainSpec.ReadI32Le(data, 12);
            r.TensorWidthPx = DomainSpec.ReadI32Le(data, 16);
            r.PipelineLatUs = DomainSpec.ReadI32Le(data, 20);
            return r.Validate() ? r : null;
        }
    }

    public sealed class NitrosGraphLifecycleClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public NitrosGraphLifecycleClient(RobotClient client) { Client = client; }
        public uint ActivateNitrosPipeline(NitrosGraphConfigCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class VisualSlamTrackingClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public VisualSlamTrackingClient(RobotClient client) { Client = client; }
        public uint RunVisualSlamReset(VisualSlamPoseQueryCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class NvbloxReconstructionClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public NvbloxReconstructionClient(RobotClient client) { Client = client; }
        public uint UpdateNvbloxEsdfSlice(NvbloxMeshSliceCmd cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitCommandSeq(seq, wire, dst, out written);
        }
    }

    public sealed class NitrosPerfTelemetryClient {
        public readonly RobotClient Client;
        public ulong NextSeq = 1UL;
        public NitrosPerfTelemetryClient(RobotClient client) { Client = client; }
        public uint DecodeTensorAndSlamMetrics(NitrosPerfTelemetry cmd, byte[] dst, out int written) {
            written = 0;
            if (Client == null || cmd == null) return 22u;
            byte[] wire = new byte[24];
            if (cmd.Encode(wire) != 24) return 22u;
            ulong seq = NextSeq++;
            return Client.SubmitFeedbackSeq(seq, wire, dst, out written);
        }
    }

    public sealed class MujocoDriverResult {
        public ulong RemoteStatus;
        public ulong BodyLen;
        public ulong EchoedSeq;
    }
    public static class MujocoProtocol {
        public const int SubmitBytes = 288;
        public const int ResultBytes = 40;
        public const ulong StatusOutOfRange = 13UL;
        public const int Nq = 7;
        public const int Nv = 7;
        public const int Nu = 7;
        public const int DirectSteps = 128;
        private static string NativeMethodChunk(int idx) {
            switch (idx) {
                case 0: return ",NitrosNode::onConfigure,NitrosNode::onActivate,NitrosNode::registerSupportedType,VisualSlamNode::RegisterImu,VisualSlamNode::SetOdometryPose,VisualSlamNode::CallbackStereoPair,VisualSlamNode::ResetTracker,NvbloxNode::ProcessDepthImage,NvbloxNode::PublishEsdfSlice,NvbloxNode::SavePlyMap,AprilTagNode::DetectTags,TensorRtNode::Infer,NitrosNode::onDeactivate,VisualSlamNode::GetAllPoses,NvbloxNode::ClearMap,AprilTagNode::GetDetections,";
                default: return "";
            }
        }
        private static string NativeGroupChunk(int idx) {
            switch (idx) {
                case 0: return ",isaac_ros_nitros,isaac_ros_visual_slam,nvblox_ros,isaac_ros_tensor_list_interfaces,";
                default: return "";
            }
        }
        public static bool HasNativeMethod(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 1; ++i) if (NativeMethodChunk(i).Contains(needle)) return true;
            return false;
        }
        public static bool HasNativeGroup(string name) {
            if (string.IsNullOrEmpty(name) || name.IndexOf(',') >= 0) return false;
            string needle = "," + name + ",";
            for (int i = 0; i < 1; ++i) if (NativeGroupChunk(i).Contains(needle)) return true;
            return false;
        }
        private static readonly byte[] SubmitTemplate288 = new byte[]{
            0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x08, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x13, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x70, 0x6f, 0x73, 0x69, 0x74,
            0x69, 0x6f, 0x6e, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x24, 0xae, 0x95, 0x88, 0x42,
            0x51, 0x20, 0xe8, 0xf9, 0x80, 0x6a, 0x7c, 0xb1, 0x67, 0x77, 0x99, 0xb1, 0x4c, 0xe7, 0xd9, 0x15,
            0xe8, 0x2f, 0xc3, 0x3b, 0x7e, 0xf6, 0xb1, 0x69, 0x7e, 0xbc, 0xc4, 0x19, 0x00, 0x00, 0x00, 0x00,
            0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75, 0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x72, 0x61,
            0x64, 0x69, 0x61, 0x6e, 0x2e, 0x6c, 0x6f, 0x67, 0x69, 0x63, 0x61, 0x6c, 0x20, 0x00, 0x00, 0x00,
            0x00, 0x00, 0x00, 0x00, 0xdd, 0x64, 0x8e, 0xc1, 0xe0, 0x0b, 0xb0, 0xac, 0x63, 0x44, 0x0e, 0x21,
            0x22, 0xc9, 0xe3, 0xdc, 0x9b, 0xe9, 0xe6, 0x35, 0xff, 0x3b, 0xb2, 0xf7, 0x7c, 0x8a, 0x45, 0x3a,
            0x20, 0x04, 0xaa, 0x24, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x73, 0x69, 0x6d, 0x75,
            0x6c, 0x61, 0x74, 0x69, 0x6f, 0x6e, 0x2e, 0x6a, 0x6f, 0x69, 0x6e, 0x74, 0x04, 0x00, 0x00, 0x00,
            0x00, 0x00, 0x00, 0x00, 0x6c, 0x65, 0x36, 0x34, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
            0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
        };
        private static void WriteU64Le(byte[] b, int off, ulong v) {
            for (int i = 0; i < 8; ++i) b[off + i] = (byte)((v >> (i * 8)) & 0xffUL);
        }
        private static ulong ReadU64Le(byte[] b, int off) {
            ulong r = 0UL;
            for (int i = 0; i < 8; ++i) r |= ((ulong)b[off + i]) << (i * 8);
            return r;
        }
        public static bool AdmitTargetMrad(int angleMrad) {
            return angleMrad >= -1000 && angleMrad <= 1000;
        }
        public static int ComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
            long diff = (long)targetMrad - (long)qposMrad;
            long num = 2000L * diff - 100L * (long)qvelMradS;
            long q = num / 1000L;
            if (q > 1000L) return 1000;
            if (q < -1000L) return -1000;
            return (int)q;
        }
        public static int EncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, byte[] outBuf) {
            if (outBuf == null || outBuf.Length < 288 || !AdmitTargetMrad(angleMrad)) return -1;
            Array.Copy(SubmitTemplate288, 0, outBuf, 0, 288);
            WriteU64Le(outBuf, 0, seq);
            WriteU64Le(outBuf, 8, deadlineNs);
            WriteU64Le(outBuf, 32, seq);
            byte[] fb = BitConverter.GetBytes(((double)angleMrad) / 1000.0);
            if (!BitConverter.IsLittleEndian) Array.Reverse(fb);
            Array.Copy(fb, 0, outBuf, 256, 8);
            WriteU64Le(outBuf, 280, deadlineNs);
            return 288;
        }
        public static MujocoDriverResult DecodeDriverResult(byte[] frame) {
            if (frame == null || frame.Length < 24) return null;
            return new MujocoDriverResult {
                RemoteStatus = ReadU64Le(frame, 0),
                BodyLen = ReadU64Le(frame, 8),
                EchoedSeq = ReadU64Le(frame, 16),
            };
        }
    }
}
