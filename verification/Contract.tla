---- MODULE Contract ----
\* sync: edbc13245fef369a757ccda33b9a26cbe0033bd4
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@edbc132
\* anchor accepted: verification/model.k:5@edbc132
\* anchor post: verification/model.k:5@edbc132
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7,8,10,11,12,14,15,16,18,19,20}
Observed == {6,7,8,10,11,12,14,15,16,18,19,20}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@edbc132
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
