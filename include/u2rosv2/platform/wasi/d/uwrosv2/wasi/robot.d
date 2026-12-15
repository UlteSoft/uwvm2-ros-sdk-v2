module uwrosv2.wasi.robot;
public import uwrosv2.wasi.observation;

enum string EXTENSION_MODULE = "uwvm_ros_v2.platform_extension.wasi.v1";
enum uint DEFAULT_VERSION = 256u;
enum uint DEFAULT_PROFILE_ID = 127807053u;
enum bool HAS_PROFILE = true;
enum bool HAS_RT = false;
enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;
enum ulong RMW_BUFFER_FLAG = 1UL << 33;
enum size_t WIRE_TYPE_COUNT = 1;
enum size_t PROFILE_COUNT = 1;
enum size_t OFFICIAL_RECORD_COUNT = 18;
enum size_t OFFICIAL_CONSTANT_COUNT = 13;
enum size_t ROUTE_COUNT = 3;
enum size_t ROUTE_SAMPLE_COUNT = 3;
enum size_t FEEDBACK_ROUTE_COUNT = 1;
enum size_t COMMAND_ROUTE_COUNT = 2;
enum size_t RT_OP_COUNT = 0;
enum size_t NATIVE_METHOD_COUNT = 18;
enum uint PROFILE_WASIP1_0_1_0 = 127807053u;
enum uint WIRE_TYPE_WASI_FDSTAT_T = 1u;
enum int CONST_WASI_FDSTAT_T_FILETYPE_UNKNOWN = 0;
enum int CONST_WASI_FDSTAT_T_FILETYPE_BLOCK_DEVICE = 1;
enum int CONST_WASI_FDSTAT_T_FILETYPE_CHARACTER_DEVICE = 2;
enum int CONST_WASI_FDSTAT_T_FILETYPE_DIRECTORY = 3;
enum int CONST_WASI_FDSTAT_T_FILETYPE_REGULAR_FILE = 4;
enum int CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_DGRAM = 5;
enum int CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_STREAM = 6;
enum int CONST_WASI_FDSTAT_T_FILETYPE_SYMBOLIC_LINK = 7;
enum int CONST_WASI_FDSTAT_T_FDFLAG_APPEND = 1;
enum int CONST_WASI_FDSTAT_T_FDFLAG_DSYNC = 2;
enum int CONST_WASI_FDSTAT_T_FDFLAG_NONBLOCK = 4;
enum int CONST_WASI_FDSTAT_T_FDFLAG_RSYNC = 8;
enum int CONST_WASI_FDSTAT_T_FDFLAG_SYNC = 16;

@nogc nothrow bool wrosChunkContains(scope const(string)[] chunks, scope const(char)[] name) {
    if (name.length == 0) return false;
    foreach (k; 0 .. name.length) if (name[k] == ',') return false;
    foreach (c; 0 .. chunks.length) {
        auto ch = chunks[c];
        if (ch.length < name.length + 2) continue;
        foreach (pos; 0 .. ch.length - name.length - 1) {
            if (ch[pos] == ',' && ch[pos + 1 + name.length] == ',' && ch[pos + 1 .. pos + 1 + name.length] == name) return true;
        }
    }
    return false;
}
@nogc nothrow bool hasOfficialRecord(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",__wasi_fdstat_t,__wasi_filestat_t,__wasi_prestat_t,__wasi_iovec_t,__wasi_ciovec_t,__wasi_subscription_t,__wasi_event_t,__wasi_subscription_clock_t,__wasi_subscription_fd_readwrite_t,__wasi_dirent_t,__wasi_fdstat_set_flags_arg,__wasi_path_open_arg,__wasi_clockid_t,__wasi_errno_t,__wasi_rights_t,__wasi_whence_t,__wasi_prestat_dir_t,__wasi_exitcode_t,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {
    static immutable string[1] chunks = [
        ",/wasi/read,/wasi/publish,/wasi/call,"
    ];
    return wrosChunkContains(chunks[], endpoint);
}
@nogc nothrow string routeRole(scope const(char)[] endpoint) {
    static immutable string[1] fb = [
        ",/wasi/read,"
    ];
    static immutable string[1] cmd = [
        ",/wasi/publish,/wasi/call,"
    ];
    if (wrosChunkContains(fb[], endpoint)) return "feedback";
    if (wrosChunkContains(cmd[], endpoint)) return "command";
    return "";
}
@nogc nothrow ulong agpPageCount(ulong totalLen, uint pageCap) {
    if (totalLen == 0 || pageCap == 0) return 0;
    ulong c = cast(ulong)pageCap;
    return (totalLen - 1) / c + 1;
}
@nogc nothrow string rtOpName(uint typeId) {
    return "";
}

