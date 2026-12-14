----------------------------- MODULE Workflow -----------------------------
EXTENDS Naturals
CONSTANT Limit
VARIABLES phase, issued, pending, staleAccepted
vars == <<phase, issued, pending, staleAccepted>>

Init == /\ phase = "idle"
        /\ issued = 0
        /\ pending = {}
        /\ staleAccepted = FALSE

Review == /\ phase = "idle"
          /\ phase' = "reviewing"
          /\ UNCHANGED <<issued, pending, staleAccepted>>

Submit == /\ phase \in {"reviewing", "failed"}
          /\ issued < Limit
          /\ issued' = issued + 1
          /\ pending' = pending \cup {issued + 1}
          /\ phase' = "saving"
          /\ UNCHANGED staleAccepted

Cancel == /\ phase = "saving"
          /\ phase' = "reviewing"
          /\ UNCHANGED <<issued, pending, staleAccepted>>

Complete(id, result) ==
    /\ pending' = pending \ {id}
    /\ UNCHANGED issued
    /\ IF phase = "saving" /\ id = issued
          THEN /\ phase' = result
               /\ staleAccepted' = (id # issued)
          ELSE UNCHANGED <<phase, staleAccepted>>

Step == Review \/ Submit \/ Cancel
        \/ (\E id \in pending, result \in {"idle", "failed"} : Complete(id, result))

BoundReached == /\ issued = Limit /\ pending = {} /\ phase \in {"reviewing", "failed"}
                /\ UNCHANGED vars
Next == Step \/ BoundReached

TypeOK == /\ phase \in {"idle", "reviewing", "saving", "failed"}
          /\ issued \in 0..Limit
          /\ pending \subseteq 1..issued
          /\ staleAccepted \in BOOLEAN
ActivePending == phase = "saving" => issued \in pending
NoStaleAcceptance == ~staleAccepted
=============================================================================
