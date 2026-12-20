import std;
import binaryfmt_core from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let nszs: u8[4] = [3, 4, 5, 9];
    let dszs: u8[3] = [3, 4, 8];
    for ni in 0..4 {
        for di in 0..3 {
            for tp in 1..3 {
                let ns = nszs[ni];
                let ds = dszs[di];
                let t8: u8 = if tp == 1 { 1 } else { 2 };
                let buf: u8[20] = [
                    ns, 0, 0, 0, ds, 0, 0, 0, t8, 0, 0, 0,
                    1, 2, 3, 4, 5, 6, 7, 8,
                ];
                let ni_v: i64 = ns;
                let di_v: i64 = ds;
                let an = ((ni_v + 3) / 4) * 4;
                let ad = ((di_v + 3) / 4) * 4;
                let exp = 12 + an + ad == 20;
                let r = binaryfmt_core::read_notes(buf[..]);
                let post = if exp { r.rc == 0 && r.note_count == 1 && r.prstatus_count == (if tp == 1 { 1 } else { 0 }) } else { r.rc == 1 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
