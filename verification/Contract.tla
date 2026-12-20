---- MODULE Contract ----
\* sync: fcc17e71a3a83dfe181265962eb14446d3f813f9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@fcc17e7
\* anchor accepted: verification/model.k:5@fcc17e7
\* anchor post: verification/model.k:5@fcc17e7
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,5,6,8,9}
Observed == {4,5,6,8,9}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@fcc17e7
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
