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

inline fn reset_sink(sink: WarningSink&) {
    sink.emitted = 0;
    sink.escalated_count = 0;
}

inline fn remaining_budget(sink: const WarningSink&) -> i64 {
    let rem = sink.max_warnings - sink.emitted;
    return if rem > 0 { rem } else { 0 };
}

inline fn has_escalated(sink: const WarningSink&) -> bool {
    return sink.escalated_count > 0;
}

inline fn level_name(level: i64) -> const u8[:] {
    if level == 0 { return "info"; }
    if level == 1 { return "warn"; }
    if level == 2 { return "error"; }
    return "unknown";
}

inline fn set_werror(sink: WarningSink&, enabled: bool) {
    sink.deny_level = if enabled { 1 } else { 2 };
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
