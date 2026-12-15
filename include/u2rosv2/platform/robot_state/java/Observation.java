package wros.robot_state;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.StandardCharsets;

/** Stateless decoder. Keep the frame immutable for the duration of a read. */
public final class Observation {
    private Observation() {}
    public enum Field {
        KIND,
        COUNT,
        POSITION,
        VELOCITY,
        EFFORT,
        NAME_LENGTH,
        NAME_BYTE,
        FRAME_LENGTH,
        FRAME_BYTE,
        SEC,
        NANOSEC,
        STAMP_LOW,
        STAMP_HIGH,
        TIME,
        ERROR,
        BATTERY_CHARGE,
        BASE_TRANSLATION,
        BASE_ORIENTATION,
        BASE_LINEAR_VELOCITY,
        BASE_ANGULAR_VELOCITY,
        IMU_ORIENTATION,
        IMU_ANGULAR_VELOCITY,
        IMU_LINEAR_ACCELERATION,
        IMU_MAGNETIC_FIELD,
        MOTOR_POSITION,
        MOTOR_VELOCITY,
        MOTOR_TORQUE,
        JOINT_POSITION,
        JOINT_VELOCITY,
    }

    public static double readState(byte[] data, long profile, Field field) {
        return readState(data, profile, field, 0, 0);
    }

