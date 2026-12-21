namespace num_base;
import std;
import .internal.num_base_core;

struct BaseSpec {
    from_base: i64 = 10,
    to_base:   i64 = 16,
}

inline fn base_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "radix must be in 2..36"; }
    return "invalid digit or overflow for source radix";
}

inline fn parse_base(src: const u8[:], radix: i64, out: i64&) -> i64 {
    out = 0;
    if radix < 2 || radix > 36 { return 1; }
    if src.len == 0 { return 2; }
    var i: i64 = 0;
    var neg = false;
    if src[0] == 45 {
        neg = true;
        i = 1;
    }
    if i >= src.len { return 2; }
    var acc: i64 = 0;
    let lim: i64 = 1000000000000000;
    while i < src.len {
        let d = num_base_core::digit_val(src[i]);
        if d < 0 || d >= radix { return 2; }
        if acc > (lim - d) / radix { return 2; }
        acc = acc * radix + d;
        i += 1;
    }
    if neg { acc = -acc; }
    out = acc;
    return 0;
}

inline fn format_base(val: i64, radix: i64, out: u8[>..]&) -> i64 {
    if radix < 2 || radix > 36 { return 1; }
    num_base_core::format_radix_case(val, radix, false, out);
    return 0;
}

inline fn format_base_lower(val: i64, radix: i64, out: u8[>..]&) -> i64 {
    if radix < 2 || radix > 36 { return 1; }
    num_base_core::format_radix_case(val, radix, true, out);
    return 0;
}

inline fn is_valid_in_base(src: const u8[:], radix: i64) -> bool {
    var tmp: i64 = 0;
    return parse_base(src, radix, tmp) == 0;
}

inline fn digit_count(val: i64, radix: i64) -> i64 {
    if radix < 2 || radix > 36 { return 0; }
    var v = if val < 0 { -val } else { val };
    if v == 0 { return 1; }
    var cnt: i64 = 0;
    while v > 0 {
        v /= radix;
        cnt += 1;
    }
    return cnt;
}

inline fn convert_base(src: const u8[:], from_base: i64, to_base: i64, out: u8[>..]&) -> i64 {
    if from_base < 2 || from_base > 36 || to_base < 2 || to_base > 36 {
        return 1;
    }
    var acc: i64 = 0;
    let rc = parse_base(src, from_base, acc);
    if rc != 0 { return rc; }
    num_base_core::format_radix_case(acc, to_base, false, out);
    return 0;
}
