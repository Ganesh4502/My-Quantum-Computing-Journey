/*
This program creates two qubits.
The qubits store quantum information.
One classical bit is created to store
a measurement result.
*/

OPENQASM 3.0;

// Import standard quantum gates
include "stdgates.inc";

// Create two qubits
qubit[2] q;

// Create one classical bit
bit[1] c;
