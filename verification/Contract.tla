---- MODULE Contract ----
\* sync: 09dba682c5000d47833e2c9909831db0d5b296a5
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@09dba68
\* anchor accepted: verification/model.k:5@09dba68
\* anchor post: verification/model.k:5@09dba68
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,3,5}
Observed == {1,3,5}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@09dba68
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
