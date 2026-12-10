# Day 07 – Quantum Algorithms: Detailed Notes

**Date:** 10 December 2026  
**Module:** Quantum Algorithms

# 1. Introduction to Quantum Algorithms

Quantum algorithms are computational procedures designed to run on quantum computers. They use principles of quantum mechanics, such as:

- **Superposition:** A qubit can exist in a combination of basis states.
- **Entanglement:** Quantum states can exhibit correlations that cannot be explained classically.
- **Interference:** Quantum amplitudes can combine constructively or destructively.
- **Quantum Measurement:** Extracts classical information from a quantum state.

Unlike classical algorithms, which operate on bits (0 and 1), quantum algorithms manipulate quantum states using quantum gates and circuits.

# 2. Classification of Quantum Algorithms

## 2.1 Query-Model Algorithms

These algorithms solve problems by querying a function through a quantum oracle.

A quantum oracle is a quantum operation that provides information about a function without necessarily revealing its complete implementation.

Algorithms covered:

1. **Deutsch's Algorithm:** Determines whether a one-bit Boolean function is constant or balanced.
2. **Deutsch–Jozsa Algorithm:** Determines whether a function is constant or balanced with a single oracle query under its promise.
3. **Bernstein–Vazirani Algorithm:** Identifies a hidden bit string using quantum oracle queries.
4. **Simon's Algorithm:** Recovers a hidden XOR mask in a two-to-one function.

## 2.2 Quantum Search and Amplitude Amplification

### Grover's Search Algorithm

Grover's Algorithm searches an unsorted database of N elements.

- Classical unstructured search requires O(N) queries in the worst case.
- Grover's Algorithm requires approximately O(√N) oracle queries.

It uses amplitude amplification to increase the probability of measuring the correct answer.

### Amplitude Amplification

Amplitude amplification is a technique that increases the probability of measuring desired quantum states by repeatedly applying suitable quantum operations.

It is the general principle behind Grover's search.

## 2.3 Number-Theoretic Algorithms and Quantum Transforms

### Shor's Algorithm

Shor's Algorithm is a quantum algorithm for integer factorization.

It uses quantum period-finding techniques to factor large composite integers efficiently compared with known classical factoring algorithms.

### Quantum Fourier Transform (QFT)

The Quantum Fourier Transform is the quantum equivalent of the discrete Fourier transform.

It transforms quantum amplitudes and helps extract periodicity and phase information.

For n qubits:

\[
QFT|x\rangle =
\frac{1}{\sqrt{2^n}}
\sum_{y=0}^{2^n-1}
e^{2\pi ixy/2^n}|y\rangle
\]

### Quantum Phase Estimation (QPE)

Quantum Phase Estimation estimates the phase associated with an eigenvalue of a unitary operator.

It is an important building block in several quantum algorithms, including order-finding techniques used in Shor's Algorithm.

## 2.4 Hybrid Quantum-Classical Algorithms

These algorithms combine quantum circuits with classical optimization.

### Variational Quantum Eigensolver (VQE)

VQE is used to estimate the ground-state energy of quantum systems.

Working principle:

1. Prepare a parameterized quantum state.
2. Measure the required observables.
3. Calculate the energy using classical computation.
4. Update circuit parameters using a classical optimizer.
5. Repeat until the energy converges.

### Quantum Approximate Optimization Algorithm (QAOA)

QAOA is a hybrid algorithm designed to find approximate solutions to combinatorial optimization problems.

It alternates between problem-dependent and mixing operations while a classical optimizer adjusts the circuit parameters.

# 3. Simon's Algorithm

## 3.1 Introduction

Simon's Algorithm is a quantum algorithm that identifies a hidden binary string, commonly called the **secret string** or **hidden XOR mask**.

It was introduced by Daniel Simon in 1994.

The algorithm demonstrates an exponential separation in oracle-query complexity between its quantum and classical versions under the standard promise.

### Objective

Given a function:

\[
f:\{0,1\}^n\rightarrow\{0,1\}^n
\]

Find a hidden string:

\[
s\in\{0,1\}^n
\]

such that:

\[
f(x)=f(x\oplus s)
\]

for every input x.

Here, \(\oplus\) represents bitwise XOR.

## 3.2 Understanding XOR

XOR (Exclusive OR) is a binary operation that returns:

- 0 when both bits are equal.
- 1 when both bits are different.

| A | B | A XOR B |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 0 |

For example:

\[
101\oplus000=101
\]

\[
001\oplus101=100
\]

XOR identifies the positions where two binary strings differ.

