// Copyright (c) UlteSoft. Licensed under the APL-2.0 License.
using System;
using System.Diagnostics;
using System.Text.Json;

static class Program
{
    static int Main(string[] args)
    {
        long start = Stopwatch.GetTimestamp();
        long sum = 0;
        for (var i = 0; i < 20000; i++)
        {
            using var document = JsonDocument.Parse("{\"samples\":[0,1,2,3],\"multiplier\":1}");
            var root = document.RootElement;
            sum += root.GetProperty("samples")[2].GetInt32() * (i / 2)
                 + (i % 2) * root.GetProperty("multiplier").GetInt32();
        }
        if (sum != 199990000L)
            return 4;

        long nanoseconds = (long)(Stopwatch.GetElapsedTime(start).TotalMilliseconds * 1000000.0);
        Console.WriteLine("wros-cs-json proof=" + sum + " clock-ns=" + nanoseconds);
        return nanoseconds > 0 ? 0 : 5;
    }
}
