import std;
import search_prefix from "..";

fn main() {
    let lex = "search|server|set|sort|cache";
    let r = search_prefix::suggest_prefix(lex, "se", 5);
    assert(r.ok && r.matched == 3 && r.shortest_len == 3);
    let none = search_prefix::suggest_prefix(lex, "zz", 5);
    assert(none.ok && none.matched == 0 && none.shortest_len == 0);

    let bad = search_prefix::suggest_prefix(lex, "", 5);
    assert(!bad.ok && bad.rc == 1);
    assert(search_prefix::prefix_diagnostic(bad.rc) == "empty prefix or non-positive limit");
    print("E2E OK");
}
