using System.Runtime.CompilerServices;

public static class Payload
{
    [MethodImpl(MethodImplOptions.NoInlining)]
    private static long Crunch(int n)
    {
        int[] values = new int[n];
        for (int i = 0; i < n; ++i)
            values[i] = i * (i + 7);
        return Fold(values);
    }

    [MethodImpl(MethodImplOptions.NoInlining)]
    private static long Fold(int[] values)
    {
        long result = 17;
        foreach (int value in values)
            result = unchecked(result * 31 + value);
        return result;
    }

    /// <summary>Allocate, populate and read an array in the Mono AOT guest.</summary>
    public static int Main()
    {
        return unchecked((ulong)Crunch(32)) == 10643924237713316977UL ? 0 : 16;
    }
}
