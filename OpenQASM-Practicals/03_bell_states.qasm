OPENQASM 3.0;
include "stdgates.inc";
qubit[2] q;
bit[2] c;

// Start with both x gates for Psi minus. Keep only the first for Phi
// minus, only the second for Psi plus, or neither for Phi plus.
x q[0];
x q[1];
h q[0];
cx q[0], q[1];
c = measure q;
