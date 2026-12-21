namespace vector_svg;

import std;
import .internal.vector_svg_core;

struct SvgSummary {
    ok:        bool = false,
    rc:        i64  = 0,
    view_w:    i64  = 0,
    view_h:    i64  = 0,
    cmd_count: i64  = 0,
}

inline fn svg_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "malformed_svg_envelope"; }
    if rc == 2 { return "invalid_viewbox"; }
    return "unknown_error";
}

inline fn parse_svg(doc: const u8[:], vw: i64, vh: i64) -> SvgSummary {
    let s1 = vector_svg_core::find_sub(doc, "<svg");
    let s2 = vector_svg_core::find_sub(doc, "</svg>");
    if s1 < 0 || s2 <= s1 {
        return SvgSummary { ok: false, rc: 1, .. };
    }
    if vw <= 0 || vh <= 0 {
        return SvgSummary { ok: false, rc: 2, .. };
    }
    let cmds = vector_svg_core::count_path_cmds(doc);
    return SvgSummary { ok: true, rc: 0, view_w: vw, view_h: vh, cmd_count: cmds };
}
