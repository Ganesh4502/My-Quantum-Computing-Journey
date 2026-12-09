# Day 01 – Introduction to Quantum Computing
## Detailed Learning Notes

**Date:** 03 December 2026  
**Module:** Introduction to Quantum Computing

---

# 1. Introduction to Computing Technologies

Computing technology refers to the use of computer systems to process, store, retrieve, and manipulate information.

Over time, computing has evolved from mechanical calculating devices to modern classical computers and emerging quantum computers.

### 1.1 Classical Computing

Classical Computing is the traditional computing model used in laptops, desktops, smartphones, and servers.

It uses binary digits called bits to represent information.

A classical bit can have one of two possible values:

- 0
- 1

Classical computers process information using electronic circuits and logic gates such as AND, OR, NOT, XOR, and NAND.

**Examples:**
- Personal computers
- Smartphones
- Supercomputers
- Cloud servers

### 1.2 Quantum Computing

Quantum Computing is a computational approach that uses principles of Quantum Mechanics to process information.

Instead of classical bits, quantum computers use quantum bits called qubits.

Qubits can be prepared in quantum superposition states and can become entangled with other qubits.

Quantum computers use quantum gates and quantum circuits to manipulate quantum information.

### 1.3 Major Differences

| Classical Computing | Quantum Computing |
|---|---|
| Uses bits | Uses qubits |
| Uses classical logic gates | Uses quantum gates |
| Based on classical physics and electronics | Uses principles of Quantum Mechanics |
| Information is represented by 0 or 1 | Qubits can exist in superposition states |
| Classical computation | Quantum computation |
| Used in general-purpose computing | Useful for certain specialized problems |

**Important:** Quantum Computing is not a replacement for all classical computing. Both technologies are expected to work together.

---

# 2. History and Evolution of Quantum Computing

Quantum Computing developed through the combination of Quantum Physics, Mathematics, Computer Science, and Information Theory.

Understanding its history helps explain how theoretical ideas developed into practical quantum processors.

### 2.1 Early Foundations of Quantum Mechanics

**1900 – Max Planck**

Max Planck introduced the idea that energy is emitted or absorbed in discrete quantities called quanta. This helped establish the foundation of Quantum Theory.

**1905 – Albert Einstein**

Einstein explained the photoelectric effect using the idea of light quanta, later known as photons.

**1920s – Development of Quantum Mechanics**

Scientists such as Niels Bohr, Werner Heisenberg, and Erwin Schrödinger contributed to the mathematical and conceptual foundations of Quantum Mechanics.

### 2.2 Birth of Quantum Computing

**1980s – Early Quantum Computing Concepts**

Researchers including Paul Benioff and Yuri Manin explored the relationship between quantum mechanics and computation.

In 1981, Richard Feynman discussed the difficulty of efficiently simulating quantum systems using classical computers and proposed the potential of quantum computers.

**1985 – David Deutsch**

David Deutsch developed the concept of a universal quantum computer, providing an important theoretical foundation for quantum computation.

### 2.3 Important Quantum Algorithm Developments

**1994 – Shor's Algorithm**

Peter Shor introduced a quantum algorithm for integer factorization that offers a major theoretical speedup over known classical algorithms.

**1996 – Grover's Algorithm**

Lov Grover introduced a quantum search algorithm that can search an unstructured database with a quadratic speedup compared with classical search.

### 2.4 Modern Quantum Computing Era

From the 2000s onward, researchers and technology companies began developing physical quantum processors and experimental quantum computing platforms.

Important developments include:

- Superconducting quantum processors.
- Trapped-ion quantum computers.
- Photonic quantum computing.
- Cloud-based quantum computing platforms.
- Quantum circuit simulators.
- Quantum error correction research.

### 2.5 Evolution Summary

| Period | Development |
|---|---|
| 1900s | Foundations of Quantum Theory |
| 1920s | Mathematical development of Quantum Mechanics |
| 1980s | Theoretical foundations of Quantum Computing |
| 1990s | Development of important quantum algorithms |
| 2000s | Experimental quantum hardware research |
| 2010s | Growth of quantum processors and cloud platforms |
| 2020s | Advances in hardware, error correction, and quantum applications |

---

# 3. Classical Computing vs Quantum Computing

Classical and quantum computers process information using different physical principles.

### 3.1 Classical Computing

Classical computers use binary digits called bits.

A bit can represent either:

- 0 – OFF state
- 1 – ON state

Classical computers perform operations using logic gates and electronic circuits.

For example, a NOT gate reverses the input:

| Input | Output |
|---|---|
| 0 | 1 |
| 1 | 0 |

### 3.2 Quantum Computing

Quantum computers use qubits.

A qubit is a quantum system that can be represented as a linear combination of two computational basis states.

A general single-qubit pure state is:

