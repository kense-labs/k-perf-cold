namespace perf_cold_core;

import std;

inline fn monotonic_nonneg(ts: const i64[:]) -> bool {
    if ts.len < 2 || ts[0] < 0 { return false; }
    for i in 1..ts.len {
        if ts[i] < ts[i - 1] { return false; }
    }
    return true;
}
