namespace search_rerank;

import std;
import .internal.search_rerank_core;

struct RerankResult {
    ok:           bool = false,
    rc:           i64  = 0,
    winner_idx:   i64  = -1,
    winner_score: i64  = 0,
}

inline fn rerank_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "signal weights must be non-negative and sum to 100";
}

inline fn rerank(rel: const i64[:], fresh: const i64[:], pop: const i64[:], n: i64, w_rel: i64, w_fresh: i64, w_pop: i64) -> RerankResult {
    if n <= 0 || n > rel.len || n > fresh.len || n > pop.len {
        return RerankResult { ok: false, rc: 1, winner_idx: -1, winner_score: 0 };
    }
    if w_rel < 0 || w_fresh < 0 || w_pop < 0 || (w_rel + w_fresh + w_pop) != 100 {
        return RerankResult { ok: false, rc: 1, winner_idx: -1, winner_score: 0 };
    }
    var best_i: i64 = 0;
    var best_s = search_rerank_core::blend(rel[0], fresh[0], pop[0], w_rel, w_fresh, w_pop);
    for i in 1..n {
        let sc = search_rerank_core::blend(rel[i], fresh[i], pop[i], w_rel, w_fresh, w_pop);
        if sc > best_s {
            best_s = sc;
            best_i = i;
        }
    }
    return RerankResult { ok: true, rc: 0, winner_idx: best_i, winner_score: best_s };
}
