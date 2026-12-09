OPENQASM 3.0;

//Entanglement for multiple  gates

include "stdgates.inc";
qubit[3] q;
bit[3] c;

x q[0];
cx q[0],q[1];
cx q[1], q[2];
h q[2];

c = measure q;