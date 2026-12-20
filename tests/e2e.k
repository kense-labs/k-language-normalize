import std;
import language_normalize from "..";

fn main() {
    let r = language_normalize::normalize_text("  Hi   World	!  ", true, 32);
    // "hi world !" -> len 10, lowered 2, collapsed 6
    assert(r.ok && r.out_len == 10 && r.lowercased == 2 && r.collapsed_ws == 6);

    let bad = language_normalize::normalize_text("Hello", true, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(language_normalize::normalize_diagnostic(bad.rc) == "invalid max_out or input exceeds 256 bytes");
    print("E2E OK");
}
