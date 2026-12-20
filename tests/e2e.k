import std;
import language_normalize from "..";

fn main() {
    let r = language_normalize::normalize_text("  Hi   World	!  ", true, 32);
    // "hi world !" -> len 10, lowered 2, collapsed 6
    assert(r.ok && r.out_len == 10 && r.lowercased == 2 && r.collapsed_ws == 6);

    let bad = language_normalize::normalize_text("Hello", true, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(language_normalize::normalize_diagnostic(bad.rc) == "invalid max_out or input exceeds 256 bytes");

    let b2 = language_normalize::normalize_text("HelloWorld", true, 5);
    assert(!b2.ok && b2.rc == 2 && b2.out_len == 10);
    assert(language_normalize::normalize_diagnostic(0) == "ok");
    assert(language_normalize::normalize_diagnostic(2) == "normalized output exceeds max_out");
    print("E2E OK");
}
