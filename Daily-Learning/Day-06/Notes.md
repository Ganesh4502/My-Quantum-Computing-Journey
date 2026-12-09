# Day 06 – IBM Quantum Composer & OpenQASM Practicals

**Date:** 09 December 2026  
**Module:** IBM Quantum Composer and OpenQASM 3.0

---

# 1. Introduction to IBM Quantum Composer

IBM Quantum Composer is a visual quantum circuit development environment that allows users to construct, execute, and analyze quantum circuits.

It provides a graphical interface where quantum gates can be placed on qubit wires, allowing us to understand how quantum operations transform quantum states.

### Important features

1. **Circuit Composer:** Used to create quantum circuits by placing gates on qubit wires.
2. **OpenQASM Editor:** Displays and allows editing of quantum circuit instructions.
3. **Measurement Probabilities:** Displays the probability of obtaining different measurement outcomes.
4. **State Vector:** Displays the mathematical representation of the quantum state.
5. **Q-Sphere:** Provides a visual representation of quantum states and their relative phases.

### OpenQASM 3.0 basic structure

```qasm
OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;

h q[0];

c[0] = measure q[0];
```

Explanation:

- `OPENQASM 3.0;` specifies the OpenQASM version.
- `include "stdgates.inc";` imports standard quantum gates.
- `qubit[1] q;` declares one quantum bit.
- `bit[1] c;` declares one classical bit.
- `h q[0];` applies a Hadamard gate.
- `c[0] = measure q[0];` measures the qubit and stores the result in a classical bit.

---

# 2. Fundamental Concepts

Before exploring the practical experiments, it is important to understand some fundamental quantum computing concepts.

## 2.1 Qubit

A qubit is the fundamental unit of quantum information.

Unlike a classical bit, which can be either 0 or 1, a qubit can exist in a superposition of both computational basis states.

The general representation of a single qubit is:

\[
|\psi\rangle = \alpha|0\rangle+\beta|1\rangle
\]

Where:

- \(\alpha\) represents the probability amplitude of state |0⟩.
- \(\beta\) represents the probability amplitude of state |1⟩.

The normalization condition is:

\[
|\alpha|^2+|\beta|^2=1
\]

The measurement probabilities are:

\[
P(0)=|\alpha|^2
\]

\[
P(1)=|\beta|^2
\]

## 2.2 Quantum Superposition

Superposition allows a qubit to exist in a combination of multiple basis states.

For example:

\[
|+\rangle=\frac{|0\rangle+|1\rangle}{\sqrt{2}}
\]

This state gives equal probabilities of measuring 0 or 1.

\[
P(0)=50\%, \quad P(1)=50\%
\]

## 2.3 Quantum Phase

Quantum phase describes the relative phase between the probability amplitudes of a quantum state.

For example:

\[
|+\rangle=\frac{|0\rangle+|1\rangle}{\sqrt{2}}
\]

\[
|-\rangle=\frac{|0\rangle-|1\rangle}{\sqrt{2}}
\]

Both states have identical measurement probabilities in the computational basis, but their relative phases are different.

This difference becomes important when additional quantum gates are applied.

## 2.4 Quantum Measurement

Measurement converts quantum information into a classical result.

When a qubit is measured in the computational basis, it produces either:

- 0 with probability \(|\alpha|^2\).
- 1 with probability \(|\beta|^2\).

For an ideal measurement, the qubit collapses to the corresponding measured basis state.

---

# 3. Practical Experiments

## Practical 01 – Create a Single Qubit and Apply a Quantum Gate

**Objective:** Create a single qubit, apply a quantum gate, and predict the measurement result.

A single qubit is initialized in the default state:

\[
|\psi\rangle=|0\rangle
\]

A quantum gate is applied to transform the initial state.

The resulting state depends on the selected gate.

For example, applying X produces:

\[
X|0\rangle=|1\rangle
\]

Applying H produces:

\[
H|0\rangle=\frac{|0\rangle+|1\rangle}{\sqrt{2}}
\]

**Observation:** Different quantum gates produce different state transformations and measurement probabilities.

## Practical 02 – Convert a Qubit from |0⟩ to |1⟩ Using X Gate

**Objective:** Change the initial state of a qubit from 0 to 1.

The Pauli-X gate is also known as the quantum NOT gate.

Its matrix representation is:

\[
X=\begin{bmatrix}0&1\\1&0\end{bmatrix}
\]

Applying X to |0⟩:

\[
X|0\rangle=|1\rangle
\]

OpenQASM:

```qasm
OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;

x q[0];

c[0] = measure q[0];
```

**Expected results:**

- Initial state: |0⟩
- Final state: |1⟩
- Probability of 0: 0%
- Probability of 1: 100%

**Observation:** The X gate flips the qubit from 0 to 1.

## Practical 03 – Apply Z Gate to |0⟩

**Objective:** Understand the effect of the Pauli-Z gate on the |0⟩ state.

The Pauli-Z gate is represented as:

\[
Z=\begin{bmatrix}1&0\\0&-1\end{bmatrix}
\]

Applying Z to |0⟩:

\[
Z|0\rangle=|0\rangle
\]

**Expected results:**

- Initial state: |0⟩
- Final state: |0⟩
- Probability of 0: 100%
- Probability of 1: 0%

**Observation:** Applying Z to |0⟩ does not change the quantum state.

## Practical 04 – Prepare |1⟩ and Apply Z Gate

**Objective:** Understand how the Z gate affects the |1⟩ state.

First, prepare the qubit using X:

\[
X|0\rangle=|1\rangle
\]

Then apply Z:

\[
Z|1\rangle=-|1\rangle
\]

The resulting state contains a negative phase.

**Expected results:**

- Initial state: |0⟩
- After X: |1⟩
- After Z: -|1⟩
- Probability of 0: 0%
- Probability of 1: 100%

**Observation:** The Z gate changes the phase of |1⟩ but does not change its measurement probability.

## Practical 05 – Create a Fair Quantum Coin

**Objective:** Create a qubit that produces 0 and 1 with equal probability.

The Hadamard gate creates an equal superposition when applied to |0⟩.

Its matrix representation is:

\[
H=\frac{1}{\sqrt{2}}
\begin{bmatrix}
1&1\\
1&-1
\end{bmatrix}
\]

Applying H:

\[
H|0\rangle=\frac{|0\rangle+|1\rangle}{\sqrt{2}}
\]

**Expected results:**

- Probability of 0: 50%
- Probability of 1: 50%

**Observation:** The Hadamard gate acts as a quantum fair coin generator.

## Practical 06 – Apply Y Gate to |0⟩

**Objective:** Understand how the Pauli-Y gate differs from the Pauli-X gate.

The Pauli-Y gate is represented as:

\[
Y=\begin{bmatrix}
0&-i\\
i&0
\end{bmatrix}
\]

Applying Y:

\[
Y|0\rangle=i|1\rangle
\]

Comparison:

| Gate | Transformation of |0⟩ |
|---|---|
| X | |1⟩ |
| Y | i|1⟩ |

**Expected results:**

- X produces |1⟩.
- Y produces i|1⟩.
- Both give 100% probability of measuring 1.

**Observation:** Both gates flip the computational basis state, but they produce different quantum phases.

## Practical 07 – Apply Hadamard Gate Twice

**Objective:** Understand the effect of applying two consecutive Hadamard gates.

First application:

\[
H|0\rangle=\frac{|0\rangle+|1\rangle}{\sqrt{2}}
\]

Second application:

\[
H\left(\frac{|0\rangle+|1\rangle}{\sqrt{2}}\right)=|0\rangle
\]

Mathematically:

\[
H^2=I
\]

Where I is the identity matrix.

**Expected results:**

- Final state: |0⟩
- Probability of 0: 100%
- Probability of 1: 0%