## 3.3 One-to-One and Two-to-One Functions

**One-to-One Function:**

Every input produces a unique output.

Example:

\[
f(00)=00,\quad f(01)=01
\]

\[
f(10)=10,\quad f(11)=11
\]

In the generalized version of Simon's promise, this corresponds to:

\[
s=00
\]

**Two-to-One Function:**

Exactly two distinct inputs produce the same output.

Example:

| Input | Output |
|---|---|
| 00 | A |
| 11 | A |
| 01 | B |
| 10 | B |

The corresponding hidden mask is:

\[
s=11
\]

Because:

\[
00\oplus11=11
\]

\[
01\oplus11=10
\]

The secret string connects every pair of inputs sharing an output.

The standard Simon problem assumes either the one-to-one case or a two-to-one case with a nonzero secret.

# 4. Simon's Algorithm – Three-Bit Example

Consider the hidden secret:

\[
s=101
\]

The function satisfies:

\[
f(x)=f(x\oplus101)
\]

### Input Pairing

| Input | Partner | Shared Output | XOR |
|---|---|---|---|
| 000 | 101 | 000 | 101 |
| 001 | 100 | 100 | 101 |
| 010 | 111 | 010 | 101 |
| 011 | 110 | 110 | 101 |

Each pair produces the same output.

For example:

\[
000\oplus101=101
\]

\[
001\oplus101=100
\]

This demonstrates how the hidden mask determines the input pairing.

# 5. Working Principle of Simon's Algorithm

The algorithm uses two quantum registers:

- Input register: Contains n qubits.
- Output register: Contains n qubits.

Initially, both registers are prepared in the zero state.

## Step 1: Initialization and Superposition

Initial state:

\[
|000\rangle|000\rangle
\]

Apply Hadamard gates to all three input qubits.

The resulting input state is:

\[
\frac{1}{\sqrt{8}}
\sum_{x\in\{0,1\}^3}|x\rangle
\]

All eight possible input states are now in an equal superposition.

Each input has amplitude:

\[
\frac{1}{\sqrt{8}}
\]

## Step 2: Oracle Query

The oracle implements the function:

\[
U_f|x\rangle|y\rangle
=
|x\rangle|y\oplus f(x)\rangle
\]

When the output register starts in zero:

\[
U_f|x\rangle|000\rangle
=
|x\rangle|f(x)\rangle
\]

The oracle evaluates the function coherently for all inputs in superposition.

## Step 3: Output Measurement

Suppose the output measurement gives 000.

From the pairing table, the corresponding inputs are:

\[
000,\quad101
\]

The input register collapses to:

\[
|\psi\rangle=
\frac{|000\rangle+|101\rangle}{\sqrt{2}}
\]

This measurement is optional for understanding the mathematics. Leaving the output register unmeasured produces the same input-register measurement probabilities after the remaining operations.

## Step 4: Apply Hadamard Gates Again

Apply H to each input qubit.

The Hadamard transformation is:

\[
H|0\rangle=
\frac{|0\rangle+|1\rangle}{\sqrt{2}}
\]

\[
H|1\rangle=
\frac{|0\rangle-|1\rangle}{\sqrt{2}}
\]

For three qubits:

\[
H^{\otimes3}|x\rangle
=
\frac{1}{\sqrt{8}}
\sum_y(-1)^{x\cdot y}|y\rangle
\]

The dot product is calculated modulo 2.

Therefore, the transformed pair becomes:

\[
\frac{1}{4}
\sum_y
\left(1+(-1)^{y\cdot101}\right)|y\rangle
\]

When the dot product is odd, the two amplitudes cancel.

When it is even, the amplitudes add.

## Step 5: Measurement

The possible measurement results must satisfy:

\[
y\cdot s=0\pmod2
\]

For:

\[
s=101
\]

The condition becomes:

\[
y_1\oplus y_3=0
\]

Possible measurement results are:

\[
000,\quad010,\quad101,\quad111
\]

Each has a probability of 25%.

| Measurement y | Dot product with 101 | Probability |
|---|---:|---:|
| 000 | 0 | 25% |
| 001 | 1 | 0% |
| 010 | 0 | 25% |
| 011 | 1 | 0% |
| 100 | 1 | 0% |
| 101 | 2 | 25% |
| 110 | 1 | 0% |
| 111 | 2 | 25% |

Each measurement gives one binary equation about the unknown secret.

# 6. Understanding Hadamard Signs

The Hadamard gate creates positive and negative amplitudes.

\[
H|0\rangle=
\frac{|0\rangle+|1\rangle}{\sqrt{2}}
\]

