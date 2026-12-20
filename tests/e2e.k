import std;
import ecosystem_adoption from "..";

fn main() {
    // pkg 10 referenced by 10 (self ignored), 20 (twice -> once), 30 -> 2 unique consumers
    let cs: const i64[4] = [10, 20, 20, 30];
    let ps: const i64[4] = [10, 10, 10, 10];
    let r = ecosystem_adoption::count_consumers(cs[..], ps[..], 4, 10);
    assert(r.ok && r.unique_consumers == 2);

    let bad = ecosystem_adoption::count_consumers(cs[..], ps[..], 4, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(ecosystem_adoption::adoption_diagnostic(bad.rc) == "invalid_target_package_or_edges");

    let bad_cs: const i64[4] = [0, 20, 20, 30];
    let e1 = ecosystem_adoption::count_consumers(bad_cs[..], ps[..], 4, 10);
    assert(!e1.ok && e1.rc == 1);
    assert(ecosystem_adoption::adoption_diagnostic(0) == "ok");
    print("E2E OK");
}