struct AgpPage {
    uint flags;
    ulong totalLen;
    uint pageOffset;
    uint pageLen;
    const(ubyte)[] payload;
    @nogc nothrow static size_t encode(uint flags, ulong totalLen, uint pageOffset, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (cast(ulong)payload.length > 0xffffffffUL) return 0;
        if (cast(ulong)pageOffset + cast(ulong)payload.length > totalLen) return 0;
        if (cast(ulong)outBuf.length < 24UL + cast(ulong)payload.length) return 0;
        size_t need = 24 + payload.length;
        outBuf[0] = 0x41; outBuf[1] = 0x47; outBuf[2] = 0x50; outBuf[3] = 0x01;
        foreach (i; 0 .. 4) outBuf[4 + i] = cast(ubyte)((flags >> (8 * i)) & 0xffu);
        foreach (i; 0 .. 8) outBuf[8 + i] = cast(ubyte)((totalLen >> (8 * i)) & 0xffUL);
        foreach (i; 0 .. 4) outBuf[16 + i] = cast(ubyte)((pageOffset >> (8 * i)) & 0xffu);
        uint plen = cast(uint)payload.length;
        foreach (i; 0 .. 4) outBuf[20 + i] = cast(ubyte)((plen >> (8 * i)) & 0xffu);
        if (payload.length) outBuf[24 .. need] = payload[];
        return need;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] frame, out AgpPage res) {
        res = AgpPage.init;
        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return false;
        uint flags = 0, off = 0, plen = 0; ulong tlen = 0;
        foreach (i; 0 .. 4) flags |= cast(uint)frame[4 + i] << (8 * i);
        foreach (i; 0 .. 8) tlen |= cast(ulong)frame[8 + i] << (8 * i);
        foreach (i; 0 .. 4) off |= cast(uint)frame[16 + i] << (8 * i);
        foreach (i; 0 .. 4) plen |= cast(uint)frame[20 + i] << (8 * i);
        if (24UL + cast(ulong)plen != cast(ulong)frame.length) return false;
        if (cast(ulong)off + cast(ulong)plen > tlen) return false;
        res.flags = flags; res.totalLen = tlen; res.pageOffset = off; res.pageLen = plen; res.payload = frame[24 .. $];
        return true;
    }
}

extern(C) @nogc nothrow {
    uint uwrosv2_d_plat_wasi_version();
    uint uwrosv2_d_plat_wasi_profile();
    uint uwrosv2_d_plat_wasi_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_wasi_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);
    uint uwrosv2_d_plat_wasi_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_wasi_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_wasi_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
    uint uwrosv2_d_plat_wasi_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);
}

