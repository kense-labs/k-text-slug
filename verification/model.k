import std;
import text_slug from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let seps: u8[4]  = [45, 95, 32, 47];
    let lens: i64[6] = [-1, 0, 1, 4, 8, 129];
    for si in 4 {
        for li in 6 {
            let sep = seps[si];
            let lim = lens[li];
            let want = (sep == 45 || sep == 95) && lim >= 1 && lim <= 128;
            var out: u8[>..] = [];
            let rc = text_slug::make_slug("  Foo--Bar 123! ", sep, lim, out);
            var ok = true;
            if want {
                if rc != 0 || out.len > lim || !text_slug::is_clean_slug(out[..], sep) { ok = false; }
            } else {
                if rc == 0 || out.len != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
}
