---- MODULE Contract ----
\* sync: 931e9383e83ea8b0ea39601db6c5689133ef6348
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@931e938
\* anchor accepted: verification/model.k:5@931e938
\* anchor post: verification/model.k:5@931e938
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,3,5}
Observed == {1,3,5}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@931e938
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
