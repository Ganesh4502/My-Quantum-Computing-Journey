OPENQASM 3.0;
include "stdgates.inc";
qubit[3] q;
bit[3] c;

x q[0];
swap q[0], q[2];

c = measure q;