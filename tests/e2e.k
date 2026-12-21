import std;
import error_warning from "..";

fn main() {
    var sink = error_warning::WarningSink { deny_level: 2, max_warnings: 2, .. };
    var esc = false;
    // 01: info and warn within budget accepted
    assert(error_warning::emit_warning(sink, 10, 0, esc) == 0 && !esc);
    assert(error_warning::emit_warning(sink, 11, 1, esc) == 0 && !esc && sink.emitted == 2);

    // 02: level == deny_level escalates; budget exceeded escalates
    let rc_esc = error_warning::emit_warning(sink, 12, 2, esc);
    assert(rc_esc == 2 && esc && error_warning::warning_diagnostic(rc_esc) == "warning escalated to error");
    let rc_bud = error_warning::emit_warning(sink, 13, 1, esc);
    assert(rc_bud == 3 && esc && error_warning::warning_diagnostic(rc_bud) == "warning budget exceeded");

    // 03: -Werror (deny_level=1) escalates warn immediately
    var strict = error_warning::WarningSink { deny_level: 1, max_warnings: 10, .. };
    assert(error_warning::emit_warning(strict, 20, 1, esc) == 2 && esc);

    // 04: invalid warning code/level diagnostic
    let rc_inv = error_warning::emit_warning(strict, 0, 0, esc);
    assert(rc_inv == 1 && !esc && error_warning::warning_diagnostic(rc_inv) == "invalid warning level or config");
    assert(error_warning::warning_diagnostic(0) == "ok");
    // 05: remaining_budget, has_escalated, level_name, set_werror, reset_sink
    assert(error_warning::remaining_budget(sink) == 0 && error_warning::has_escalated(sink));
    assert(error_warning::level_name(0) == "info" && error_warning::level_name(1) == "warn" && error_warning::level_name(2) == "error" && error_warning::level_name(9) == "unknown");
    error_warning::reset_sink(sink);
    assert(error_warning::remaining_budget(sink) == 2 && !error_warning::has_escalated(sink));
    error_warning::set_werror(sink, true);
    assert(error_warning::emit_warning(sink, 30, 1, esc) == 2 && esc);
    error_warning::set_werror(sink, false);
    assert(error_warning::emit_warning(sink, 31, 1, esc) == 0 && !esc);
    print("E2E OK");
}
