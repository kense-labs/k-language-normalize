namespace language_normalize_core;

import std;

inline fn is_ws(b: u8) -> bool {
    return b == 32 || b == 9 || b == 10 || b == 13;
}

inline fn to_lower_ascii(b: u8) -> u8 {
    if b >= 65 && b <= 90 { return b + 32; }
    return b;
}
