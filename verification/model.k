import std;
import num_base from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let bases: i64[5] = [1, 2, 10, 36, 37];
    for fi in 5 {
        for ti in 5 {
            let fb = bases[fi];
            let tb = bases[ti];
            let sample: const u8[:] = if fb == 2 { "101" } else { if fb == 36 { "Z" } else { "10" } };
            let want = fb >= 2 && fb <= 36 && tb >= 2 && tb <= 36;
            var out: u8[>..] = [];
            let rc = num_base::convert_base(sample, fb, tb, out);
            var ok = true;
            if want {
                var back: u8[>..] = [];
                if rc != 0 || out.len == 0 || num_base::convert_base(out[..], tb, fb, back) != 0 || back[..] != sample { ok = false; }
            } else {
                if rc == 0 || out.len != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
    // Exercise parse_base, format_base, format_base_lower, is_valid_in_base, digit_count
    let nums: i64[5] = [-255, -1, 0, 10, 255];
    let rads: i64[3] = [2, 16, 36];
    for ni in 5 {
        for ri in 3 {
            let v = nums[ni];
            let r = rads[ri];
            var buf: u8[>..] = [];
            let rc1 = num_base::format_base(v, r, buf);
            var parsed: i64 = 0;
            let rc2 = num_base::parse_base(buf[..], r, parsed);
            var bufl: u8[>..] = [];
            let rc3 = num_base::format_base_lower(v, r, bufl);
            let valid = num_base::is_valid_in_base(bufl[..], r);
            let dc = num_base::digit_count(v, r);
            let expected_len = if v < 0 { dc + 1 } else { dc };
            let ok = rc1 == 0 && rc2 == 0 && rc3 == 0 && parsed == v && valid && buf.len == expected_len;
            law(k, true, ok, ok);
            k += 1;
        }
    }
}
