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

inline fn convert_base(src: const u8[:], from_base: i64, to_base: i64, out: u8[>..]&) -> i64 {
    if from_base < 2 || from_base > 36 || to_base < 2 || to_base > 36 {
        return 1;
    }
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
        if d < 0 || d >= from_base { return 2; }
        if acc > (lim - d) / from_base { return 2; }
        acc = acc * from_base + d;
        i += 1;
    }
    if neg { acc = -acc; }
    num_base_core::format_radix(acc, to_base, out);
    return 0;
}