**Observation:** Applying H twice returns the qubit to its original state.

## Practical 08 – Apply Z Between Two Hadamard Gates

**Objective:** Demonstrate how phase changes influence the final measurement outcome.

The circuit sequence is:

\[
H \rightarrow Z \rightarrow H
\]

Starting with |0⟩:

\[
|0\rangle\xrightarrow{H}|+\rangle
\]

The Z gate transforms:

\[
Z|+\rangle=|-\rangle
\]

The final Hadamard operation produces:

\[
H|-\rangle=|1\rangle
\]

Mathematically:

\[
HZH=X
\]

**Expected results:**

- Final state: |1⟩
- Probability of 0: 0%
- Probability of 1: 100%

**Observation:** A phase operation that does not change immediate measurement probabilities can change the final result when combined with other gates.

## Practical 09 – Place S Gate Between Two Hadamard Gates

**Objective:** Understand the effect of the S phase gate between two Hadamard gates.

The S gate is represented as:

\[
S=\begin{bmatrix}1&0\\0&i\end{bmatrix}
\]

Circuit sequence:

\[
H \rightarrow S \rightarrow H
\]

Starting with |0⟩:

\[
H|0\rangle=\frac{|0\rangle+|1\rangle}{\sqrt{2}}
\]

After S:

\[
\frac{|0\rangle+i|1\rangle}{\sqrt{2}}
\]

After the second H:

\[
|\psi\rangle=
\frac{(1+i)|0\rangle+(1-i)|1\rangle}{2}
\]

**Expected results:**

- Probability of 0: 50%
- Probability of 1: 50%

**Observation:** The S gate introduces a relative phase of 90 degrees. The final state has equal measurement probabilities but is different from the ordinary |+⟩ state.

## Practical 10 – Place T Gate Between Two Hadamard Gates

**Objective:** Understand the effect of the T gate on quantum measurement probabilities.

The T gate is represented as:

\[
T=\begin{bmatrix}
1&0\\
0&e^{i\pi/4}
\end{bmatrix}
\]

Circuit sequence:

\[
H \rightarrow T \rightarrow H
\]

The T gate introduces a relative phase of 45 degrees.

The final measurement probabilities are:

\[
P(0)=\cos^2\left(\frac{\pi}{8}\right)
\]

\[
P(1)=\sin^2\left(\frac{\pi}{8}\right)
\]

**Expected results:**

- Probability of 0: Approximately 85.36%.
- Probability of 1: Approximately 14.64%.

**Observation:** The T gate introduces a phase difference that changes the interference produced by the final Hadamard gate. Therefore, the probabilities are not 50/50.

## Practical 11 – Create a Qubit with 75% Probability of 0 and 25% Probability of 1

**Objective:** Prepare a qubit with unequal measurement probabilities.

A quantum state with the required probabilities is:

\[
|\psi\rangle=
\frac{\sqrt{3}}{2}|0\rangle+
\frac{1}{2}|1\rangle
\]

The corresponding probabilities are:

\[
P(0)=\left|\frac{\sqrt{3}}{2}\right|^2
=\frac{3}{4}=75\%
\]

\[
P(1)=\left|\frac{1}{2}\right|^2
=\frac{1}{4}=25\%
\]

This state can be created using an RY rotation of:

\[
\theta=\frac{\pi}{3}
\]

**Observation:** Quantum superposition does not always need to produce equal probabilities. The amplitudes can be adjusted to create biased measurement outcomes.

## Practical 12 – Create an Equal Superposition Using a Rotation Gate

**Objective:** Create a 50/50 superposition using a rotation gate instead of a Hadamard gate.

The RY gate rotates a qubit around the Y-axis of the Bloch sphere.

Its matrix is:

\[
R_Y(\theta)=
\begin{bmatrix}
\cos(\theta/2)&-\sin(\theta/2)\\
\sin(\theta/2)&\cos(\theta/2)
\end{bmatrix}
\]

