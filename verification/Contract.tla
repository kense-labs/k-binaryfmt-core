---- MODULE Contract ----
\* sync: 81c8bdb0883c21f1ad912d98b2a3bd5e827fcc25
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@81c8bdb
\* anchor accepted: verification/model.k:5@81c8bdb
\* anchor post: verification/model.k:5@81c8bdb
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,7,8,9,10}
Observed == {1,2,3,4,7,8,9,10}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@81c8bdb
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
