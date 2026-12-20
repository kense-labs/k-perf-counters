import std;
import perf_counters from "..";

fn main() {
    let r = perf_counters::read_counter(1000, 1500, 2000, 3000);
    assert(r.ok && r.cycles == 500 && r.instructions == 1000 && r.ipc_milli == 2000);

    let zero = perf_counters::read_counter(1000, 1000, 2000, 2100);
    assert(!zero.ok && zero.rc == 1);
    assert(perf_counters::counters_diagnostic(zero.rc) == "regressed hardware counter or zero elapsed cycles");
    let e1 = perf_counters::read_counter(-1, 100, 0, 100);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
