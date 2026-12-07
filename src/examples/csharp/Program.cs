using System;

internal static class Program
{
    public static int Main()
    {
        int[] samples = { 3, 5, 7 };
        int total = 0;
        foreach (int sample in samples)
            total += sample;
        Console.WriteLine($"C# sample total: {total}");
        return total == 15 ? 0 : 1;
    }
}