\[
|\psi\rangle = \alpha|0\rangle+\beta|1\rangle
\]

Where:

- \(|\psi\rangle\) represents the quantum state.
- \(|0\rangle\) represents the first computational basis state.
- \(|1\rangle\) represents the second computational basis state.
- \(\alpha\) and \(\beta\) are complex probability amplitudes.

The amplitudes must satisfy the normalization condition:

\[
|\alpha|^2+|\beta|^2=1
\]

When the qubit is measured in the computational basis:

\[
P(0)=|\alpha|^2
\]

\[
P(1)=|\beta|^2
\]

This means that measurement produces a classical result of either 0 or 1.

### 3.3 Comparison

| Feature | Classical Bit | Qubit |
|---|---|---|
| Basic information unit | Bit | Qubit |
| Basis states | 0 and 1 | \(|0\rangle\) and \(|1\rangle\) |
| State representation | Binary value | Quantum state |
| Superposition | Not a property of a classical bit | Possible |
| Entanglement | Not applicable to ordinary classical bits | Possible between qubits |
| Measurement | Reads its stored value | Produces a probabilistic outcome |

---

# 4. Classical Bits and Quantum Bits (Qubits)

### 4.1 What is a Classical Bit?

A classical bit is the smallest unit of information in classical computing.

It can store only one of two possible values at a time:

\[
Bit \in \{0,1\}
\]

Examples:

- 0 can represent OFF.
- 1 can represent ON.

A combination of bits can represent numbers, text, images, audio, and other information.

### 4.2 What is a Qubit?

A qubit is the fundamental unit of quantum information.

Unlike a classical bit, a qubit can be prepared in a superposition of its computational basis states.

Its general representation is:

\[
|\psi\rangle=\alpha|0\rangle+\beta|1\rangle
\]

A qubit can be physically implemented using different quantum systems, including:

- Superconducting circuits.
- Trapped ions.
- Photons.
- Neutral atoms.
- Semiconductor spin systems.

### 4.3 Computational Basis States

The two standard computational basis states are:

\[
|0\rangle=
\begin{bmatrix}
1\\
0
\end{bmatrix}
\]

\[
|1\rangle=
\begin{bmatrix}
0\\
1
\end{bmatrix}
\]

These are mathematical representations of the two basis states of a qubit.

### 4.4 Important Properties of Qubits

1. Superposition – A qubit can exist in a linear combination of basis states.
2. Entanglement – Multiple qubits can have correlated quantum states that cannot be described independently.
3. Measurement – Measuring a qubit produces a classical outcome according to its quantum state and the measurement basis.

---

# 5. Limitations of Classical Computers

Classical computers are extremely powerful, but some computational problems become difficult as their size and complexity increase.

### 5.1 Computational Complexity

Certain problems require significant computational resources as the input size increases.

For example:

- Large-scale optimization.
- Complex molecular simulations.
- Certain mathematical problems.
- Large combinatorial search spaces.

### 5.2 Simulation of Quantum Systems

Quantum systems can have complex states that are difficult to simulate efficiently using classical computers.

For a general pure state of \(n\) qubits, the statevector contains:

\[
2^n
\]

complex amplitudes.

As the number of qubits increases, the memory required for a direct statevector representation grows exponentially.

### 5.3 Optimization Problems

Some optimization problems involve a very large number of possible combinations.

Finding good solutions can become computationally expensive as the problem grows.

Quantum optimization algorithms are being researched for certain classes of these problems.

### 5.4 Important Clarification

Classical computers are not becoming useless. They remain essential for general-purpose computing, data processing, control systems, and many other tasks.

Quantum computers may help with selected problems where quantum algorithms offer a meaningful advantage.

---

# 6. Introduction to Quantum Mechanics

Quantum Mechanics is the branch of physics that studies the behavior of matter and energy at atomic and subatomic scales.

It provides the theoretical foundation for Quantum Computing.

### 6.1 Important Principles

- Quantization – Certain physical quantities can have discrete allowed values.
- Wave-particle duality – Quantum objects can exhibit both wave-like and particle-like behavior.
- Superposition – Quantum states can exist as linear combinations of possible basis states.
- Entanglement – Quantum systems can share correlations that cannot be explained by treating them as independent systems.
- Measurement – Measurement outcomes are probabilistic and depend on the quantum state and measurement basis.

### 6.2 Why is Quantum Mechanics Important?

Quantum computers use quantum states to represent information and quantum operations to process it.

Without understanding the principles of Quantum Mechanics, it is difficult to understand how qubits, quantum gates, and quantum algorithms work.

---

# 7. Superposition, Entanglement and Measurement

These are three fundamental concepts in Quantum Computing.

## 7.1 Superposition

Superposition means that a quantum state can be expressed as a linear combination of multiple basis states.

For a single qubit:

\[
|\psi\rangle=\alpha|0\rangle+\beta|1\rangle
\]

For example, an equal superposition state is:

\[
|+\rangle=\frac{1}{\sqrt{2}}(|0\rangle+|1\rangle)
\]

The measurement probabilities are:

\[
P(0)=\frac{1}{2}
\]

\[
P(1)=\frac{1}{2}
\]

Therefore, when measured in the computational basis, this state has an equal probability of producing 0 or 1.

**Important:** Superposition does not mean that we can directly read both 0 and 1 from a single qubit. Measurement gives one classical outcome.

## 7.2 Entanglement

Entanglement is a quantum phenomenon in which two or more quantum systems share a joint state that cannot be represented as independent states of each system.

An important example is the Bell state:

\[
|\Phi^+\rangle=
\frac{1}{\sqrt{2}}(|00\rangle+|11\rangle)
\]

If both qubits are measured in the computational basis, their results are perfectly correlated:

- If the first qubit is measured as 0, the second is also 0.
- If the first qubit is measured as 1, the second is also 1.

Entanglement plays an important role in:

- Quantum communication.
- Quantum teleportation.
- Quantum cryptography.
- Quantum information processing.

Entanglement does not allow information to be transmitted faster than light.

## 7.3 Quantum Measurement

Quantum measurement is the process of obtaining classical information from a quantum system.

For the state:

\[
|\psi\rangle=\alpha|0\rangle+\beta|1\rangle
\]

A computational-basis measurement gives:

\[
P(0)=|\alpha|^2
\]

\[
P(1)=|\beta|^2
\]

After measurement, the state is projected onto the measured basis state.

For example, measuring the state:

\[
|+\rangle=\frac{1}{\sqrt{2}}(|0\rangle+|1\rangle)
\]

can produce either 0 or 1 with equal probability.

---

# 8. Quantum Advantage and Quantum Supremacy

These terms describe milestones in the development of Quantum Computing.

## 8.1 Quantum Advantage

Quantum Advantage refers to a situation in which a quantum computer performs a computational task better than the best available classical approach under a meaningful comparison.

The advantage may involve:

- Faster execution.
- Reduced computational resources.
- Better performance for a particular problem.
- Improved ability to simulate certain quantum systems.

Quantum Advantage should be evaluated for a specific task and against appropriate classical methods.

## 8.2 Quantum Supremacy

Quantum Supremacy is a term historically used for demonstrating that a quantum computer can perform a particular computational task that is considered infeasible for classical computers within the relevant resource limits.

The term does not necessarily imply that the task is useful in a real-world application.

## 8.3 Difference

| Quantum Advantage | Quantum Supremacy |
|---|---|
| Focuses on outperforming classical approaches | Historically focused on demonstrating a computational task beyond practical classical capability |
| Can involve useful real-world problems | May involve specially designed demonstration tasks |
| Requires meaningful performance comparison | Often emphasizes computational feasibility |

**Key Point:** These terms are not interchangeable in every context. Quantum Advantage is commonly used when discussing practical computational benefits.

---

# 9. Applications of Quantum Computing

Quantum Computing is being researched across several industries.

## 9.1 Healthcare and Drug Discovery

Potential applications:

- Molecular simulation.
- Understanding chemical interactions.
- Drug discovery research.
- Protein and material modelling.

Quantum computers may help simulate certain molecular systems that are difficult to model accurately using classical approaches.

## 9.2 Finance

Potential applications:

- Portfolio optimization.
- Risk analysis.
- Financial modelling.
- Certain optimization problems.

## 9.3 Logistics and Scheduling

Potential applications:

- Route optimization.
- Supply-chain planning.
- Resource allocation.
- Scheduling problems.

## 9.4 Materials and Energy

Potential applications:

- Discovering new materials.
- Simulating chemical reactions.
- Battery material research.
- Catalyst development.
- Energy-system optimization.

## 9.5 Cybersecurity

Potential applications:

- Quantum Key Distribution.
- Quantum communication.
- Studying the security implications of quantum algorithms.
- Post-quantum cryptography research.

## 9.6 Artificial Intelligence

Potential applications being explored:

- Quantum Machine Learning.
- Quantum-enhanced optimization.
- Hybrid quantum-classical models.
- Quantum data processing.

**Important:** These are research and potential application areas. Not every proposed application currently has a demonstrated practical quantum advantage.

---

# 10. Current Quantum Computing Ecosystem

The Quantum Computing ecosystem consists of several interconnected components.

### 10.1 Hardware Providers

Organizations develop physical quantum processors and hardware technologies.

Examples:

- IBM Quantum.
- Google Quantum AI.
- IonQ.
- Quantinuum.
- D-Wave.
- Xanadu.

### 10.2 Cloud Platforms

Cloud platforms provide access to quantum computing resources, simulators, and different hardware backends.

