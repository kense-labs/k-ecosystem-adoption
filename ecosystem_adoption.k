namespace ecosystem_adoption;

import std;
import .internal.ecosystem_adoption_core;

struct AdoptionStats {
    ok:               bool = false,
    rc:               i64  = 0,
    unique_consumers: i64  = 0,
}

inline fn adoption_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid_target_package_or_edges";
}

inline fn count_consumers(consumers: const i64[:], pkgs: const i64[:], n: i64, target_pkg: i64) -> AdoptionStats {
    if target_pkg <= 0 || n < 0 || n > 16 || n > consumers.len || n > pkgs.len {
        return AdoptionStats { ok: false, rc: 1, .. };
    }
    var uniq: i64[16] = [0; 16];
    var ucnt: i64     = 0;
    for i in 0..n {
        if consumers[i] <= 0 || pkgs[i] <= 0 {
            return AdoptionStats { ok: false, rc: 1, .. };
        }
        if pkgs[i] == target_pkg && consumers[i] != target_pkg && !ecosystem_adoption_core::seen_c(uniq[..], ucnt, consumers[i]) {
            uniq[ucnt] = consumers[i];
            ucnt += 1;
        }
    }
    return AdoptionStats { ok: true, rc: 0, unique_consumers: ucnt };
}
