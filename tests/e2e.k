import std;
import binaryfmt_core from "..";

fn main() {
    // nsz=5 (align4=8), dsz=3 (align4=4), type=1 => total 12+8+4 = 24 bytes
    let buf: u8[24] = [
        5, 0, 0, 0, 3, 0, 0, 0, 1, 0, 0, 0,
        67, 79, 82, 69, 0, 0, 0, 0,
        1, 2, 3, 0,
    ];
    let r = binaryfmt_core::read_notes(buf[..]);
    assert(r.ok && r.note_count == 1 && r.prstatus_count == 1);

    let trunc: u8[20] = [
        5, 0, 0, 0, 3, 0, 0, 0, 1, 0, 0, 0,
        67, 79, 82, 69, 0, 0, 0, 0,
    ];
    let bad = binaryfmt_core::read_notes(trunc[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(binaryfmt_core::core_diagnostic(bad.rc) == "truncated or malformed ELF core PT_NOTE segment");
    var emp: u8[>..] = [];
    let e1a = binaryfmt_core::read_notes(emp[..]);
    assert(!e1a.ok && e1a.rc == 1);
    let short_n: u8[4] = [0, 0, 0, 0];
    let e1b = binaryfmt_core::read_notes(short_n[..]);
    assert(!e1b.ok && e1b.rc == 1);
    print("E2E OK");
}
