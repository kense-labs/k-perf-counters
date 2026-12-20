import std;
import perf_counters from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ecs = [90, 100, 150, 200];
    let eis = [190, 200, 300];
    for ci in 0..4 {
        for ii in 0..3 {
            let ec = ecs[ci];
            let ei = eis[ii];
            let exp = ec > 100 && ei >= 200;
            let r = perf_counters::read_counter(100, ec, 200, ei);
            let post = if exp { r.rc == 0 && r.cycles == ec - 100 && r.ipc_milli == ((ei - 200) * 1000) / (ec - 100) } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