For:

\[
\theta=\frac{\pi}{2}
\]

We obtain:

\[
R_Y\left(\frac{\pi}{2}\right)|0\rangle
=
\frac{|0\rangle+|1\rangle}{\sqrt{2}}
\]

**Expected results:**

- Probability of 0: 50%
- Probability of 1: 50%

**Observation:** An RY rotation of π/2 creates the same quantum state as applying H to |0⟩.

## Practical 13 – Flip a Qubit Using a Rotation Gate

**Objective:** Flip the initial state |0⟩ using a rotation operation.

The RX gate rotates the qubit around the X-axis.

Its matrix is:

\[
R_X(\theta)=
\begin{bmatrix}
\cos(\theta/2)&-i\sin(\theta/2)\\
-i\sin(\theta/2)&\cos(\theta/2)
\end{bmatrix}
\]

For a rotation of π:

\[
R_X(\pi)|0\rangle=-i|1\rangle
\]

**Expected results:**

- Final state: -i|1⟩
- Probability of 0: 0%
- Probability of 1: 100%

**Observation:** A rotation of π around the X-axis flips the computational basis state, with an additional phase factor.

## Practical 14 – Apply RX(π/2) to |0⟩

**Objective:** Understand the effect of a 90-degree X-axis rotation.

The RX gate is applied with:

\[
\theta=\frac{\pi}{2}
\]

The resulting state is:

\[
R_X\left(\frac{\pi}{2}\right)|0\rangle
=
\frac{|0\rangle-i|1\rangle}{\sqrt{2}}
\]

**Expected results:**

- Probability of 0: 50%
- Probability of 1: 50%

**Observation:** The RX rotation creates an equal superposition with a relative phase of -90 degrees.

Unlike the ordinary Hadamard state, this state contains an imaginary amplitude.

## Practical 15 – Apply RZ Gate to |0⟩

**Objective:** Demonstrate that a Z-axis rotation can change phase without changing measurement probabilities.

The RZ gate is represented as:

\[
R_Z(\theta)=
\begin{bmatrix}
e^{-i\theta/2}&0\\
0&e^{i\theta/2}
\end{bmatrix}
\]

Applying it to |0⟩:

\[
R_Z(\theta)|0\rangle=
e^{-i\theta/2}|0\rangle
\]

This is only a global phase change.

**Expected results:**

- Probability of 0: 100%
- Probability of 1: 0%

**Observation:** A global phase cannot be detected through measurement. However, relative phase changes between components of a superposition can affect later operations.

## Practical 16 – Create Two Independent Fair Quantum Coins

**Objective:** Create two independent qubits, each having 50% probability of measuring 0 or 1.

Start with:

\[
|\psi\rangle=|00\rangle
\]

Apply H to both qubits:

\[
|\psi\rangle=|+\rangle\otimes|+\rangle
\]

Expanding:

\[
|\psi\rangle=
\frac{|00\rangle+|01\rangle+|10\rangle+|11\rangle}{2}
\]

**Expected results:**

| Measurement | Probability |
|---|---:|
| 00 | 25% |
| 01 | 25% |
| 10 | 25% |
| 11 | 25% |

**Observation:** Both qubits are independently prepared in superposition. The four possible outcomes have equal probabilities.

## Practical 17 – Apply CNOT with Control Qubit Set to 1

**Objective:** Understand the controlled-NOT gate when the control qubit is 1.

The CNOT gate contains two qubits:

- Control qubit: Determines whether the operation is performed.
- Target qubit: The qubit that may be flipped.

The target is flipped only when the control qubit is 1.

Starting state:

\[
|10\rangle
\]

Applying CNOT:

\[
CNOT|10\rangle=|11\rangle
\]

Here, the first position represents the control and the second represents the target.

**Expected result:** The target qubit changes from 0 to 1.

**Observation:** When the control qubit is 1, CNOT flips the target qubit.

