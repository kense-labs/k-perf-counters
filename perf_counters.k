namespace perf_counters;

import std;
import .internal.perf_counters_core;

struct PmuDelta {
    ok:           bool = false,
    rc:           i64  = 0,
    cycles:       i64  = 0,
    instructions: i64  = 0,
    ipc_milli:    i64  = 0,
}

inline fn counters_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "regressed hardware counter or zero elapsed cycles";
}

inline fn read_counter(start_cycles: i64, end_cycles: i64, start_instr: i64, end_instr: i64) -> PmuDelta {
    if start_cycles < 0 || start_instr < 0 {
        return PmuDelta { ok: false, rc: 1, .. };
    }
    if end_cycles <= start_cycles || end_instr < start_instr {
        return PmuDelta { ok: false, rc: 1, .. };
    }
    let dc = end_cycles - start_cycles;
    let di = end_instr - start_instr;
    return PmuDelta { ok: true, rc: 0, cycles: dc, instructions: di, ipc_milli: perf_counters_core::ipc_milli(di, dc) };
}
