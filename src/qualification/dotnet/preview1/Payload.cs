using System.Runtime.InteropServices;
public static class Payload {
    public static long Crunch(int n) {
        long answer = 17;
        for (int i = 0; i < n; ++i)
            answer = unchecked(answer * 31 + (long)i * (i + 7));
        return answer;
    }
}
