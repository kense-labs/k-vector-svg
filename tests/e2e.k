import std;
import vector_svg from "..";

fn main() {
    let r = vector_svg::parse_svg("<svg><path d=\"M0 0 L10 10 Z\"/></svg>", 100, 100);
    assert(r.ok && r.rc == 0 && r.view_w == 100 && r.cmd_count == 3);

    let e = vector_svg::parse_svg("<svg></svg>", 0, 100);
    assert(!e.ok && e.rc == 2);
    assert(vector_svg::svg_diagnostic(e.rc) == "invalid_viewbox");

    let e2 = vector_svg::parse_svg("<svg>", 10, 10);
    assert(!e2.ok && e2.rc == 1);
    assert(vector_svg::svg_diagnostic(0) == "ok");
    assert(vector_svg::svg_diagnostic(1) == "malformed_svg_envelope");
    assert(vector_svg::svg_diagnostic(2) == "invalid_viewbox");
    assert(vector_svg::svg_diagnostic(99) == "unknown_error");
    let cov_nf = vector_svg::parse_svg("<svg>no_closing_tag_here", 10, 10);
    assert(!cov_nf.ok && cov_nf.rc == 1);
    print("E2E OK");
}
