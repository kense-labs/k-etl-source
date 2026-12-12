import std;
import etl_source from "..";

fn main() {
    let s = "1\r\n2\n3"; var b = etl_source::Batch { .. }; assert(etl_source::read_batch(s, 0, 2, b) && b.n == 2 && b.next == 5);
    assert(etl_source::read_batch(s, b.next, 2, b) && b.n == 1 && b.values[0] == 3);
    assert(etl_source::read_batch(s, 5, 2, b) && b.values[0] == 3);
    print("E2E OK");
}
