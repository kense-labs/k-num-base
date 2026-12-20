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
}
