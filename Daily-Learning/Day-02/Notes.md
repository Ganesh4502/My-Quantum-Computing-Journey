\# Day 02 – Mathematics for Quantum Computing



\*\*Date:\*\* 04 December 2026  

\*\*Module:\*\* Mathematics for Quantum Computing



\# 1. Introduction



Mathematics plays a fundamental role in quantum computing. Unlike classical computing, quantum computing uses mathematical concepts from linear algebra and complex number theory to represent and manipulate quantum states.



Quantum computers use vectors to represent quantum states and matrices to represent quantum gates and operations.



The major mathematical concepts required for understanding quantum computing include:



\- Complex numbers

\- Vectors and matrices

\- Matrix operations

\- Eigenvalues and eigenvectors

\- Unitary and Hermitian matrices

\- Tensor products

\- Hilbert spaces

\- Inner products and probabilities

\- Quantum state normalization



\# 2. Complex Numbers



A complex number consists of two parts: a real part and an imaginary part.



It is generally represented as:



\*\*z = a + bi\*\*



Where:



\- `a` represents the real part.

\- `b` represents the imaginary part.

\- `i` is the imaginary unit, where `i² = -1`.



\### Example



z = 3 + 4i



Real part = 3  

Imaginary part = 4



\### Basic Operations



\*\*Addition\*\*



(3 + 2i) + (1 + 4i) = 4 + 6i



\*\*Subtraction\*\*



(3 + 2i) - (1 + 4i) = 2 - 2i



\*\*Multiplication\*\*



(2 + 3i)(1 + 2i) = -4 + 7i



\### Complex Conjugate



The complex conjugate of a complex number is obtained by changing the sign of its imaginary part.



If:



z = a + bi



Then:



z\* = a - bi



Example:



z = 3 + 4i



z\* = 3 - 4i



\*\*Importance in Quantum Computing:\*\* Quantum states can contain complex amplitudes. Complex conjugates are used when calculating inner products and measurement probabilities.



\# 3. Vectors and Vector Spaces



A vector is an ordered collection of numbers arranged in a particular direction.



Vectors are commonly represented as columns in quantum computing.



\### Example



\\\[

v = \\begin{bmatrix} 2 \\\\ 3 \\end{bmatrix}

\\]



Here, the vector contains two elements: 2 and 3.



\### Vector Operations



Common vector operations include:



\- Vector addition

\- Scalar multiplication

\- Vector subtraction

\- Inner product



\*\*Vector addition example:\*\*



\\\[

\\begin{bmatrix}1\\\\2\\end{bmatrix}

\+

\\begin{bmatrix}3\\\\4\\end{bmatrix}

=

\\begin{bmatrix}4\\\\6\\end{bmatrix}

\\]



\### Vector Space



A vector space is a collection of vectors that supports operations such as vector addition and scalar multiplication while satisfying certain mathematical rules.



\*\*Importance in Quantum Computing:\*\* Quantum states are represented using vectors in a complex vector space.



\# 4. Matrices



A matrix is a rectangular arrangement of numbers in rows and columns.



Matrices are used to represent quantum gates and perform operations on quantum states.



\### Example



\\\[

A =

\\begin{bmatrix}

1 \& 2\\\\

3 \& 4

\\end{bmatrix}

\\]



This is a 2 × 2 matrix because it contains two rows and two columns.



\### Matrix Addition



Two matrices of the same dimensions can be added by adding their corresponding elements.



\\\[

\\begin{bmatrix}1\&2\\\\3\&4\\end{bmatrix}

\+

\\begin{bmatrix}5\&6\\\\7\&8\\end{bmatrix}

=

\\begin{bmatrix}6\&8\\\\10\&12\\end{bmatrix}

\\]



\### Matrix Multiplication



Matrix multiplication involves multiplying the elements of each row of the first matrix with the corresponding elements of each column of the second matrix and adding the products.



For two matrices A and B:



\\\[

C = AB

\\]



The number of columns in A must equal the number of rows in B.



\*\*Importance in Quantum Computing:\*\* Quantum gates are represented using matrices. Applying a gate to a quantum state involves matrix multiplication.



\# 5. Identity Matrix



An identity matrix is a square matrix in which all diagonal elements are 1 and all other elements are 0.



\### Example



\\\[

I =

\\begin{bmatrix}

1\&0\\\\

0\&1

\\end{bmatrix}

\\]



