targets = [
    # keep sorted
    "honu",
    "honu16k",
    "art",
    "bengal",
    "art16k",
    "canoe",
    "gen3auto",
    "malabar",
    "monaco",
    "niobe",
    "parrot",
    "seraph",
    "shikra",
    "sun",
    "vienna",
    "x1p42100",
    "waipio",
]

la_variants = [
    # keep sorted
    "consolidate",
    "perf",
    "gki",
]

# Memory-optimized ("tiny") SKUs. Each base chip listed here yields a
# "<chip>_tiny" LA target, which needs its own targets/<chip>_tiny.bzl
# because the trimmed module/config set differs per chip.
tiny_target_bases = [
    # keep sorted
    "shikra",
]

tiny_targets = ["{}_tiny".format(t) for t in tiny_target_bases]

le_targets = [
    # keep sorted
    "alor-le",
    "bengal-le",
    "pebble-le",
    "sun-allyes",
]

le_variants = [
    # keep sorted
    "debug-defconfig",
    "perf-defconfig",
    "defconfig",
]

vm_types = [
    "tuivm",
    "oemvm",
]

vm_target_bases = [
    "honu",
    "art",
    "shikra",
    "sun",
    "canoe",
    "malabar",
    "parrot",
]

vm_targets = ["{}-{}".format(t, vt) for t in vm_target_bases for vt in vm_types]

vm_variants = [
    # keep sorted
    "debug-defconfig",
    "defconfig",
]

def get_all_la_variants():
    return [(t, v) for t in targets + tiny_targets for v in la_variants]

def get_all_le_variants():
    return [(t, v) for t in le_targets for v in le_variants]

def get_all_vm_variants():
    return [(t, v) for t in vm_targets for v in vm_variants]

def get_all_non_la_variants():
    return get_all_le_variants() + get_all_vm_variants()

def get_all_variants():
    return get_all_la_variants() + get_all_le_variants() + get_all_vm_variants()
