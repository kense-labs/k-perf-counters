namespace perf_counters_core;

import std;

inline fn ipc_milli(dinstr: i64, dcycles: i64) -> i64 {
    return (dinstr * 1000) / dcycles;
}
