import std;
import ecosystem_adoption from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let tgts: const i64[2] = [0, 10];
    let c0s:  const i64[4] = [0, 10, 20, 30];
    let c1s:  const i64[2] = [20, 40];
    for ti in 0..2 {
        for a in 0..4 {
            for b in 0..2 {
                let cs: const i64[2] = [c0s[a], c1s[b]];
                let ps: const i64[2] = [10, 10];
                let exp = tgts[ti] > 0 && c0s[a] > 0;
                let r = ecosystem_adoption::count_consumers(cs[..], ps[..], 2, tgts[ti]);
                var wu: i64 = 0;
                if exp {
                    let ok0 = c0s[a] != 10;
                    let ok1 = c1s[b] != 10 && c1s[b] != c0s[a];
                    wu = (if ok0 { 1 } else { 0 }) + (if ok1 { 1 } else { 0 });
                }
                let post = if exp { r.rc == 0 && r.unique_consumers == wu } else { r.rc == 1 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
