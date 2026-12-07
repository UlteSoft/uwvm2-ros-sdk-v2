"""Embed the built base package and the timezone data shipped by GNU R."""
import hashlib
import json
from zipfile import ZipFile


def embed(build, zoneinfo_archive, destination):
    """Write immutable data with the path names used by the upstream evaluator."""
    files = {
        "/wros/R/library/base/R/base": build / "library/base/R/base",
        "/wros/R/library/base/R/Rprofile": build / "library/base/R/Rprofile",
        "/wros/R/etc/Renviron": build / "etc/Renviron",
        "/wros/R/etc//Renviron": build / "etc/Renviron",
    }
    base_files = {key: path.read_bytes() for key, path in files.items()}
    zones = {}
    with ZipFile(zoneinfo_archive) as archive:
        for entry in archive.infolist():
            if entry.is_dir() or not entry.filename.startswith("zoneinfo/"):
                continue
            name = "/wros/R/share/" + entry.filename
            raw = archive.read(entry)
            if raw.startswith(b"TZif"):
                zones[name] = raw
            elif name.rsplit("/", 1)[-1] in ("iso3166.tab", "zone.tab", "zone1970.tab", "VERSION"):
                base_files[name] = raw
    if not zones:
        raise ValueError("the R release contains no TZif data")
    hashes, offsets = {}, {}
    data = bytearray()
    with destination.open("w") as output:
        output.write('#define _GNU_SOURCE\n#include <stdio.h>\n#include <string.h>\n#include <sys/types.h>\n')
        for table, records in (("base", base_files), ("zones", zones)):
            output.write("static const struct file_entry { const char *name; size_t start, size; }\n"
                         if table == "base" else "static const struct file_entry\n")
            output.write(table + "[] = {\n")
            for name, raw in sorted(records.items()):
                if raw not in offsets:
                    offsets[raw] = len(data)
                    data.extend(raw)
                hashes[name] = hashlib.sha256(raw).hexdigest()
                output.write(f"    {{{json.dumps(name)}, {offsets[raw]}, {len(raw)}}},\n")
            output.write("};\n")
        output.write("static const unsigned char data[] = {\n")
        for start in range(0, len(data), 64):
            output.write(",".join(str(b) for b in data[start:start + 64]) + ",\n")
        output.write("""};
static const struct file_entry *find(const char *name, const struct file_entry *entries, size_t count)
{
    size_t lo = 0, hi = count;
    while (lo < hi) {
        size_t mid = lo + (hi - lo) / 2;
        int order = strcmp(name, entries[mid].name);
        if (order == 0) return entries + mid;
        if (order < 0) hi = mid;
        else lo = mid + 1;
    }
    return NULL;
}
int wros_r_open_base(const char *name, FILE **stream)
{
    const struct file_entry *file = find(name, base, sizeof base / sizeof *base);
    if (!file) return 0;
    *stream = fmemopen((void *)(data + file->start), file->size, "r");
    return 1;
}
int wros_r_zoneinfo(const char *name, char *bytes, size_t capacity, ssize_t *length)
{
    const struct file_entry *file = find(name, zones, sizeof zones / sizeof *zones);
    if (!file) return 0;
    size_t n = file->size < capacity ? file->size : capacity;
    memcpy(bytes, data + file->start, n);
    *length = (ssize_t)n;
    return 1;
}
""")
    return hashes
