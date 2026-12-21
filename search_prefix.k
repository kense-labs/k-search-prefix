namespace search_prefix;

import std;
import .internal.search_prefix_core;

struct PrefixReply {
    ok:           bool = false,
    rc:           i64  = 0,
    matched:      i64  = 0,
    shortest_len: i64  = 0,
}

inline fn prefix_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty prefix or non-positive limit";
}

inline fn suggest_prefix(lexicon: const u8[:], prefix: const u8[:], limit: i64) -> PrefixReply {
    if prefix.len == 0 || limit <= 0 {
        return PrefixReply { ok: false, rc: 1, matched: 0, shortest_len: 0 };
    }
    var m:        i64 = 0;
    var best_len: i64 = 999999;
    var start:    i64 = 0;
    for i in 0..(lexicon.len + 1) {
        if i == lexicon.len || lexicon[i] == 124 {
            if i > start && m < limit {
                let word = lexicon[start..i];
                if search_prefix_core::has_prefix(word, prefix) {
                    m += 1;
                    if word.len < best_len { best_len = word.len; }
                }
            }
            start = i + 1;
        }
    }
    return PrefixReply { ok: true, rc: 0, matched: m, shortest_len: if m > 0 { best_len } else { 0 } };
}
