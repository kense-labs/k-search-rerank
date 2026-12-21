namespace search_rerank_core;

import std;

inline fn blend(rel: i64, fresh: i64, pop: i64, wr: i64, wf: i64, wp: i64) -> i64 {
    return rel * wr + fresh * wf + pop * wp;
}
