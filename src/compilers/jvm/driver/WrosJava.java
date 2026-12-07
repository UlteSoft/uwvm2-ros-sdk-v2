import com.sun.source.util.JavacTask;
import com.sun.source.util.TaskEvent;
import com.sun.source.util.TaskListener;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;
import java.util.regex.Pattern;
import java.util.stream.Collectors;
import javax.lang.model.SourceVersion;
import javax.tools.ToolProvider;

/** Compile user source with the installed OpenJDK, WROS TeaVM port and C backend. */
public final class WrosJava {
    private static final Pattern TARGET = Pattern.compile("wasm(32|64)(?:_adm([1-9][0-9]*))?");
    private final TreeSet<Path> sources = new TreeSet<>();
    private final List<Path> applicationClasspath = new ArrayList<>();
    private final Map<String, String> debugSources = new HashMap<>();
    private final Path sdk;
    private final Path toolchain;
    private final String platform;
    private String mainClass;
    private String target = "wasm64_adm16";
    private String optimize = "-O2";
    private Boolean memory64;
    private Boolean memtag;
    private boolean exceptions = true;
    private boolean debug;
    private Path output;
    private Path keep;

    private WrosJava(Path sdk) throws IOException {
        this.sdk = sdk;
        toolchain = sdk.resolve("share/toolchains/teavm");
        platform = Files.readString(toolchain.resolve("platform")).strip();
    }

    private void source(Path file) throws IOException {
        if (!Files.isRegularFile(file) || !file.toString().endsWith(".java")) {
            throw new IllegalArgumentException("expected a Java source file: " + file);
        }
        sources.add(file.toRealPath());
    }

    private void sourceRoot(Path root) throws IOException {
        if (!Files.isDirectory(root)) throw new IllegalArgumentException("missing source directory: " + root);
        try (var entries = Files.walk(root)) {
            var files = entries.filter(file -> file.toString().endsWith(".java") && Files.isRegularFile(file)).toList();
            if (files.isEmpty()) throw new IllegalArgumentException("empty source directory: " + root);
            for (Path file : files) source(file);
        }
    }

    private static String option(String[] args, int index) {
        if (index >= args.length) throw new IllegalArgumentException("missing value after " + args[index - 1]);
        return args[index];
    }

    private void parse(String[] args) throws IOException {
        boolean filesOnly = false;
        boolean threads = false;
        for (int i = 1; i < args.length; ++i) {
            String arg = args[i];
            if (filesOnly || !arg.startsWith("-")) {
                source(Path.of(arg));
                continue;
            }
            switch (arg) {
                case "--" -> filesOnly = true;
                case "--main-class" -> mainClass = option(args, ++i);
                case "--source-root" -> sourceRoot(Path.of(option(args, ++i)));
                case "--class-path" -> {
                    Path entry = Path.of(option(args, ++i)).toRealPath();
                    if (!Files.isDirectory(entry) && (!Files.isRegularFile(entry) || !entry.toString().endsWith(".jar"))) {
                        throw new IllegalArgumentException("expected a class directory or JAR: " + entry);
                    }
                    applicationClasspath.add(entry);
                }
                case "--keep-work" -> keep = Path.of(option(args, ++i)).toAbsolutePath();
                case "-o", "--output" -> output = Path.of(option(args, ++i)).toAbsolutePath();
                case "-g" -> debug = true;
                case "-O0", "-O1", "-O2", "-O3", "-Os", "-Oz" -> optimize = arg;
                case "--target" -> target = option(args, ++i);
                case "--platform", "--core" -> {
                    String expected = arg.equals("--platform") ? platform : "3.0";
                    if (!option(args, ++i).equals(expected)) {
                        throw new IllegalArgumentException(arg + " must match " + expected);
                    }
                }
                case "--memory64", "--no-memory64" -> memory64 = arg.equals("--memory64");
                case "--mte", "--no-mte" -> memtag = arg.equals("--mte");
                case "--eh", "--no-eh" -> exceptions = arg.equals("--eh");
                case "--threads", "--no-threads" -> threads = arg.equals("--threads");
                default -> throw new IllegalArgumentException("unsupported Java build option: " + arg);
            }
        }
        if (mainClass == null || !SourceVersion.isName(mainClass)) {
            throw new IllegalArgumentException("--main-class requires a Java binary name");
        }
        if (output == null || !output.toString().endsWith(".wasm") || sources.isEmpty()) {
            throw new IllegalArgumentException("provide Java sources and -o OUTPUT.wasm");
        }
        var abi = TARGET.matcher(target);
        if (!abi.matches()) throw new IllegalArgumentException("expected wasm32, wasm64 or wasmN_admM");
        int addressBits = Integer.parseInt(abi.group(1));
        int ignored = abi.group(2) == null ? 0 : Integer.parseInt(abi.group(2));
        if (ignored >= addressBits) throw new IllegalArgumentException("ADM width must be smaller than the ABI width");
        if (memtag == null) memtag = ignored >= 4;
        if (memtag && ignored < 4) throw new IllegalArgumentException("MTE requires at least four ADM bits");
        if (threads) throw new IllegalArgumentException("the TeaVM C collector requires a serial guest");
    }

    private static String classpath(List<Path> paths) {
        for (Path path : paths) {
            if (path.toString().contains(File.pathSeparator)) {
                throw new IllegalArgumentException("a class path entry contains the path separator: " + path);
            }
        }
        return paths.stream().map(Path::toString).collect(Collectors.joining(File.pathSeparator));
    }

