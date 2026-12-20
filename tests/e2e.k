import std;
import perf_cold from "..";

fn main() {
    let cp = [0, 20, 40, 45]; // phases: 20, 20, 5 -> earliest slowest phase is 0
    let r = perf_cold::startup_times(cp[..]);
    assert(r.ok && r.total_ms == 45 && r.slowest_phase == 0 && r.slowest_ms == 20);

    let bad = [0, 30, 20];
    let br = perf_cold::startup_times(bad[..]);
    assert(!br.ok && br.rc == 1);
    assert(perf_cold::cold_diagnostic(br.rc) == "cold-start checkpoints must contain >=2 monotonic non-negative timestamps");
    print("E2E OK");
}
