import std;
import search_rerank from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let rel: i64[2] = [10, 4];
    let fre: i64[2] = [2, 10];
    let pop: i64[2] = [5, 5];
    let wrs: i64[4] = [80, 50, 20, 40];
    let wfs: i64[4] = [10, 40, 70, 20];
    let wps: i64[4] = [10, 10, 10, 10];
    var idx: i64 = 0;
    for wi in 0..4 {
        let wr = wrs[wi]; let wf = wfs[wi]; let wp = wps[wi];
        for n in 0..3 {
            let exp = n > 0 && (wr + wf + wp) == 100;
            var bi: i64 = -1;
            var bs: i64 = 0;
            if exp {
                let s0 = 10 * wr + 2 * wf + 5 * wp;
                let s1 = 4 * wr + 10 * wf + 5 * wp;
                bi = 0; bs = s0;
                if n == 2 && s1 > s0 { bi = 1; bs = s1; }
            }
            let r = search_rerank::rerank(rel[..], fre[..], pop[..], n, wr, wf, wp);
            let post = if exp { r.rc == 0 && r.winner_idx == bi && r.winner_score == bs } else { r.rc > 0 && r.winner_idx == -1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
