import std;
import editor_diff from "..";

fn main() {
    let r = editor_diff::align_lines(3, 7, 2);
    assert(r.ok && r.visual_rows == 9 && r.left_fillers == 4 && r.right_fillers == 0);

    let bad = editor_diff::align_lines(-1, 2, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(editor_diff::diff_diagnostic(bad.rc) == "negative_hunk_lines");

    let eq = editor_diff::align_lines(4, 4, 1);
    assert(eq.ok && eq.visual_rows == 5 && eq.left_fillers == 0 && eq.right_fillers == 0);
    assert(editor_diff::diff_diagnostic(0) == "ok");
    assert(editor_diff::diff_diagnostic(1) == "negative_hunk_lines");
    assert(editor_diff::diff_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
