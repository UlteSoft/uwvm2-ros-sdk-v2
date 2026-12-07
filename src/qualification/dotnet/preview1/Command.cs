using System.Runtime.CompilerServices;
#if WROS_SCENE
using System.Runtime.InteropServices;
#endif

public static class Payload
{
#if WROS_SCENE
    [DllImport("wros_sdk", EntryPoint = "wros_scene_abi")]
    private static extern uint SceneAbi();
#endif

    [MethodImpl(MethodImplOptions.NoInlining)]
    public static long Crunch(int n)
    {
        long result = 17;
        for (int i = 0; i < n; ++i)
            result = unchecked(result * 31 + (long)i * (i + 7));
        return result;
    }

    public static int Main()
    {
#if WROS_SCENE
        if (SceneAbi() != 2)
            return 18;
#endif
        return unchecked((ulong)Crunch(32)) == 10643924237713316977UL ? 0 : 16;
    }
}
