// Copyright (c) UlteSoft. Licensed under the APL-2.0 License.
using System;
using System.Buffers.Binary;
using System.IO;
using System.Reflection.Metadata;
using System.Reflection.PortableExecutable;

if (args.Length != 2 || !int.TryParse(args[1], out int expected))
    return 2;

using var source = File.OpenRead(args[0]);
using var image = new PEReader(source);
MetadataReader metadata = image.GetMetadataReader();

foreach (TypeDefinitionHandle handle in metadata.TypeDefinitions)
{
    TypeDefinition type = metadata.GetTypeDefinition(handle);
    if (!metadata.StringComparer.Equals(type.Namespace, "System") ||
        !metadata.StringComparer.Equals(type.Name, "IntPtr"))
        continue;

    foreach (MethodDefinitionHandle methodHandle in type.GetMethods())
    {
        MethodDefinition method = metadata.GetMethodDefinition(methodHandle);
        if (!metadata.StringComparer.Equals(method.Name, "get_Size") || method.RelativeVirtualAddress == 0)
            continue;

        // The pinned Release CoreLib returns a compile-time pointer size.
        ReadOnlySpan<byte> body = image.GetMethodBody(method.RelativeVirtualAddress).GetILBytes();
        int width = body switch
        {
            [>= 0x16 and <= 0x1e, 0x2a] => body[0] - 0x16,
            [0x1f, _, 0x2a] => (sbyte)body[1],
            [0x20, _, _, _, _, 0x2a] => BinaryPrimitives.ReadInt32LittleEndian(body[1..]),
            _ => 0,
        };
        if (width == expected)
            return 0;
        Console.Error.WriteLine($"CoreLib IntPtr.Size is {width} bytes, expected {expected}");
        return 1;
    }
}

Console.Error.WriteLine("CoreLib does not define System.IntPtr.Size");
return 1;
