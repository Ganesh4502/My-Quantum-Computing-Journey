OPENQASM 3.0;
include "stdgates.inc";
qubit q;
bit c;

// Inspect the state before measurement. Try removing rz to compare phases.
ry(pi/3) q;
rz(pi/2) q;
c = measure q;
