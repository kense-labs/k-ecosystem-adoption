namespace ecosystem_adoption_core;

import std;

inline fn seen_c(arr: const i64[:], n: i64, c: i64) -> bool {
    let lim = if n < arr.len { n } else { arr.len };
    for i in 0..lim {
        if arr[i] == c { return true; }
    }
    return false;
}
