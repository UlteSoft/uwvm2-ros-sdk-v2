#nullable enable

using System;
using System.Reflection;

internal static class ReflectionFrames
{
    private readonly record struct Entry(string Text, int Count);

    private static int InvokeLarge(
        int a, int b, int c, int d, int e, int f, int g, int h, int i,
        int j, int k, int l, int m, int n, int o, int p, int q, ref Entry? value)
    {
        GC.Collect();
        Entry original = value ?? throw new InvalidOperationException("Missing nullable argument");
        value = new Entry(original.Text + "-updated", original.Count + 1);
        return a + b + c + d + e + f + g + h + i + j + k + l + m + n + o + p + q + original.Count;
    }

    private static int Main()
    {
        MethodInfo? method = typeof(ReflectionFrames).GetMethod(nameof(InvokeLarge), BindingFlags.Static | BindingFlags.NonPublic);
        if (method is null)
            return 1;

        object?[] arguments = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, new Entry("root", 9) };
        if (method.Invoke(null, arguments) is not int result || result != 162 ||
            arguments[17] is not Entry updated || updated.Text != "root-updated" || updated.Count != 10)
            return 2;

        Array array = Array.CreateInstance(typeof(int), new[] { 3, 2 }, new[] { -2, 4 });
        array.SetValue(result, -2, 5);
        var clone = (Array)array.Clone();
        if (clone.GetLowerBound(0) != -2 || clone.GetLowerBound(1) != 4 || clone.GetValue(-2, 5) is not int value || value != result)
            return 3;

        Console.WriteLine("wros-cs-reflection proof=" + result);
        return 0;
    }
}
