import std;
import editor_diff from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for l_i in 0..4 {
        for r_i in 0..4 {
            for c_i in 0..3 {
                let ll = l_i - 1;
                let rl = r_i - 1;
                let cl = c_i;
                let exp = ll >= 0 && rl >= 0 && cl >= 0;
                let res = editor_diff::align_lines(ll, rl, cl);
                let mx = if ll > rl { ll } else { rl };
                let post = if exp {
                    res.rc == 0 && res.visual_rows == mx + cl && (ll + res.left_fillers) == (rl + res.right_fillers) && res.left_fillers >= 0 && res.right_fillers >= 0
                } else {
                    res.rc == 1 && res.visual_rows == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