    public static double readState(byte[] data, long profile, Field field, int index, int octet) {
        if (data == null || field == null || data.length < 8 || data.length > 15380 ||
            profile <= 0 || profile > 0xffffffffL || index < 0 || octet < 0 ||
            (octet != 0 && field != Field.NAME_BYTE && field != Field.FRAME_BYTE))
            return Double.NaN;
        ByteBuffer b = ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN);
        if (Integer.toUnsignedLong(b.getInt(4)) != profile) return Double.NaN;
        int kind = kind((int)profile);
        if (kind == 3 && b.getInt(0) == 0x314f4457) return digit(b, field, index);
        if (kind == 1 && b.getInt(0) == 0x31535257) return joints(b, field, index, octet);
        if (kind == 2 && b.getInt(0) == 0x314a5257) return ros(b, field, index, octet);
        return Double.NaN;
    }

    private static int kind(int id) {
        switch (id) {
        case 0x00b1dfa1: return 1;
        case 0x01aa7212: return 1;
        case 0x0b3fe124: return 1;
        case 0x0dd4d661: return 1;
        case 0x0e91972f: return 1;
        case 0x1a8a5213: return 1;
        case 0x1ab9dd21: return 1;
        case 0x1c78730b: return 1;
        case 0x25f9ea5c: return 1;
        case 0x2755b472: return 1;
        case 0x27d1c300: return 1;
        case 0x2f09df67: return 1;
        case 0x38ef7bff: return 1;
        case 0x3bdbef12: return 1;
        case 0x3ce3e31e: return 1;
        case 0x4121478d: return 1;
        case 0x464091db: return 1;
        case 0x47062d49: return 1;
        case 0x485a7ab0: return 1;
        case 0x4b66fe61: return 1;
        case 0x4d100f5b: return 1;
        case 0x504e76c7: return 1;
        case 0x570a705b: return 1;
        case 0x595488e9: return 1;
        case 0x5f546939: return 2;
        case 0x61af2a9d: return 1;
        case 0x641729c7: return 1;
        case 0x66530f8f: return 1;
        case 0x735f8059: return 1;
        case 0x75f833b7: return 1;
        case 0x784dbc8a: return 1;
        case 0x7894ac66: return 1;
        case 0x7c94263a: return 1;
        case 0x7ca207fa: return 1;
        case 0x80eb2507: return 1;
        case 0x819573dc: return 2;
        case 0x8ba04bed: return 1;
        case 0x8f2a140a: return 1;
        case 0x8f2dc08c: return 1;
        case 0x9505a530: return 1;
        case 0x9741c845: return 1;
        case 0x9ad04c9b: return 1;
        case 0x9ade46c2: return 1;
        case 0x9e012778: return 1;
        case 0xa1ad8d7e: return 1;
        case 0xa7112847: return 1;
        case 0xa7babb57: return 1;
        case 0xa87e05e6: return 1;
        case 0xae83e5b5: return 1;
        case 0xaeb01912: return 1;
        case 0xb1c8c9ce: return 1;
        case 0xb75de496: return 1;
        case 0xb8846283: return 1;
        case 0xbbe393d3: return 1;
        case 0xbd94b91b: return 1;
        case 0xc0b9e10c: return 1;
        case 0xc3ce56e0: return 1;
        case 0xc4bacaee: return 1;
        case 0xc66cb6aa: return 1;
        case 0xc7e47f4b: return 1;
        case 0xc8c55347: return 1;
        case 0xcdaf12f8: return 1;
        case 0xd3fbabac: return 3;
        case 0xdbfe0e91: return 1;
        case 0xdf4d1da1: return 1;
        case 0xdfb88c7f: return 1;
        case 0xe08bcd9c: return 1;
        case 0xe2d65e7d: return 1;
        case 0xe3500642: return 1;
        case 0xe60dabd5: return 1;
        case 0xed884ffb: return 2;
        case 0xee5b89cd: return 1;
        case 0xef4e4fe5: return 1;
        case 0xf17e8262: return 1;
        case 0xf2f5cfbc: return 1;
        case 0xf3c29d50: return 1;
        case 0xf635f38f: return 1;
        case 0xf8cb63dc: return 1;
        case 0xff5abb99: return 1;
        case 0xffc4f59e: return 2;
        default: return 0;
        }
    }

    private static double digit(ByteBuffer b, Field f, int index) {
        if (b.limit() != 872 || b.getChar(8) > 1 || b.getChar(10) > 100 ||
            b.getInt(12) != 0 || b.get(23) < 0) return Double.NaN;
        for (int i=16; i<872; i+=8) if (!Double.isFinite(b.getDouble(i))) return Double.NaN;
        if (index == 0) {
            if (f == Field.KIND) return 3;
            if (f == Field.TIME) return b.getDouble(16);
            if (f == Field.BATTERY_CHARGE) return b.getChar(10);
            if (f == Field.ERROR) return b.getChar(8);
        }
        int[] widths = {3,4,3,3,4,3,3,3,20,20,20,10,10};
        int group = f.ordinal() - Field.BASE_TRANSLATION.ordinal();
        if (group < 0 || index >= widths[group]) return Double.NaN;
        int offset = index;
        for (int i=0; i<group; i++) offset += widths[i];
        return b.getDouble(24 + 8*offset);
    }

    private static boolean text(ByteBuffer b, int at, int size) {
        if (at + size > b.limit()) return false;
        for (int j=0; j<size; j++) if (b.get(at+j) == 0) return false;
        try {
            StandardCharsets.UTF_8.newDecoder().decode(ByteBuffer.wrap(b.array(), at, size));
            return true;
        } catch (CharacterCodingException e) {
            return false;
        }
    }

    private static double ros(ByteBuffer b, Field f, int index, int octet) {
        if (b.limit() < 24 || b.getInt(12) < 0 || b.getInt(12) >= 1000000000 ||
            b.getChar(22) != 0) return Double.NaN;
        int count=b.getChar(16), flags=b.getChar(18), frame=b.getChar(20);
        if (count > 128 || flags > 7 || (count == 0 && flags != 0) ||
            frame > 255 || !text(b, 24, frame)) return Double.NaN;
        double answer=Double.NaN;
        if (index == 0) {
            if (f == Field.KIND) answer=2;
            if (f == Field.COUNT) answer=count;
            if (f == Field.SEC) answer=b.getInt(8);
            if (f == Field.NANOSEC) answer=b.getInt(12);
            if (f == Field.FRAME_LENGTH) answer=frame;
            if (f == Field.FRAME_BYTE && octet < frame) answer=b.get(24+octet)&255;
        }
        int at=24+frame;
        for (int i=0; i<count; i++) {
            if (at >= b.limit()) return Double.NaN;
            int n=b.get(at++)&255;
            if (n == 0 || n > 95 || !text(b, at, n)) return Double.NaN;
            if (i == index && f == Field.NAME_LENGTH) answer=n;
            if (i == index && f == Field.NAME_BYTE && octet < n) answer=b.get(at+octet)&255;
            at+=n;
        }
        if (b.limit()-at != 8*count*Integer.bitCount(flags)) return Double.NaN;
        for (int channel=0; channel<3; channel++) {
            if ((flags & (1 << channel)) == 0) continue;
            for (int i=0; i<count; i++, at+=8) {
                double value=b.getDouble(at);
                if (!Double.isFinite(value)) return Double.NaN;
                if (i == index && f.ordinal() == Field.POSITION.ordinal()+channel) answer=value;
            }
        }
        return answer;
    }

    private static double joints(ByteBuffer b, Field f, int index, int octet) {
        if (b.limit() < 20) return Double.NaN;
        int count=b.getChar(16), flags=b.getChar(18);
        if (count == 0 || count > 128 || flags > 3) return Double.NaN;
        double answer=Double.NaN;
        if (index == 0) {
            if (f == Field.KIND) answer=1;
            if (f == Field.COUNT) answer=count;
            if (f == Field.STAMP_LOW) answer=Integer.toUnsignedLong(b.getInt(8));
            if (f == Field.STAMP_HIGH) answer=Integer.toUnsignedLong(b.getInt(12));
        }
        String last="";
        int at=20;
        for (int i=0; i<count; i++) {
            if (at >= b.limit()) return Double.NaN;
            int n=b.get(at++)&255;
            if (n == 0 || n > 95 || at+n > b.limit()) return Double.NaN;
            String name=new String(b.array(), at, n, StandardCharsets.US_ASCII);
            if (!name.matches("[a-zA-Z0-9_./-]+") || name.compareTo(last) <= 0) return Double.NaN;
            last=name;
            if (i == index && f == Field.NAME_LENGTH) answer=n;
            if (i == index && f == Field.NAME_BYTE && octet < n) answer=b.get(at+octet)&255;
            at+=n;
            for (int channel=0; channel<3; channel++) {
                if (((1 | flags << 1) & (1 << channel)) == 0) continue;
                if (at+8 > b.limit()) return Double.NaN;
                double value=b.getDouble(at);
                if (!Double.isFinite(value)) return Double.NaN;
                if (i == index && f.ordinal() == Field.POSITION.ordinal()+channel) answer=value;
                at+=8;
            }
        }
        return at == b.limit() ? answer : Double.NaN;
    }
}