Examples:

**IBM Quantum**

Provides access to quantum computing hardware, software tools, and the Qiskit ecosystem.

Website: https://quantum.ibm.com/

**Amazon Braket**

An AWS service that provides access to different quantum computing technologies through a common cloud environment.

Website: https://aws.amazon.com/braket/

**Microsoft Azure Quantum**

Provides a cloud environment for exploring quantum hardware, software, and quantum development tools.

Website: https://azure.microsoft.com/en-us/products/quantum

### 10.3 Quantum Software and Development

Quantum software tools allow developers to create quantum circuits, run simulations, and execute quantum programs.

Examples include:

- Qiskit.
- PennyLane.
- Cirq.
- OpenQASM.

---

# 11. Companies and Platforms Introduced

| Company / Platform | Main Area |
|---|---|
| IBM Quantum | Quantum processors, Qiskit and cloud access |
| Google Quantum AI | Quantum hardware and research |
| Amazon Braket | Cloud-based quantum computing service |
| Microsoft Azure Quantum | Quantum cloud ecosystem |
| IonQ | Trapped-ion quantum computing |
| Quantinuum | Trapped-ion hardware and quantum software |
| D-Wave | Quantum annealing and optimization |
| Xanadu | Photonic quantum computing and PennyLane |

### Why are these organizations important?

They contribute to different parts of the quantum ecosystem, including:

- Quantum hardware development.
- Quantum processor architectures.
- Quantum programming tools.
- Quantum algorithms.
- Quantum cloud platforms.
- Quantum research and applications.

---

# 12. Hands-on Practicals Planned

The following practical activities were identified during Day 01.

### Practical 1 – Exploring IBM Quantum Platform

Objective:

Understand the IBM Quantum environment and explore its quantum computing resources.

Planned activities:

- Explore the IBM Quantum website.
- Understand the available development environment.
- Explore quantum hardware information.
- Understand the process of creating and executing quantum circuits.

### Practical 2 – Exploring Quantum Hardware Architectures

Objective:

Understand the different technologies used to build quantum processors.

Architectures to explore:

- Superconducting qubits.
- Trapped-ion qubits.
- Photonic qubits.
- Neutral atom qubits.

### Practical 3 – Classical Bits and Probability Using Python

Objective:

Understand binary values and basic probability using Python.

Possible activities:

- Represent binary values.
- Generate random binary outcomes.
- Calculate probabilities.
- Compare classical probability experiments with quantum measurement probabilities.

### Practical 4 – Creating a Basic Quantum Circuit

Objective:

Understand the basic structure of a quantum circuit.

Planned activities:

- Create a quantum circuit.
- Initialize a qubit.
- Explore quantum gates.
- Visualize the circuit.
- Understand measurement operations.

**Note:** The above activities are recorded as planned practicals. Actual code and execution results will be added after completing the exercises.

---

# 13. Assignment – Evolution of Quantum Computing

**Assignment Topic:** Evolution of Quantum Computing – From Its Origins to the Future

The assignment involves preparing a presentation explaining the development of Quantum Computing.

Suggested presentation structure:

1. Introduction to Classical Computing.
2. Origins of Quantum Mechanics.
3. Early ideas of Quantum Computing.
4. Development of quantum algorithms.
5. Evolution of quantum hardware.
6. Major quantum computing companies.
7. Current developments and challenges.
8. Industry applications.
9. Future developments over the next 5–10 years.
10. Conclusion.

The presentation should explain how Quantum Computing evolved from a theoretical concept into an emerging computational technology.

---

# 14. Key Learnings and Summary

After completing Day 01, the following concepts were introduced:

1. Classical computers use bits, whereas quantum computers use qubits.
2. Quantum Computing is based on the principles of Quantum Mechanics.
3. Superposition allows quantum states to be represented as combinations of basis states.
4. Entanglement creates correlations between quantum systems.
5. Quantum measurement produces classical outcomes.
6. Quantum computers may provide computational advantages for certain specialized problems.
7. Classical and quantum computers are expected to complement each other.
8. Several companies are developing quantum hardware, software, and cloud platforms.

---

# 15. Learning Progress

- [x] Module 01 – Introduction to Quantum Computing
- [ ] Module 02 – Mathematics for Quantum Computing

---

# 16. References and Learning Resources

- IBM Quantum: https://quantum.ibm.com/
- IBM Quantum Learning: https://learning.quantum.ibm.com/
- Qiskit Documentation: https://docs.quantum.ibm.com/
- Amazon Braket: https://aws.amazon.com/braket/
- Microsoft Azure Quantum: https://azure.microsoft.com/en-us/products/quantum
- Google Quantum AI: https://quantumai.google/

---

**End of Day 01 Notes**  
**Next Module:** Mathematics for Quantum Computing