When a matrix is multiplied by an identity matrix, the original matrix remains unchanged.



\\\[

AI = IA = A

\\]



\*\*Importance in Quantum Computing:\*\* The identity operation does not change the quantum state.



\# 6. Transpose and Conjugate Transpose



\### 6.1 Matrix Transpose



The transpose of a matrix is obtained by converting its rows into columns and its columns into rows.



It is represented as \\(A^T\\).



Example:



\\\[

A =

\\begin{bmatrix}

1\&2\\\\

3\&4

\\end{bmatrix}

\\]



\\\[

A^T =

\\begin{bmatrix}

1\&3\\\\

2\&4

\\end{bmatrix}

\\]



\### 6.2 Conjugate Transpose



The conjugate transpose involves two operations:



1\. Take the complex conjugate of every element.

2\. Transpose the resulting matrix.



It is represented as \\(A^\\dagger\\) or \\(A^H\\).



Example:



\\\[

A =

\\begin{bmatrix}

1+i\&2\\\\

3i\&4-i

\\end{bmatrix}

\\]



\\\[

A^\\dagger =

\\begin{bmatrix}

1-i\&-3i\\\\

2\&4+i

\\end{bmatrix}

\\]



\*\*Importance in Quantum Computing:\*\* The conjugate transpose is used to calculate inner products and check important matrix properties such as unitarity and Hermiticity.



\# 7. Eigenvalues and Eigenvectors



Eigenvalues and eigenvectors are important concepts in linear algebra.



For a square matrix A, an eigenvector is a non-zero vector that changes only by a scalar factor when the matrix operates on it.



The mathematical equation is:



\\\[

Av = \\lambda v

\\]



Where:



\- A = Square matrix

\- v = Eigenvector

\- λ = Eigenvalue



\### Example



Consider:



\\\[

A =

\\begin{bmatrix}

2\&0\\\\

0\&3

\\end{bmatrix}

\\]



For the vector:



\\\[

v =

\\begin{bmatrix}1\\\\0\\end{bmatrix}

\\]



We get:



\\\[

Av =

\\begin{bmatrix}2\\\\0\\end{bmatrix}

= 2v

\\]



Therefore, the eigenvalue is 2 and the corresponding eigenvector is:



\\\[

v =

\\begin{bmatrix}1\\\\0\\end{bmatrix}

\\]



\*\*Importance in Quantum Computing:\*\* Eigenvalues and eigenvectors are used in quantum measurement theory and in studying quantum observables.



\# 8. Unitary Matrices



A unitary matrix is a complex square matrix whose conjugate transpose is equal to its inverse.



Its mathematical property is:



\\\[

U^\\dagger U = UU^\\dagger = I

\\]



Where:



\- U = Unitary matrix

\- \\(U^\\dagger\\) = Conjugate transpose

\- I = Identity matrix



\### Example – Identity Matrix



\\\[

U =

\\begin{bmatrix}

1\&0\\\\

0\&1

\\end{bmatrix}

\\]



This matrix is unitary because:



\\\[

U^\\dagger U = I

\\]



\*\*Importance in Quantum Computing:\*\* Quantum gates are represented by unitary matrices. Unitary operations preserve the total probability of a quantum state.



\# 9. Hermitian Matrices



A Hermitian matrix is a square complex matrix that is equal to its own conjugate transpose.



Its mathematical property is:



\\\[

A^\\dagger = A

\\]



\### Example



\\\[

A =

\\begin{bmatrix}

2\&i\\\\

\-i\&3

\\end{bmatrix}

\\]



This is Hermitian because its conjugate transpose is equal to the original matrix.



\*\*Importance in Quantum Computing:\*\* Hermitian matrices represent observable physical quantities, such as energy and spin. Their eigenvalues are real.



\# 10. Tensor Products



The tensor product is an important mathematical operation used to combine quantum states or systems.



It is represented by the symbol:



\\\[

\\otimes

\\]



\### Example



Consider two vectors:



\\\[

A = \\begin{bmatrix}1\\\\0\\end{bmatrix}

\\]



\\\[

B = \\begin{bmatrix}0\\\\1\\end{bmatrix}

\\]



Their tensor product is:



\\\[

A \\otimes B =

\\begin{bmatrix}

0\\\\

1\\\\

0\\\\

0

\\end{bmatrix}

\\]



This represents the two-qubit state \\(|01\\rangle\\).



