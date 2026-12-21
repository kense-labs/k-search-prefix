namespace search_prefix_core;

import std;

inline fn has_prefix(word: const u8[:], pfx: const u8[:]) -> bool {
    if pfx.len > word.len { return false; }
    for i in 0..pfx.len {
        if word[i] != pfx[i] { return false; }
    }
    return true;
}