## Practical 18 – Apply CNOT with Control Qubit Set to 0

**Objective:** Understand the behavior of CNOT when the control qubit is 0.

Starting state:

\[
|00\rangle
\]

Applying CNOT:

\[
CNOT|00\rangle=|00\rangle
\]

**Expected result:**

- Control qubit remains 0.
- Target qubit remains unchanged at 0.

**Observation:** CNOT does not perform any operation on the target when the control qubit is 0.

## Practical 19 – Move the 1 from Qubit 0 to Qubit 1

**Objective:** Transfer the computational basis value 1 from one qubit to another.

Start with two qubits:

\[
|00\rangle
\]

Apply X to the first qubit:

\[
|00\rangle\xrightarrow{X(q_0)}|10\rangle
\]

Apply CNOT with q0 as control and q1 as target:

\[
|10\rangle\xrightarrow{CNOT}|11\rangle
\]

This example actually flips the target while keeping the control at 1.

To transfer the 1 and leave the original qubit at 0, apply X to q0 once more:

\[
|11\rangle\xrightarrow{X(q_0)}|01\rangle
\]

Thus:

- q0 = 0
- q1 = 1

**Observation:** A sequence of X and CNOT operations can move a computational basis value between qubits.

## Practical 20 – Apply CZ Gate to |11⟩

**Objective:** Understand the controlled-Z gate and its effect on phase.

The CZ gate applies a Z operation to the target qubit only when the control qubit is 1.

Its matrix representation is:

\[
CZ=
\begin{bmatrix}
1&0&0&0\\
0&1&0&0\\
0&0&1&0\\
0&0&0&-1
\end{bmatrix}
\]

Applying CZ to |11⟩:

\[
CZ|11\rangle=-|11\rangle
\]

**Expected results:**

- Final state: -|11⟩
- Probability of 11: 100%

**Observation:** CZ changes the phase of |11⟩ without changing the measurement probability. The phase can become observable through interference with other states.

## Practical 21 – Create the Positive Bell State

**Objective:** Create an entangled two-qubit Bell state.

The required Bell state is:

\[
|\Phi^+\rangle=
\frac{|00\rangle+|11\rangle}{\sqrt{2}}
\]

Steps:

1. Initialize two qubits in |00⟩.
2. Apply H to q0.
3. Apply CNOT with q0 as control and q1 as target.

Mathematical representation:

\[
|00\rangle
\xrightarrow{H(q_0)}
\frac{|00\rangle+|10\rangle}{\sqrt{2}}
\]

Then:

\[
\xrightarrow{CNOT}
\frac{|00\rangle+|11\rangle}{\sqrt{2}}
\]

**Expected results:**

- Probability of 00: 50%
- Probability of 11: 50%
- Probability of 01: 0%
- Probability of 10: 0%

**Observation:** The two qubits become entangled. Measuring one qubit determines the corresponding value of the other in this basis.

## Practical 22 – Create the Negative Bell State

**Objective:** Create the Bell state with a negative relative phase.

The required state is:

\[
|\Phi^-\rangle=
\frac{|00\rangle-|11\rangle}{\sqrt{2}}
\]

First, create the positive Bell state:

\[
\frac{|00\rangle+|11\rangle}{\sqrt{2}}
\]

Apply Z to q0:

\[
Z(q_0)|\Phi^+\rangle
=
\frac{|00\rangle-|11\rangle}{\sqrt{2}}
\]

**Expected results:**

- Probability of 00: 50%
- Probability of 11: 50%

**Observation:** The measurement probabilities remain unchanged, but the relative phase between the two components becomes negative.

## Practical 23 – Create a Bell Pair and Un-entangle It

**Objective:** Reverse the operations used to create a Bell state and return the qubits to |00⟩.

Bell state preparation:

\[
|00\rangle
\xrightarrow{H(q_0)}
\frac{|00\rangle+|10\rangle}{\sqrt{2}}
\]

