namespace binaryfmt_core;

import std;
import .internal.binaryfmt_core_core;

struct CoreNotes {
    ok:             bool = false,
    rc:             i64  = 0,
    note_count:     i64  = 0,
    prstatus_count: i64  = 0,
}

inline fn core_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "truncated or malformed ELF core PT_NOTE segment";
}

// Note entry: [namesz(4), descsz(4), type(4), name(align4), desc(align4)]
inline fn read_notes(b: const u8[:]) -> CoreNotes {
    if b.len == 0 {
        return CoreNotes { ok: false, rc: 1, .. };
    }
    var pos:   i64 = 0;
    var notes: i64 = 0;
    var prst:  i64 = 0;
    while pos < b.len {
        if b.len - pos < 12 {
            return CoreNotes { ok: false, rc: 1, .. };
        }
        let nsz = binaryfmt_core_core::u32_le(b, pos);
        let dsz = binaryfmt_core_core::u32_le(b, pos + 4);
        let ntype = binaryfmt_core_core::u32_le(b, pos + 8);
        let step = 12 + binaryfmt_core_core::align4(nsz) + binaryfmt_core_core::align4(dsz);
        if nsz < 0 || dsz < 0 || step > b.len - pos {
            return CoreNotes { ok: false, rc: 1, .. };
        }
        notes += 1;
        if ntype == 1 { prst += 1; } // NT_PRSTATUS=1
        pos += step;
    }
    return CoreNotes { ok: true, rc: 0, note_count: notes, prstatus_count: prst };
}
