import std;
import cache_writeback from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for lim in 0..4 {
        for mask in 0..8 {
            var c = cache_writeback::WriteBackCache { len: 3, .. };
            var init_d: i64 = 0;
            for i in 0..3 {
                c.vals[i] = (i + 1) * 10;
                c.dirty[i] = (mask & (1 << i)) != 0;
                if c.dirty[i] { init_d += 1; }
            }
            let exp = lim > 0;
            let wf = if init_d < lim { init_d } else { lim };
            let wr = init_d - wf;
            let r = cache_writeback::flush_dirty(c, lim);
            let post = if exp {
                r.rc == 0 && r.flushed == wf && r.remaining_dirty == wr
            } else {
                r.rc > 0 && r.flushed == 0 && c.persisted_sum == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