Apply CNOT:

\[
\frac{|00\rangle+|11\rangle}{\sqrt{2}}
\]

To reverse the process:

1. Apply CNOT again.
2. Apply H to q0.

Mathematically:

\[
\frac{|00\rangle+|11\rangle}{\sqrt{2}}
\xrightarrow{CNOT}
\frac{|00\rangle+|10\rangle}{\sqrt{2}}
\]

Then:

\[
\xrightarrow{H(q_0)}|00\rangle
\]

**Expected results:**

- Final state: |00⟩
- Probability of 00: 100%

**Observation:** Quantum circuits can be reversed by applying the inverse operations in reverse order.

## Practical 24 – Entangle Three Qubits into a GHZ State

**Objective:** Create a three-qubit entangled state where all qubits are either 0 or 1.

This state is known as the GHZ state (Greenberger–Horne–Zeilinger state).

The required state is:

\[
|GHZ\rangle=
\frac{|000\rangle+|111\rangle}{\sqrt{2}}
\]

Steps:

1. Initialize three qubits in |000⟩.
2. Apply H to q0.
3. Apply CNOT from q0 to q1.
4. Apply CNOT from q0 to q2.

Mathematically:

\[
|000\rangle
\xrightarrow{H(q_0)}
\frac{|000\rangle+|100\rangle}{\sqrt{2}}
\]

After the first CNOT:

\[
\frac{|000\rangle+|110\rangle}{\sqrt{2}}
\]

After the second CNOT:

\[
\frac{|000\rangle+|111\rangle}{\sqrt{2}}
\]

**Expected results:**

- Probability of 000: 50%
- Probability of 111: 50%
- Other outcomes: 0%

**Observation:** All three qubits become entangled, producing correlated measurement outcomes.

## Practical 25 – Create a Uniform Superposition of Three Qubits

**Objective:** Create an equal superposition of all possible computational basis states of three qubits.

Start with:

\[
|\psi\rangle=|000\rangle
\]

Apply H to all three qubits:

\[
H(q_0), H(q_1), H(q_2)
\]

The resulting state is:

\[
|\psi\rangle=
\frac{1}{\sqrt{8}}(
|000\rangle+|001\rangle+|010\rangle+|011\rangle+
|100\rangle+|101\rangle+|110\rangle+|111\rangle)
\]

There are:

\[
2^3=8
\]

possible computational basis states.

Each state has an equal measurement probability:

\[
P=\frac{1}{8}=12.5\%
\]

**Expected results:**

All eight outcomes have a probability of 12.5%.

**Observation:** Applying Hadamard gates to three independent qubits creates a uniform superposition of eight basis states. This state is not entangled; it is a product of three individual superposition states.

---

# 4. Important Quantum Gates – Quick Reference

| Gate | Operation | Main Purpose |
|---|---|---|
| X | Bit flip | Changes 0 to 1 and 1 to 0 |
| Y | Bit and phase transformation | Flips basis states with phase |
| Z | Phase flip | Changes the phase of |1⟩ |
| H | Hadamard | Creates or reverses superposition |
| S | Phase gate | Introduces a 90° phase |
| T | T gate | Introduces a 45° phase |
| RX | X-axis rotation | Rotates around X-axis |
| RY | Y-axis rotation | Rotates around Y-axis |
| RZ | Z-axis rotation | Rotates around Z-axis |
| CNOT | Controlled-X | Flips target if control is 1 |
| CZ | Controlled-Z | Adds a negative phase to |11⟩ |

# 5. Important Mathematical Formulas

### Probability normalization

\[
|\alpha|^2+|\beta|^2=1
\]

### Hadamard transformation

\[
H|0\rangle=\frac{|0\rangle+|1\rangle}{\sqrt{2}}
\]

### Hadamard applied twice

\[
H^2=I
\]

### Rotation around X-axis

