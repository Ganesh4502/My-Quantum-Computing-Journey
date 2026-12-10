OPENQASM 3.0;
include "stdgates.inc";
qubit[3] q;
bit[3] c;

h q[0];
h q[1];
cz q[0], q[1];

c = measure q;