namespace text_slug_core;
import std;

inline fn is_allowed_sep(sep: u8) -> bool {
    return sep == 45 || sep == 95;
}

inline fn norm_alnum(b: u8) -> u8 {
    if b >= 65 && b <= 90 { return (b + 32) as u8; }
    if (b >= 97 && b <= 122) || (b >= 48 && b <= 57) { return b; }
    return 0;
}

inline fn valid_slug_bytes(s: const u8[:], sep: u8) -> bool {
    if s.len == 0 { return true; }
    if s[0] == sep || s[s.len - 1] == sep { return false; }
    var prev_sep = false;
    for i in s.len {
        let b = s[i];
        if b == sep {
            if prev_sep { return false; }
            prev_sep = true;
        } else {
            if norm_alnum(b) != b { return false; }
            prev_sep = false;
        }
    }
    return true;
}
