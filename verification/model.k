import std;
import etl_source from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { var s = str(""); for j in 8 { s.append(if j == i / 8 { "x\n" } else { "1\n" }); }
        let n = i % 8 + 1; var b = etl_source::Batch { .. }; let ok = etl_source::read_batch(s, 0, n, b);
        law(i, i / 8 >= n, ok, if ok { b.n == n && b.next == 2 * n } else { b.n == 0 && b.next == 0 }); }
}
