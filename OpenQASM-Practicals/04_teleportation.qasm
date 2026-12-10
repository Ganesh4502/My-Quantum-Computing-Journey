OPENQASM 3.0;
include "stdgates.inc";
qubit[3] q;
bit bob;

ry(1.0) q[0];           // Prepare the input state.
h q[1];
cx q[1], q[2];          // Share a Bell pair.
cx q[0], q[1];
h q[0];                 // Change to the Bell measurement basis.
cx q[1], q[2];
cz q[0], q[2];          // Coherent corrections before measurement.
ry(-1.0) q[2];          // Undo the input preparation on Bob's qubit.
bob = measure q[2];     // This single recorded bit should always be 0.
