namespace binaryfmt_core_core;

import std;

inline fn align4(n: i64) -> i64 {
    return ((n + 3) >> 2) << 2;
}

inline fn u32_le(b: const u8[:], pos: i64) -> i64 {
    let p1 = pos + 1; let p2 = pos + 2; let p3 = pos + 3;
    let b0: i64 = if pos >= 0 && pos < b.len { b[pos] } else { 0 };
    let b1: i64 = if p1 >= 0 && p1 < b.len { b[p1] } else { 0 };
    let b2: i64 = if p2 >= 0 && p2 < b.len { b[p2] } else { 0 };
    let b3: i64 = if p3 >= 0 && p3 < b.len { b[p3] } else { 0 };
    return b0 | (b1 << 8) | (b2 << 16) | (b3 << 24);
}
