namespace editor_diff;

import std;
import .internal.editor_diff_core;

struct AlignResult {
    ok:            bool = false,
    rc:            i64  = 0,
    visual_rows:   i64  = 0,
    left_fillers:  i64  = 0,
    right_fillers: i64  = 0,
}

inline fn diff_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative_hunk_lines"; }
    return "unknown_error";
}

inline fn align_lines(left_lines: i64, right_lines: i64, ctx_lines: i64) -> AlignResult {
    if left_lines < 0 || right_lines < 0 || ctx_lines < 0 {
        return AlignResult { ok: false, rc: 1, .. };
    }
    let aligned = if left_lines > right_lines { left_lines } else { right_lines };
    return AlignResult {
        ok:            true,
        rc:            0,
        visual_rows:   aligned + ctx_lines,
        left_fillers:  aligned - left_lines,
        right_fillers: aligned - right_lines,
    };
}
