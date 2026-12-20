namespace ecosystem_adoption_core;

import std;

fn seen_c(arr: const i64[:], n: i64, c: i64) -> bool {
    for i in 0..n {
        if arr[i] == c { return true; }
    }
    return false;
}
