using Wros.RobotState;
internal static class Program {
    public static int Main() {
        int rc;
        do { rc = Guest.Connect(3985133563U, 8192); } while (rc == 11);
        if (rc == 0) {
            do { rc = Guest.Poll(); } while (rc == 11);
        }
        bool ok = rc == 0 && Guest.Size() > 0 && Guest.ByteAt(0) == 87 && Guest.Read(0,0,0) == 2.0;
        do { rc = Guest.Disconnect(); } while (rc == 11);
        return ok && rc == 0 && Guest.Size() == 0 ? 0 : 1;
    }
}
