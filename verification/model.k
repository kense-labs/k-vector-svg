import std;
import vector_svg from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ws: i64[3] = [-10, 0, 64];
    for doc_ok in 0..2 {
        for wi in 0..3 {
            for h_ok in 0..2 {
                let doc = if doc_ok == 1 { "<svg>M L Z</svg>" } else { "<svg>M L" };
                let vw = ws[wi];
                let vh: i64 = if h_ok == 1 { 64 } else { 0 };
                let res = vector_svg::parse_svg(doc, vw, vh);
                let exp = (doc_ok == 1) && (vw > 0) && (vh > 0);
                let post = if exp {
                    res.rc == 0 && res.cmd_count == 3 && res.view_w == vw
                } else {
                    res.rc > 0 && res.cmd_count == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
