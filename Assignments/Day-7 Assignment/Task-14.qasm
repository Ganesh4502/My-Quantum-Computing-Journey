OPENQASM 3.0;
include "stdgates.inc";
qubit[3] q;
bit[3] c;

h q[0];
h q[1];
x q[2];

ccx q[0], q[1], q[2];

c = measure q;