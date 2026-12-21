namespace error_warning;
import std;
import .internal.error_warning_core;

struct WarningSink {
    deny_level:      i64 = 2,
    max_warnings:    i64 = 16,
    emitted:         i64 = 0,
    escalated_count: i64 = 0,
}

inline fn warning_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid warning level or config"; }
    if rc == 2 { return "warning escalated to error"; }
    return "warning budget exceeded";
}

inline fn emit_warning(sink: WarningSink&, code: i64, level: i64, escalated: bool&) -> i64 {
    escalated = false;
    if code <= 0 || !error_warning_core::valid_level(level) || sink.max_warnings < 1 {
        return 1;
    }
    if level >= sink.deny_level {
        sink.escalated_count += 1;
        escalated = true;
        return 2;
    }
    if sink.emitted >= sink.max_warnings {
        sink.escalated_count += 1;
        escalated = true;
        return 3;
    }
    sink.emitted += 1;
    return 0;
}
