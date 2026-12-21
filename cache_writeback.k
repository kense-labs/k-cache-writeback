namespace cache_writeback;

import std;
import .internal.cache_writeback_core;

struct WriteBackCache {
    len:           i64     = 0,
    vals:          i64[8]  = [0; 8],
    dirty:         bool[8] = [false; 8],
    persisted_sum: i64     = 0,
}

struct FlushReport {
    ok:              bool = false,
    rc:              i64  = 0,
    flushed:         i64  = 0,
    remaining_dirty: i64  = 0,
}

inline fn writeback_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid flush batch limit";
}

inline fn flush_dirty(c: WriteBackCache&, max_flush: i64) -> FlushReport {
    if max_flush <= 0 || c.len < 0 || c.len > 8 {
        return FlushReport { ok: false, rc: 1, flushed: 0, remaining_dirty: 0 };
    }
    var flushed: i64 = 0;
    for i in 0..c.len {
        if c.dirty[i] && flushed < max_flush {
            c.dirty[(i) & 7] = false;
            c.persisted_sum += c.vals[(i) & 7];
            flushed += 1;
        }
    }
    let rem = cache_writeback_core::count_dirty(c.dirty[..], c.len);
    return FlushReport { ok: true, rc: 0, flushed: flushed, remaining_dirty: rem };
}
