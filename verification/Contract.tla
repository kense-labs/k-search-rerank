---- MODULE Contract ----
\* sync: 8eccbeaac3d9fcdab0b93df555ab5698a68edc68
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@8eccbea
\* anchor accepted: verification/model.k:5@8eccbea
\* anchor post: verification/model.k:5@8eccbea
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,5,6,8,9}
Observed == {2,3,5,6,8,9}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@8eccbea
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
