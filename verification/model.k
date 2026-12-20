import std;
import language_normalize from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mxs = [0, 1, 5, 16];
    for mi in 0..4 {
        let mx = mxs[mi];
        for lw in 0..2 {
            let txt = " A ";
            let res = language_normalize::normalize_text(txt, lw == 1, mx);
            let expected = mx >= 1;
            let post = if expected {
                res.rc == 0 && res.out_len == 1 && res.collapsed_ws == 2 && res.lowercased == lw
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
