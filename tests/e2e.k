import std;
import num_base from "..";

fn main() {
    var out: u8[>..] = [];
    // 01: base 10 -> 16 -> 36 -> 2 roundtrip
    assert(num_base::convert_base("255", 10, 16, out) == 0 && out[..] == "FF");
    var b36: u8[>..] = [];
    assert(num_base::convert_base("z", 36, 10, b36) == 0 && b36[..] == "35");
    var neg_bin: u8[>..] = [];
    assert(num_base::convert_base("-10", 10, 2, neg_bin) == 0 && neg_bin[..] == "-1010");

    // 02: out of range radix & illegal digit diagnostics
    var bad: u8[>..] = [];
    let rc_r = num_base::convert_base("10", 37, 10, bad);
    assert(rc_r == 1 && num_base::base_diagnostic(rc_r) == "radix must be in 2..36");
    let rc_d = num_base::convert_base("102", 2, 10, bad);
    assert(rc_d == 2 && num_base::base_diagnostic(rc_d) == "invalid digit or overflow for source radix");

    // 03: zero preserves "0"
    var z: u8[>..] = [];
    assert(num_base::convert_base("-0", 10, 16, z) == 0 && z[..] == "0");

    // 04: non-alphanumeric symbol rejected & ok diagnostic
    assert(num_base::convert_base("1!", 10, 16, bad) == 2);
    assert(num_base::base_diagnostic(0) == "ok");

    // 05: parse_base, format_base, format_base_lower, is_valid_in_base, digit_count
    var v: i64 = 0;
    assert(num_base::parse_base("FF", 16, v) == 0 && v == 255);
    assert(num_base::parse_base("-1010", 2, v) == 0 && v == -10);
    var fl: u8[>..] = [];
    assert(num_base::format_base_lower(255, 16, fl) == 0 && fl[..] == "ff");
    var fu: u8[>..] = [];
    assert(num_base::format_base(255, 16, fu) == 0 && fu[..] == "FF");
    assert(num_base::is_valid_in_base("1A", 16) && !num_base::is_valid_in_base("1G", 16));
    assert(num_base::digit_count(0, 10) == 1 && num_base::digit_count(255, 16) == 2 && num_base::digit_count(-8, 2) == 4);
    print("E2E OK");
}