\*\*Importance in Quantum Computing:\*\* Tensor products allow us to represent multi-qubit systems using a combined state vector.



For example:



\- One qubit requires a two-dimensional state vector.

\- Two qubits require a four-dimensional state vector.

\- Three qubits require an eight-dimensional state vector.



In general, an n-qubit system has a state space of dimension \\(2^n\\).



\# 11. Hilbert Spaces



A Hilbert space is a complete vector space equipped with an inner product.



In quantum computing, quantum states are represented as vectors in a complex Hilbert space.



Important properties include:



\- It supports vector addition.

\- It supports scalar multiplication.

\- It has an inner product.

\- It allows the calculation of vector lengths and angles.

\- It is complete with respect to its norm.



\*\*Importance in Quantum Computing:\*\* Hilbert spaces provide the mathematical framework for representing quantum states, quantum operations, and measurements.



\# 12. Inner Products and Probabilities



An inner product is an operation that combines two vectors and produces a scalar value.



For complex vectors, the inner product involves the conjugate transpose.



It is represented as:



\\\[

\\langle u|v\\rangle = u^\\dagger v

\\]



\### Example



Consider:



\\\[

u = \\begin{bmatrix}1\\\\0\\end{bmatrix},

\\quad

v = \\begin{bmatrix}0\\\\1\\end{bmatrix}

\\]



Their inner product is:



\\\[

\\langle u|v\\rangle = 0

\\]



This means the two vectors are orthogonal.



\### Probability in Quantum Computing



The probability of measuring a particular computational basis state is the squared magnitude of its corresponding amplitude.



If the amplitude is:



\\\[

\\alpha = a+bi

\\]



Then its probability is:



\\\[

P = |\\alpha|^2 = a^2+b^2

\\]



For a normalized quantum state, the probabilities of all possible measurement outcomes add up to 1.



\# 13. Quantum State Vectors and Normalization



A quantum state represents the condition of a quantum system.



A single qubit can be represented as:



\\\[

|\\psi\\rangle = \\alpha|0\\rangle+\\beta|1\\rangle

\\]



Where:



\- \\(|0\\rangle\\) and \\(|1\\rangle\\) are computational basis states.

\- α and β are complex probability amplitudes.



In vector form:



\\\[

|\\psi\\rangle =

\\begin{bmatrix}

\\alpha\\\\

\\beta

\\end{bmatrix}

\\]



\### Normalization Condition



The total probability of all possible measurement outcomes must equal 1.



Therefore:



\\\[

|\\alpha|^2+|\\beta|^2=1

\\]



\### Example



Consider the quantum state:



\\\[

|\\psi\\rangle =

\\frac{1}{\\sqrt{2}}|0\\rangle+

\\frac{1}{\\sqrt{2}}|1\\rangle

\\]



The probability of measuring 0 is:



\\\[

P(0)=\\left|\\frac{1}{\\sqrt{2}}\\right|^2

=\\frac{1}{2}

\\]



The probability of measuring 1 is:



\\\[

P(1)=\\left|\\frac{1}{\\sqrt{2}}\\right|^2

=\\frac{1}{2}

\\]



Therefore:



\- Probability of 0 = 50%

\- Probability of 1 = 50%



The state is normalized because the sum of its probabilities is 1.



\# 14. Python Practicals Using NumPy



NumPy is a Python library used for numerical computing. It provides support for arrays, matrices, complex numbers, and mathematical operations.



We used NumPy to implement the mathematical concepts required for quantum computing.



\### 14.1 Complex Numbers



```python

import numpy as np



z = 3 + 4j



print("Complex number:", z)

print("Real part:", z.real)

print("Imaginary part:", z.imag)

print("Conjugate:", np.conjugate(z))

print("Magnitude:", abs(z))

```



\### 14.2 Matrix Multiplication and Transpose



```python

import numpy as np



A = np.array(\[\[1, 2],

&#x20;             \[3, 4]])



B = np.array(\[\[5, 6],

&#x20;             \[7, 8]])



print("Matrix Multiplication:")

print(np.matmul(A, B))



print("Transpose of A:")

print(A.T)

```



\### 14.3 Eigenvalues and Eigenvectors



```python

import numpy as np



A = np.array(\[\[2, 0],

&#x20;             \[0, 3]])



eigenvalues, eigenvectors = np.linalg.eig(A)



print("Eigenvalues:")

print(eigenvalues)



print("Eigenvectors:")

print(eigenvectors)

```



