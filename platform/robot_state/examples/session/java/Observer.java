import wros.robot_state.Guest;

public class Observer {
    public static void main(String[] args) {
        int status;
        do { status = Guest.connect((int)3985133563L, 8192); } while (status == 11);
        if (status != 0) throw new IllegalStateException("connect");
        do { status = Guest.poll(); } while (status == 11);
        boolean ok = status == 0 && Guest.size() > 0 && Guest.byteAt(0) == 87
                  && Guest.read(0, 0, 0) == 2.0;
        do { status = Guest.disconnect(); } while (status == 11);
        if (!ok || status != 0 || Guest.size() != 0) throw new IllegalStateException("session");
    }
}
