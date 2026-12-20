namespace language_normalize;

import std;
import .internal.language_normalize_core;

struct NormResult {
    ok:           bool = false,
    rc:           i64  = 0,
    out_len:      i64  = 0,
    collapsed_ws: i64  = 0,
    lowercased:   i64  = 0,
}

fn normalize_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid max_out or input exceeds 256 bytes"; }
    return "normalized output exceeds max_out";
}

fn normalize_text(text: const u8[:], lower: bool, max_out: i64) -> NormResult {
    if max_out < 1 || text.len > 256 {
        return NormResult { ok: false, rc: 1, .. };
    }
    var out_len:   i64 = 0;
    var collapsed: i64 = 0;
    var lowered:   i64 = 0;
    var pending_space = false;
    var seen_any = false;
    for i in 0..text.len {
        let b = text[i];
        if language_normalize_core::is_ws(b) {
            if seen_any { pending_space = true; }
            collapsed += 1;
        } else {
            if pending_space {
                out_len += 1;
                collapsed -= 1;
                pending_space = false;
            }
            if lower && b >= 65 && b <= 90 {
                let _ = language_normalize_core::to_lower_ascii(b);
                lowered += 1;
            }
            out_len += 1;
            seen_any = true;
        }
    }
    if out_len > max_out {
        return NormResult { ok: false, rc: 2, out_len: out_len, .. };
    }
    return NormResult { ok: true, rc: 0, out_len: out_len, collapsed_ws: collapsed, lowercased: lowered };
}
