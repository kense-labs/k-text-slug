namespace text_slug;
import std;
import .internal.text_slug_core;

struct SlugOptions {
    sep:     u8  = 45,
    max_len: i64 = 64,
}

inline fn slug_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid separator"; }
    return "max_len out of range 1..128";
}

inline fn make_slug(input: const u8[:], sep: u8, max_len: i64, out: u8[>..]&) -> i64 {
    if !text_slug_core::is_allowed_sep(sep) {
        return 1;
    }
    if max_len < 1 || max_len > 128 {
        return 2;
    }
    var pending_sep = false;
    for i in input.len {
        let c = text_slug_core::norm_alnum(input[i]);
        if c != 0 {
            if pending_sep && out.len > 0 {
                if out.len + 2 > max_len { break; }
                out.push(sep);
            }
            if out.len >= max_len { break; }
            out.push(c);
            pending_sep = false;
        } else if out.len > 0 {
            pending_sep = true;
        }
    }
    return 0;
}

inline fn is_clean_slug(s: const u8[:], sep: u8) -> bool {
    return text_slug_core::is_allowed_sep(sep) && text_slug_core::valid_slug_bytes(s, sep);
}
