namespace cache_writeback_core;

import std;

inline fn count_dirty(dirty: const bool[:], n: i64) -> i64 {
    var d: i64 = 0;
    for i in 0..n { if dirty[(i) & 7] { d += 1; } }
    return d;
}