struct ObservationRecord {
    private ubyte[24] wire;
    private size_t[4] positions;
    private size_t wireSize;
    ubyte fs_filetype;
    ushort fs_flags;
    ulong fs_rights_base;
    ulong fs_rights_inheriting;
    @nogc nothrow static ObservationRecord sample() {
        ObservationRecord rec;
        rec.fs_filetype = 4;
        rec.fs_flags = 1;
        rec.fs_rights_base = 66UL;
        rec.fs_rights_inheriting = 4294967297UL;
        return rec;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {
        rec = ObservationRecord.init;
        if (data.length > rec.wire.length) return false;
        rec.wire[0 .. data.length] = data[];
        rec.wireSize = data.length;
        if (!read_fs_filetype(data, rec.fs_filetype, &rec.positions[0])) return false;
        if (!read_fs_flags(data, rec.fs_flags, &rec.positions[1])) return false;
        if (!read_fs_rights_base(data, rec.fs_rights_base, &rec.positions[2])) return false;
        if (!read_fs_rights_inheriting(data, rec.fs_rights_inheriting, &rec.positions[3])) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];
        if (outBuf.length < frame.length) return 0;
        outBuf[0 .. frame.length] = frame;
        size_t at0 = wireSize ? positions[0] : 0;
        outBuf[at0] = cast(ubyte)fs_filetype;
        size_t at1 = wireSize ? positions[1] : 2;
        {
            ulong rawB = cast(ulong)fs_flags;
            outBuf[at1 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at1 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
        }
        size_t at2 = wireSize ? positions[2] : 8;
        {
            ulong rawB = cast(ulong)fs_rights_base;
            outBuf[at2 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at2 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at2 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at2 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at2 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at2 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at2 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at2 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        size_t at3 = wireSize ? positions[3] : 16;
        {
            ulong rawB = cast(ulong)fs_rights_inheriting;
            outBuf[at3 + 0] = cast(ubyte)((rawB >> 0) & 0xffUL);
            outBuf[at3 + 1] = cast(ubyte)((rawB >> 8) & 0xffUL);
            outBuf[at3 + 2] = cast(ubyte)((rawB >> 16) & 0xffUL);
            outBuf[at3 + 3] = cast(ubyte)((rawB >> 24) & 0xffUL);
            outBuf[at3 + 4] = cast(ubyte)((rawB >> 32) & 0xffUL);
            outBuf[at3 + 5] = cast(ubyte)((rawB >> 40) & 0xffUL);
            outBuf[at3 + 6] = cast(ubyte)((rawB >> 48) & 0xffUL);
            outBuf[at3 + 7] = cast(ubyte)((rawB >> 56) & 0xffUL);
        }
        return frame.length;
    }
}

struct DriverEnvelope {
    @nogc nothrow static size_t encodeCommand(ulong sequence, scope const(ubyte)[] payload, scope ubyte[] outBuf) {
        if (outBuf.length < 8 || payload.length > outBuf.length - 8) return 0;
        foreach (i; 0 .. 8) outBuf[i] = cast(ubyte)((sequence >> (8 * i)) & 0xffUL);
        if (payload.length) outBuf[8 .. 8 + payload.length] = payload[];
        return 8 + payload.length;
    }
    @nogc nothrow static bool decodeFeedback(scope const(ubyte)[] frame, out ulong sequence, out const(ubyte)[] payload) {
        sequence = 0; payload = frame[0 .. 0];
        if (frame.length < 8) return false;
        foreach (i; 0 .. 8) sequence |= cast(ulong)frame[i] << (8 * i);
        payload = frame[8 .. $];
        return true;
    }
}

struct RobotClient {
    uint memoryIndex = 0;
    ulong capability = 0;
    @nogc nothrow uint hostVersion() const { return uwrosv2_d_plat_wasi_version(); }
    @nogc nothrow uint hostProfile() const { return uwrosv2_d_plat_wasi_profile(); }
    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_wasi_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;
        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_wasi_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_wasi_feedback_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint feedbackTake(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_wasi_feedback_take(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandSubmit(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_wasi_command_submit(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint commandResult(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {
        ubyte[1] dummy = [0]; written = 0;
        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;
        if (memoryIndex != 0) return 22;
        return uwrosv2_d_plat_wasi_command_result(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);
    }
    @nogc nothrow uint submitCommandSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return commandSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint submitFeedbackSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {
        written = 0;
        if (payload.length > 512) return 22u;
        ubyte[520] env;
        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);
        if (n == 0) return 22u;
        return feedbackSubmit(env[0 .. n], dst, written);
    }
    @nogc nothrow uint encodeObservationWire(ref const ObservationRecord rec, uint typeId, bool bigEndian, scope ubyte[] dst, out ulong written) const {
        written = 0;
        ubyte[24] raw;
        size_t n = rec.encode(raw[]);
        if (n == 0) return 22u;
        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);
    }
}

enum size_t DOMAIN_DOF = 8;
enum uint DOMAIN_CONTROL_HZ = 1000u;
enum int WASI_RIGHT_FD_READ = 2;
enum int WASI_RIGHT_FD_SEEK = 4;
enum int WASI_RIGHT_FD_WRITE = 64;
enum int WASI_RIGHT_PATH_OPEN = 8192;
enum int WASI_CLOCK_REALTIME = 0;
enum int WASI_CLOCK_MONOTONIC = 1;
enum int WASI_EVENT_CLOCK = 0;
enum int WASI_ERRNO_SUCCESS = 0;

@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {
    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);
    return cast(int)u;
}
@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {
    uint u = cast(uint)v;
    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);
    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);
}

struct WasiRightsModeCmd {
    enum int MAGIC = 1465000705;
    int fdNum;
    int filetypeCode;
    int fdflagsMask;
    int rightsBaseMask;
    int noinheritEnvBit;
    @nogc nothrow static WasiRightsModeCmd sample() {
        WasiRightsModeCmd r;
        r.fdNum = 3;
        r.filetypeCode = 3;
        r.fdflagsMask = 4;
        r.rightsBaseMask = 8198;
        r.noinheritEnvBit = 1;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (fdNum < 0 || fdNum > 1024) return false;
        if (filetypeCode < 0 || filetypeCode > 7) return false;
        if (fdflagsMask < 0 || fdflagsMask > 31) return false;
        if (rightsBaseMask < 0 || rightsBaseMask > 65535) return false;
        if (noinheritEnvBit < 0 || noinheritEnvBit > 1) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, fdNum);
        wrosWriteI32Le(outBuf, 8, filetypeCode);
        wrosWriteI32Le(outBuf, 12, fdflagsMask);
        wrosWriteI32Le(outBuf, 16, rightsBaseMask);
        wrosWriteI32Le(outBuf, 20, noinheritEnvBit);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out WasiRightsModeCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.fdNum = wrosReadI32Le(data, 4);
        outRec.filetypeCode = wrosReadI32Le(data, 8);
        outRec.fdflagsMask = wrosReadI32Le(data, 12);
        outRec.rightsBaseMask = wrosReadI32Le(data, 16);
        outRec.noinheritEnvBit = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct WasiFdReadWriteCmd {
    enum int MAGIC = 1465000706;
    int fdNum;
    int ioOpCode;
    int iovLenBytes;
    int seekWhenceCode;
    int seekOffset;
    @nogc nothrow static WasiFdReadWriteCmd sample() {
        WasiFdReadWriteCmd r;
        r.fdNum = 1;
        r.ioOpCode = 1;
        r.iovLenBytes = 4096;
        r.seekWhenceCode = 0;
        r.seekOffset = 0;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (fdNum < 0 || fdNum > 1024) return false;
        if (ioOpCode < 0 || ioOpCode > 3) return false;
        if (iovLenBytes < 0 || iovLenBytes > 1048576) return false;
        if (seekWhenceCode < 0 || seekWhenceCode > 2) return false;
        if (seekOffset < -1048576 || seekOffset > 1048576) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, fdNum);
        wrosWriteI32Le(outBuf, 8, ioOpCode);
        wrosWriteI32Le(outBuf, 12, iovLenBytes);
        wrosWriteI32Le(outBuf, 16, seekWhenceCode);
        wrosWriteI32Le(outBuf, 20, seekOffset);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out WasiFdReadWriteCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.fdNum = wrosReadI32Le(data, 4);
        outRec.ioOpCode = wrosReadI32Le(data, 8);
        outRec.iovLenBytes = wrosReadI32Le(data, 12);
        outRec.seekWhenceCode = wrosReadI32Le(data, 16);
        outRec.seekOffset = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct WasiClockPollSubCmd {
    enum int MAGIC = 1465000707;
    int clockId;
    int timeoutUs;
    int precisionUs;
    int absTimeBit;
    int subTagId;
    @nogc nothrow static WasiClockPollSubCmd sample() {
        WasiClockPollSubCmd r;
        r.clockId = 1;
        r.timeoutUs = 10000;
        r.precisionUs = 100;
        r.absTimeBit = 0;
        r.subTagId = 42;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (clockId < 0 || clockId > 3) return false;
        if (timeoutUs < 1 || timeoutUs > 10000000) return false;
        if (precisionUs < 0 || precisionUs > 100000) return false;
        if (absTimeBit < 0 || absTimeBit > 1) return false;
        if (subTagId < 1 || subTagId > 99999) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, clockId);
        wrosWriteI32Le(outBuf, 8, timeoutUs);
        wrosWriteI32Le(outBuf, 12, precisionUs);
        wrosWriteI32Le(outBuf, 16, absTimeBit);
        wrosWriteI32Le(outBuf, 20, subTagId);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out WasiClockPollSubCmd outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.clockId = wrosReadI32Le(data, 4);
        outRec.timeoutUs = wrosReadI32Le(data, 8);
        outRec.precisionUs = wrosReadI32Le(data, 12);
        outRec.absTimeBit = wrosReadI32Le(data, 16);
        outRec.subTagId = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct WasiFdStatTelemetry {
    enum int MAGIC = 1465000708;
    int fsFiletypeCode;
    int fsFlagsMask;
    int bytesXferred;
    int errnoCode;
    int monotonicTicksUs;
    @nogc nothrow static WasiFdStatTelemetry sample() {
        WasiFdStatTelemetry r;
        r.fsFiletypeCode = 4;
        r.fsFlagsMask = 4;
        r.bytesXferred = 4096;
        r.errnoCode = 0;
        r.monotonicTicksUs = 12500;
        return r;
    }
    @nogc nothrow bool validate() const {
        if (fsFiletypeCode < 0 || fsFiletypeCode > 7) return false;
        if (fsFlagsMask < 0 || fsFlagsMask > 31) return false;
        if (bytesXferred < 0 || bytesXferred > 10485760) return false;
        if (errnoCode < 0 || errnoCode > 76) return false;
        if (monotonicTicksUs < 0 || monotonicTicksUs > 10000000) return false;
        return true;
    }
    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {
        if (outBuf.length < 24 || !validate()) return 0;
        wrosWriteI32Le(outBuf, 0, MAGIC);
        wrosWriteI32Le(outBuf, 4, fsFiletypeCode);
        wrosWriteI32Le(outBuf, 8, fsFlagsMask);
        wrosWriteI32Le(outBuf, 12, bytesXferred);
        wrosWriteI32Le(outBuf, 16, errnoCode);
        wrosWriteI32Le(outBuf, 20, monotonicTicksUs);
        return 24;
    }
    @nogc nothrow static bool decode(scope const(ubyte)[] data, out WasiFdStatTelemetry outRec) {
        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;
        outRec.fsFiletypeCode = wrosReadI32Le(data, 4);
        outRec.fsFlagsMask = wrosReadI32Le(data, 8);
        outRec.bytesXferred = wrosReadI32Le(data, 12);
        outRec.errnoCode = wrosReadI32Le(data, 16);
        outRec.monotonicTicksUs = wrosReadI32Le(data, 20);
        return outRec.validate();
    }
}

struct WasiCapabilityGrantClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint verifyPreopenFdStat(ref const WasiRightsModeCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct WasiDescriptorIoClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint executeBoundedFdIo(ref const WasiFdReadWriteCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct WasiClockPollClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint sampleClockAndPoll(ref const WasiClockPollSubCmd cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitCommandSeq(seq, wire[], dst, written);
    }
}

struct WasiFdStatTelemetryClient {
    RobotClient client;
    ulong nextSeq = 1UL;
    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }
    @nogc nothrow uint decodeFdStatStruct(ref const WasiFdStatTelemetry cmd, scope ubyte[] dst, out ulong written) {
        written = 0UL;
        ubyte[24] wire;
        if (cmd.encode(wire[]) != 24) return 22u;
        ulong seq = nextSeq;
        nextSeq += 1UL;
        return client.submitFeedbackSeq(seq, wire[], dst, written);
    }
}

enum size_t MUJOCO_SUBMIT_BYTES = 288;
enum size_t MUJOCO_RESULT_BYTES = 40;
enum ulong MUJOCO_STATUS_OUT_OF_RANGE = 13UL;
enum string MUJOCO_MODEL = "humanoid.xml";
enum string MUJOCO_JOINT = "abdomen_z";
enum string MUJOCO_ACTUATOR = "abdomen_z";
enum string MUJOCO_ACTUATION = "actuator";
enum size_t MUJOCO_NQ = 28;
enum size_t MUJOCO_NV = 27;
enum size_t MUJOCO_NU = 21;
enum uint MUJOCO_DIRECT_STEPS = 128u;

@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",wasi::args_get,wasi::args_sizes_get,wasi::environ_get,wasi::clock_time_get,wasi::clock_res_get,wasi::fd_close,wasi::fd_fdstat_get,wasi::fd_fdstat_set_flags,wasi::fd_prestat_get,wasi::fd_prestat_dir_name,wasi::fd_read,wasi::fd_readdir,wasi::fd_seek,wasi::fd_write,wasi::path_open,wasi::poll_oneoff,wasi::random_get,wasi::proc_exit,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {
    static immutable string[1] chunks = [
        ",wasi_snapshot_preview1,"
    ];
    return wrosChunkContains(chunks[], name);
}
@nogc nothrow void wrosWriteU64Le(scope ubyte[] b, size_t off, ulong v) {
    foreach (i; 0 .. 8) b[off + i] = cast(ubyte)((v >> (8 * i)) & 0xffUL);
}
@nogc nothrow ulong wrosReadU64Le(scope const(ubyte)[] b, size_t off) {
    ulong r = 0UL;
    foreach (i; 0 .. 8) r |= (cast(ulong)b[off + i]) << (8 * i);
    return r;
}
@nogc nothrow bool mujocoAdmitTargetMrad(int angleMrad) {
    return angleMrad >= -1000 && angleMrad <= 1000;
}
@nogc nothrow int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {
    long diff = cast(long)targetMrad - cast(long)qposMrad;
    long num = 2000L * diff - 100L * cast(long)qvelMradS;
    long q = num / 1000L;
    if (q > 1000L) return 1000;
    if (q < -1000L) return -1000;
    return cast(int)q;
}
@nogc nothrow size_t mujocoEncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, scope ubyte[] outBuf) {
    static immutable ubyte[288] tmpl = [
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
    ];
    if (outBuf.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return 0;
    foreach (i; 0 .. 288) outBuf[i] = tmpl[i];
    wrosWriteU64Le(outBuf, 0, seq);
    wrosWriteU64Le(outBuf, 8, deadlineNs);
    wrosWriteU64Le(outBuf, 32, seq);
    union Bits { double d; ulong u; }
    Bits bs; bs.d = cast(double)angleMrad / 1000.0;
    wrosWriteU64Le(outBuf, 256, bs.u);
    wrosWriteU64Le(outBuf, 280, deadlineNs);
    return 288;
}
struct MujocoDriverResult {
    ulong remoteStatus;
    ulong bodyLen;
    ulong echoedSeq;
}
@nogc nothrow bool mujocoDecodeDriverResult(scope const(ubyte)[] data, out MujocoDriverResult outRes) {
    if (data.length < 24) return false;
    outRes.remoteStatus = wrosReadU64Le(data, 0);
    outRes.bodyLen = wrosReadU64Le(data, 8);
    outRes.echoedSeq = wrosReadU64Le(data, 16);
    return true;
}
