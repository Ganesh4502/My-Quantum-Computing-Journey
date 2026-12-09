OPENQASM 3.0;
include "stdgates.inc";
qubit q;
bit c;

// Active preparation: |+i>. Replace the preparation lines to explore
// |0> (no gates), |1> (x), |+> (h), or |-> (x followed by h).
h q;
s q;
c = measure q;
