module observer;
import wros_guest;

extern(C) int state_main() nothrow @nogc {
    int status;
    do { status = connect(3985133563u, 8192); } while (status == 11);
    if (status != 0) return status;
    do { status = poll(); } while (status == 11);
    const ok = status == 0 && size() > 0 && byteAt(0) == 87 && read(0,0,0) == 2.0;
    do { status = disconnect(); } while (status == 11);
    return ok && status == 0 && size() == 0 ? 0 : 1;
}
