namespace num_base_core;
import std;

inline fn _k_idx(i: i64, n: i64) -> i64 {
    return if i < 0 { 0 } else if i >= n { n - 1 } else { i };
}
inline fn digit_val(b: u8) -> i64 {
    if b >= 48 && b <= 57 { return (b - 48) as i64; }
    if b >= 65 && b <= 90 { return (b - 55) as i64; }
    if b >= 97 && b <= 122 { return (b - 87) as i64; }
    return -1;
}

inline fn val_digit(v: i64) -> u8 {
    if v < 10 { return (48 + v) as u8; }
    return (55 + v) as u8;
}

inline fn format_radix(val: i64, base: i64, out: u8[>..]&) {
    if val == 0 { out.push(48); return; }
    var neg = false;
    var v = val;
    if v < 0 { neg = true; v = -v; }
    var tmp: u8[72] = [0; 72];
    var n:   i64    = 0;
    while v > 0 {
        tmp[_k_idx(n, 72)] = val_digit(v % base);
        v /= base;
        n += 1;
    }
    if neg { out.push(45); }
    for i in n { out.push(tmp[_k_idx(n - 1 - i, 72)]); }
}
