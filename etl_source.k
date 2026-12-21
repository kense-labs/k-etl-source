namespace etl_source;

import std;

struct Batch { values: i64[128] = [0; 128], n: i64 = 0, next: i64 = 0 }
inline fn read_batch(s: const u8[:], start: i64, limit: i64, out: Batch&) -> bool {
    if start < 0 || start > s.len || limit <= 0 || limit > 128 { return false; }
    if start > 0 && start < s.len && s[start - 1] != 10 { return false; }
    var tmp = Batch { .. }; tmp.next = start;
    while tmp.next < s.len && tmp.n < limit {
        let row, tail, has = split_once(s[min(max(tmp.next, 0), s.len)..], '\n'); let x, ok = parse_int(trim(row)); if !ok { return false; }
        tmp.values[tmp.n & 127] = x; tmp.n += 1; tmp.next += row.len + (if has { 1 } else { 0 }); }
    out = tmp; return true;
}
