OPENQASM 3.0;

include "stdgates.inc";

// Create one qubit
qubit[1] q;

// Create one classical bit
bit[1] c;

// Measure the qubit
c[0] = measure q[0];
