(import :std/os/memory-native :std/os/memory)
(export main)
(def (main . args) (displayln "memory " (exact-integer? (native-available-memory)) " " (> (native-available-memory) 1000000) " " (> (available-memory) 1000000)))
