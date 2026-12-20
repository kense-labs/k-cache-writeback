import std;
import cache_writeback from "..";

fn main() {
    var c = cache_writeback::WriteBackCache { len: 3, .. };
    c.vals[0] = 10; c.dirty[0] = true;
    c.vals[1] = 20; c.dirty[1] = false;
    c.vals[2] = 30; c.dirty[2] = true;

    let r1 = cache_writeback::flush_dirty(c, 1);
    assert(r1.ok && r1.flushed == 1 && r1.remaining_dirty == 1 && c.persisted_sum == 10);
    let r2 = cache_writeback::flush_dirty(c, 5);
    assert(r2.ok && r2.flushed == 1 && r2.remaining_dirty == 0 && c.persisted_sum == 40);

    let bad = cache_writeback::flush_dirty(c, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(cache_writeback::writeback_diagnostic(bad.rc) == "invalid flush batch limit");
    print("E2E OK");
}