    /** Associate the JVM package-relative SourceFile with the input parsed by javac. */
    private void recordDebugSources(JavacTask task) {
        Path cwd = Path.of("").toAbsolutePath().normalize();
        task.addTaskListener(new TaskListener() {
            @Override
            public void finished(TaskEvent event) {
                if (event.getKind() != TaskEvent.Kind.PARSE) return;
                var unit = event.getCompilationUnit();
                Path file = Path.of(unit.getSourceFile().toUri()).toAbsolutePath().normalize();
                var pkg = unit.getPackageName();
                String logical = (pkg == null ? "" : pkg.toString().replace('.', '/') + "/") + file.getFileName();
                String physical = (file.startsWith(cwd) ? cwd.relativize(file) : file).toString();
                // Class files can identify two different source files by the same package and basename.
                // Retain the original key when javac's input set cannot disambiguate them.
                debugSources.merge(logical, physical, (left, right) -> left.equals(right) ? left : logical);
            }
        });
    }

    private void compile(Path work) throws Exception {
        Path classes = Files.createDirectory(work.resolve("classes"));
        Path generated = Files.createDirectory(work.resolve("generated"));
        List<Path> inputs = new ArrayList<>();
        inputs.add(toolchain.resolve("runtime"));
        inputs.add(classes);
        for (String name : Files.readAllLines(toolchain.resolve("jars.list"))) {
            inputs.add(toolchain.resolve("jars").resolve(name));
        }
        inputs.addAll(applicationClasspath);
        var javac = ToolProvider.getSystemJavaCompiler();
        if (javac == null || Runtime.version().feature() != 21) {
            throw new IOException("the selected JDK must contain the Java 21 compiler module");
        }
        var flags = new ArrayList<>(List.of("-source", "21", "-target", "21", "-g", "-proc:none",
                "-encoding", "UTF-8", "-classpath", classpath(inputs), "-d", classes.toString()));
        try (var manager = javac.getStandardFileManager(null, java.util.Locale.ROOT, java.nio.charset.StandardCharsets.UTF_8)) {
            var units = manager.getJavaFileObjectsFromPaths(sources);
            var task = (JavacTask) javac.getTask(null, manager, null, flags, null, units);
            if (debug) recordDebugSources(task);
            if (!task.call()) throw new IOException("javac failed");
        }
        if (!Files.isRegularFile(classes.resolve(mainClass.replace('.', '/') + ".class"))) {
            throw new IOException("javac did not emit the requested entry: " + mainClass);
        }
        Translate.run(new String[]{"C", generated.toString(), classpath(inputs), mainClass, Boolean.toString(exceptions)},
                debugSources);
        Path entry = generated.resolve("wros_entry.c");
        Files.copy(sdk.resolve("src/compilers/jvm/driver/entry.c"), entry);
        Path linked = work.resolve("linked.wasm");
        Path nativeCompiler = sdk.resolve("libexec/java-c/bin/wrc");
        if (!Files.isExecutable(nativeCompiler)) {
            nativeCompiler = sdk.getParent().getParent().resolve("c/binary/bin/wrc");
        }
        var command = new ArrayList<>(List.of(nativeCompiler.toString(), "--target", target, "--core", "3.0",
                exceptions ? "--eh" : "--no-eh", memtag ? "--mte" : "--no-mte",
                "--no-threads", "--reactor", "--export", "_start", optimize));
        if (memory64 != null) command.add(memory64 ? "--memory64" : "--no-memory64");
        if (exceptions) command.add("--sjlj");
        if (memtag) command.addAll(List.of("-D", "__WASM_MEMTAG__=1"));
        // The C SDK enables debug info by default. The managed driver exposes it through -g.
        command.add(debug ? "-g" : "--no-debug");
        command.addAll(List.of(entry.toString(), "-o", linked.toString()));
        var builder = new ProcessBuilder(command).inheritIO();
        builder.environment().put("TMPDIR", work.toString());
        if (builder.start().waitFor() != 0) throw new IOException("WROS C link failed");
        try (var wasm = Files.newInputStream(linked)) {
            if (!Arrays.equals(wasm.readNBytes(8), new byte[]{0,'a','s','m',1,0,0,0})) {
                throw new IOException("the linker did not produce a Core WebAssembly module");
            }
        }
        Path pending = Files.createTempFile(output.getParent(), ".wrjava-", ".wasm");
        try {
            Files.copy(linked, pending, StandardCopyOption.REPLACE_EXISTING);
            Files.move(pending, output, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
        } finally { Files.deleteIfExists(pending); }
    }

    private void run() throws Exception {
        sourceRoot(sdk.resolve("include/u2rosv2/universal/java/src"));
        if (!platform.equals("generic")) sourceRoot(sdk.resolve("include/u2rosv2/platform").resolve(platform).resolve("java/src"));
        Files.createDirectories(output.getParent());
        Path work = keep != null ? Files.createDirectory(keep)
                : Files.createTempDirectory(output.getParent(), ".wrjava-build-");
        try {
            compile(work);
        } finally {
            if (keep == null) {
                try (var entries = Files.walk(work)) {
                    for (Path file : entries.sorted(Comparator.reverseOrder()).toList()) Files.delete(file);
                }
            }
        }
    }

    public static void main(String[] args) {
        try {
            var driver = new WrosJava(Path.of(args[0]));
            driver.parse(args);
            driver.run();
        } catch (Exception error) {
            System.err.println("wrjava: " + error);
            if (!(error instanceof IOException || error instanceof IllegalArgumentException)) {
                error.printStackTrace(System.err);
            }
            System.exit(1);
        }
    }
}
