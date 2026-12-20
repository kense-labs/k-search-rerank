import std;
import search_rerank from "..";

fn main() {
    let rel: i64[2] = [80, 60];
    let fre: i64[2] = [10, 90];
    let pop: i64[2] = [50, 50];
    let r = search_rerank::rerank(rel[..], fre[..], pop[..], 2, 40, 50, 10);
    assert(r.ok && r.winner_idx == 1 && r.winner_score == 7400);

    let bad = search_rerank::rerank(rel[..], fre[..], pop[..], 2, 50, 20, 10);
    assert(!bad.ok && bad.rc == 1);
    assert(search_rerank::rerank_diagnostic(bad.rc) == "signal weights must be non-negative and sum to 100");
    // edge coverage
    let inv = search_rerank::rerank(rel[..], fre[..], pop[..], 0, 40, 50, 10);
    assert(!inv.ok && inv.rc == 1);
    print("E2E OK");
}