\[
R_X(\theta)=
\begin{bmatrix}
\cos(\theta/2)&-i\sin(\theta/2)\\
-i\sin(\theta/2)&\cos(\theta/2)
\end{bmatrix}
\]

### Rotation around Y-axis

\[
R_Y(\theta)=
\begin{bmatrix}
\cos(\theta/2)&-\sin(\theta/2)\\
\sin(\theta/2)&\cos(\theta/2)
\end{bmatrix}
\]

### Rotation around Z-axis

\[
R_Z(\theta)=
\begin{bmatrix}
e^{-i\theta/2}&0\\
0&e^{i\theta/2}
\end{bmatrix}
\]

### Bell state

\[
|\Phi^+\rangle=
\frac{|00\rangle+|11\rangle}{\sqrt{2}}
\]

### GHZ state

\[
|GHZ\rangle=
\frac{|000\rangle+|111\rangle}{\sqrt{2}}
\]

---

# 6. Important Observations and Learnings

1. Quantum gates transform the amplitudes and phases of quantum states.
2. X, Y, and Z gates have different mathematical effects.
3. The Hadamard gate creates equal superposition from |0⟩.
4. Applying H twice returns a qubit to its initial state.
5. Phase changes are not always visible through direct measurement.
6. Relative phase can affect the result of subsequent quantum operations.
7. Rotation gates provide flexible control over quantum states.
8. CNOT and CZ are important controlled multi-qubit gates.
9. Bell states demonstrate two-qubit entanglement.
10. GHZ states demonstrate entanglement involving three or more qubits.
11. Quantum circuits can be reversed using inverse operations in reverse order.
12. A uniform superposition is not necessarily an entangled state.

---

# 7. Understanding IBM Quantum Visualizations

## 7.1 Measurement Probabilities

Measurement probabilities represent the likelihood of obtaining each computational basis state.

For example, a fair quantum coin produces:

- 0: 50%
- 1: 50%

The probability values are calculated from the squared magnitudes of the probability amplitudes.

## 7.2 State Vector

The state vector provides the mathematical representation of a quantum state.

For a single qubit:

\[
|\psi\rangle=
\begin{bmatrix}
\alpha\\
\beta
\end{bmatrix}
\]

For a two-qubit system:

\[
|\psi\rangle=
\begin{bmatrix}
\alpha_{00}\\
\alpha_{01}\\
\alpha_{10}\\
\alpha_{11}
\end{bmatrix}
\]

It helps identify the amplitudes and phases of different quantum states.

## 7.3 Q-Sphere

The Q-Sphere is a visualization tool for understanding multi-qubit quantum states.

Important observations:

- Each point represents a computational basis state.
- The size of a point represents the magnitude of its probability amplitude.
- The color represents its phase.
- States with zero amplitude are not represented as active points.

The Q-Sphere is particularly useful for visualizing superposition, relative phase, and entanglement.

---

# 8. Key Differences to Remember

| Concept | Explanation |
|---|---|
| Superposition | A quantum state containing multiple basis-state components |
| Entanglement | A quantum state that cannot be expressed as a product of individual qubit states |
| Global phase | A common phase factor that does not affect measurement statistics |
| Relative phase | A phase difference between state components that can affect interference |
| Measurement | Converts a quantum state into a classical outcome |
| Quantum rotation | Changes a qubit state by rotating it around a Bloch sphere axis |
| Interference | Probability amplitudes combine constructively or destructively |

---

# 9. Conclusion

Day 06 provided practical experience with IBM Quantum Composer and OpenQASM 3.0 through 25 quantum circuit experiments.

The experiments covered single-qubit gates, superposition, quantum phase, rotation gates, controlled operations, Bell states, and GHZ entanglement.

The most important takeaway was understanding that quantum computation is not only about changing 0s and 1s. It also involves manipulating probability amplitudes, relative phases, and correlations between qubits.

These concepts form the foundation for understanding advanced quantum algorithms and quantum information processing.

**End of Day 06 Notes.**