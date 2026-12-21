import std;
import error_warning from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for deny in 1..4 {
        for pre in 0..3 {
            for lv in -1..4 {
                var sink = error_warning::WarningSink { deny_level: deny, max_warnings: 2, emitted: pre, escalated_count: 0 };
                let valid = lv >= 0 && lv <= 2;
                let want = valid && lv < deny && pre < 2;
                var esc = false;
                let rc = error_warning::emit_warning(sink, 1, lv, esc);
                var ok = true;
                if want {
                    if rc != 0 || esc || sink.emitted != pre + 1 { ok = false; }
                } else if !valid {
                    if rc != 1 || esc || sink.emitted != pre { ok = false; }
                } else {
                    if rc == 0 || !esc || sink.escalated_count != 1 { ok = false; }
                }
                law(k, want, rc == 0, ok);
                k += 1;
            }
        }
    }
    var s = error_warning::WarningSink { deny_level: 2, max_warnings: 2, emitted: 1, escalated_count: 0 };
    let rem1 = error_warning::remaining_budget(s);
    error_warning::set_werror(s, true);
    var esc = false;
    let rc_w = error_warning::emit_warning(s, 5, 1, esc);
    let esc_ok = error_warning::has_escalated(s) && error_warning::level_name(1) == "warn";
    error_warning::reset_sink(s);
    law(k, true, rc_w == 2, rem1 == 1 && esc && esc_ok && !error_warning::has_escalated(s) && error_warning::remaining_budget(s) == 2);
}