\[
H|1\rangle=
\frac{|0\rangle-|1\rangle}{\sqrt{2}}
\]

For the input:

\[
|101\rangle
\]

Apply:

\[
H|1\rangle\otimes H|0\rangle\otimes H|1\rangle
\]

The negative sign appears whenever an input bit is 1 and the corresponding output bit is also 1.

The resulting sign is:

\[
(-1)^{x\cdot y}
\]

For example:

- Output 100: sign is negative.
- Output 101: sign is positive.
- Output 010: sign is positive.

These signs determine whether amplitudes interfere constructively or destructively.

# 7. Why Does y · s = 0 mod 2?

The dot product is:

\[
y\cdot s=
y_1s_1\oplus y_2s_2\oplus\cdots\oplus y_ns_n
\]

It counts the positions where both strings contain 1, keeping only the parity.

For:

\[
s=101
\]

Consider three possible measurement outcomes.

**Case 1: y = 100**

\[
100\cdot101=1
\]

The parity is odd, so the amplitudes cancel.

**Case 2: y = 101**

\[
101\cdot101=1+0+1=2
\]

Modulo 2:

\[
2\bmod2=0
\]

The amplitudes add.

**Case 3: y = 010**

\[
010\cdot101=0
\]

The amplitudes also add.

Therefore, only measurement strings satisfying the condition are observed.

# 8. Recovering the Hidden Secret

Suppose the unknown secret is:

\[
s=abc
\]

Each measurement provides an equation.

Consider two measurement results:

\[
y_1=010
\]

\[
y_2=101
\]

For the first result:

\[
010\cdot abc=0
\]

Therefore:

\[
b=0
\]

For the second result:

\[
101\cdot abc=0
\]

Therefore:

\[
a+c=0\pmod2
\]

This means:

\[
a=c
\]

Possible solutions are:

\[
000,\quad101
\]

The two-to-one promise excludes the zero secret.

Therefore:

\[
\boxed{s=101}
\]

The hidden secret has been recovered.

# 9. Why Are Multiple Measurements Required?

One measurement does not normally reveal the complete secret.

Each measurement provides a linear equation:

\[
y\cdot s=0\pmod2
\]

For an n-bit nonzero secret, we need n-1 independent equations to determine the secret uniquely under Simon's promise.

Important points:

- Repeating the same measurement does not provide a new independent equation.
- Different measurements may still be linearly dependent.
- More than n-1 circuit runs may be required.
- All equations are solved using binary arithmetic over GF(2).

# 10. Classical vs Quantum Approach

**Classical Approach:**

A classical algorithm queries the function with different inputs and searches for a collision.

When two inputs produce the same output:

\[
f(x)=f(x')
\]

The secret can be calculated as:

\[
s=x\oplus x'
\]

For a constant success probability, the classical randomized query complexity is:

\[
O(2^{n/2})
\]

**Quantum Approach:**

Simon's Algorithm uses superposition, an oracle, Hadamard transformations, and quantum measurements.

It collects independent equations and solves them classically.

Its query complexity is:

\[
O(n)
\]

This demonstrates an exponential separation in oracle-query complexity.

# 11. Applications and Importance of Quantum Algorithms

Quantum algorithms are important because they demonstrate how quantum computers can solve particular computational problems more efficiently than known classical approaches.

Examples:

- **Grover's Algorithm:** Quantum search and amplitude amplification.
- **Shor's Algorithm:** Integer factorization and cryptographic implications.
- **Simon's Algorithm:** Hidden XOR structure and quantum query advantage.
- **QFT:** Quantum periodicity and phase estimation.
- **VQE:** Quantum chemistry and ground-state energy estimation.
- **QAOA:** Combinatorial optimization problems.

# 12. Key Takeaways

1. Quantum algorithms use superposition, interference, and measurement.
2. A quantum oracle evaluates a function coherently.
3. Simon's Algorithm identifies a hidden XOR mask.
4. The secret connects inputs that produce identical outputs.
5. Hadamard gates create interference between quantum amplitudes.
6. Valid measurement outcomes satisfy \(y\cdot s=0\pmod2\).
7. Multiple independent equations are required to recover the secret.
8. Simon's Algorithm demonstrates an exponential advantage in oracle-query complexity over classical randomized approaches.

---

**Conclusion:**

Day 07 provided an introduction to major quantum algorithms, with special emphasis on Simon's Algorithm. The session helped establish how quantum superposition, oracle queries, interference, and binary linear algebra work together to identify hidden information efficiently.