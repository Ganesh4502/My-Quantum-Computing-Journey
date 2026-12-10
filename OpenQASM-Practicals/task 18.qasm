OPENQASM 3.0;
include "stdgates.inc";

qubit[2] q;
bit[2] c;
cx q[0], q[1];
x q[0];
// cnot flips the target when the control is 1 

c = measure q;

