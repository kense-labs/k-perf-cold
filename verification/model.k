import std;
import perf_cold from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let p1s = [-5, 10, 20];
    let p2s = [15, 20, 40];
    for i1 in 0..3 {
        for i2 in 0..3 {
            let t1 = p1s[i1];
            let t2 = p2s[i2];
            let cp = [0, t1, t2];
            let exp = t1 >= 0 && t2 >= t1;
            let d0 = t1;
            let d1 = t2 - t1;
            let ws = if d1 > d0 { 1 } else { 0 };
            let r = perf_cold::startup_times(cp[..]);
            let post = if exp { r.rc == 0 && r.total_ms == t2 && r.slowest_phase == ws && r.slowest_ms == max(d0, d1) } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
