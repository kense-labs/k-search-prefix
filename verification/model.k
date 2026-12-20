import std;
import search_prefix from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let lex = "app|apple|apt|bat";
    var idx: i64 = 0;
    for pi in 0..5 {
        for lim in 0..4 {
            let pfx = if pi == 0 { "" } else if pi == 1 { "ap" } else if pi == 2 { "app" } else if pi == 3 { "ba" } else { "zz" };
            let exp = pi > 0 && lim > 0;
            var total_m: i64 = 0;
            var wlen:    i64 = 0;
            if pi == 1 { total_m = 3; wlen = 3; }
            else if pi == 2 { total_m = 2; wlen = 3; }
            else if pi == 3 { total_m = 1; wlen = 3; }
            let wm = if total_m < lim { total_m } else { lim };
            let r = search_prefix::suggest_prefix(lex, pfx, lim);
            let post = if exp {
                r.rc == 0 && r.matched == wm && r.shortest_len == (if wm > 0 { wlen } else { 0 })
            } else {
                r.rc > 0 && r.matched == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
