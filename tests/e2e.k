import std;
import text_slug from "..";

fn main() {
    var out: u8[>..] = [];
    // 01: mixed case, punctuation collapse, trimming
    assert(text_slug::make_slug("  Hello, Kense v0.8!!  ", 45, 32, out) == 0);
    assert(out[..] == "hello-kense-v0-8" && text_slug::is_clean_slug(out[..], 45));

    // 02: invalid separator and max_len=0 diagnostics
    var bad: u8[>..] = [];
    let rc_sep = text_slug::make_slug("abc", 32, 16, bad);
    assert(rc_sep == 1 && text_slug::slug_diagnostic(rc_sep) == "invalid separator");
    let rc_len = text_slug::make_slug("abc", 45, 0, bad);
    assert(rc_len == 2 && text_slug::slug_diagnostic(rc_len) == "max_len out of range 1..128");

    // 03: truncation never leaves trailing separator
    var trunc: u8[>..] = [];
    assert(text_slug::make_slug("foo bar", 95, 4, trunc) == 0 && trunc[..] == "foo");
    print("E2E OK");
}
