namespace perf_cold;

import std;
import .internal.perf_cold_core;

struct ColdStartReport {
    ok:            bool = false,
    rc:            i64  = 0,
    total_ms:      i64  = 0,
    slowest_phase: i64  = 0,
    slowest_ms:    i64  = 0,
}

inline fn cold_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "cold-start checkpoints must contain >=2 monotonic non-negative timestamps";
}

inline fn startup_times(checkpoints: const i64[:]) -> ColdStartReport {
    if !perf_cold_core::monotonic_nonneg(checkpoints) {
        return ColdStartReport { ok: false, rc: 1, .. };
    }
    var slow_idx: i64 = 0;
    var slow_dur: i64 = -1;
    for i in 0..checkpoints.len - 1 {
        let dur = checkpoints[i + 1] - checkpoints[i];
        if dur > slow_dur {
            slow_dur = dur;
            slow_idx = i;
        }
    }
    let total = checkpoints[checkpoints.len - 1] - checkpoints[0];
    return ColdStartReport { ok: true, rc: 0, total_ms: total, slowest_phase: slow_idx, slowest_ms: slow_dur };
}
