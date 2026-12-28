# As on an old macOS: take away the newer names, right before the functions that have a fallback.
for path, function, name in (
        ("os/time.ss", "static int gerbil_realtime ", "CLOCK_REALTIME"),
        ("os/shared-memory.ss", "static int gerbil_shm_open_file ", "O_CLOEXEC"),
        ("net/ssl/authority.ss", "static int ffi_ca_open ", "O_CLOEXEC"),
        ("os/process-native.h", "static int gerbil_dup_high(", "F_DUPFD_CLOEXEC")):
    path = "src/std/" + path
    text = open(path).read()
    assert text.count(function) == 1, path
    open(path, "w").write(text.replace(function, "#undef " + name + "\n" + function))