\### 14.4 Tensor Product



```python

import numpy as np



q0 = np.array(\[1, 0])

q1 = np.array(\[0, 1])



result = np.kron(q0, q1)



print("Tensor Product:")

print(result)

```



\### 14.5 Quantum State Vector Representation



```python

import numpy as np



alpha = 1 / np.sqrt(2)

beta = 1 / np.sqrt(2)



state = np.array(\[alpha, beta])



print("Quantum State Vector:")

print(state)

```



\### 14.6 State Normalization and Probability Calculation



```python

import numpy as np



state = np.array(\[1 + 1j, 1 - 1j])



norm = np.linalg.norm(state)

normalized\_state = state / norm



probabilities = np.abs(normalized\_state) \*\* 2



print("Normalized State:")

print(normalized\_state)



print("Probabilities:")

print(probabilities)



print("Total Probability:")

print(np.sum(probabilities))

```



\*\*Note:\*\* These are representative examples illustrating the practical concepts covered. Keep your actual executed notebooks or Python files in the `Practicals/` folder.



\# 15. Introduction to OpenQASM 3.0



OpenQASM stands for Open Quantum Assembly Language.



It is a programming language used to describe quantum circuits and operations. OpenQASM 3.0 supports quantum and classical registers, gates, measurements, and other programming constructs.



We started exploring the basic structure of an OpenQASM 3.0 program.



\### 15.1 Basic Program Structure



```qasm

OPENQASM 3.0;

include "stdgates.inc";

```



Explanation:



\- `OPENQASM 3.0;` specifies the language version.

\- `include "stdgates.inc";` imports the standard quantum gates library.



\### 15.2 Program 1 – Qubit Declaration



```qasm

OPENQASM 3.0;

include "stdgates.inc";



qubit\[2] q;

bit\[1] c;

```



Explanation:



\- `qubit\[2] q;` declares an array containing two qubits.

\- `bit\[1] c;` declares an array containing one classical bit.

\- The quantum register stores quantum states.

\- The classical register stores measurement results.



\### 15.3 Program 2 – Qubit Measurement



```qasm

OPENQASM 3.0;

include "stdgates.inc";



qubit\[1] q;

bit\[1] c;



c\[0] = measure q\[0];

```



Explanation:



\- `qubit\[1] q;` creates one qubit.

\- `bit\[1] c;` creates one classical bit.

\- `measure q\[0]` measures the first qubit.

\- `c\[0]` stores the measurement result.



A measurement in the computational basis produces either 0 or 1. For an initial qubit in the \\(|0\\rangle\\) state, the result is 0 with certainty in an ideal simulation.



\*\*Note:\*\* These examples demonstrate the concepts described during the session. Use your actual program files and execution screenshots as the record of your practical work.



\# 16. Tools and Technologies Used



| Tool / Technology | Purpose |

|---|---|

| Python | Implementing mathematical concepts |

| NumPy | Numerical and matrix operations |

| Jupyter Notebook | Writing and executing Python practicals |

| OpenQASM 3.0 | Writing basic quantum programs |



\# 17. Learning Outcomes



After completing Day 02, I learned:



1\. The importance of mathematics in quantum computing.

2\. How complex numbers and complex conjugates work.

3\. How vectors and matrices represent quantum states and operations.

4\. Matrix multiplication, transpose, and conjugate transpose.

5\. The concepts of eigenvalues and eigenvectors.

6\. The properties of unitary and Hermitian matrices.

7\. How tensor products combine multiple quantum states.

8\. The role of Hilbert spaces and inner products.

9\. How to represent and normalize quantum state vectors.

10\. How to implement mathematical operations using Python and NumPy.

11\. The basic structure of OpenQASM 3.0 programs.

12\. How to declare qubits and classical bits and perform measurements.



\# 18. Conclusion



Day 02 provided a strong mathematical foundation for understanding quantum computing. We explored the relationship between linear algebra, complex numbers, and quantum states.



By implementing mathematical operations using Python and NumPy, we connected theoretical concepts with practical programming. We also took our first steps into quantum programming using OpenQASM 3.0 by declaring qubits, classical bits, and performing measurements.



These concepts will be useful for understanding quantum gates, quantum circuits, and quantum algorithms in the upcoming sessions.



\---



\*\*Training Organization:\*\* TekWorks  

\*\*Resource Person:\*\* Suhel Shaik

