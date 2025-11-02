# C- Compiler Project

A compiler implementation for the C- programming language, featuring lexical analysis and parsing capabilities using JFlex and Java CUP.

## Overview

This project implements a compiler front-end for the C- language, which is a simplified subset of the C programming language. The compiler consists of two main components:

1. **Lexical Analyzer** (`lexical.jflex`) - Tokenizes source code into a stream of tokens
2. **Parser** (`grammar.cup`) - Performs syntax analysis based on the C- grammar

Additionally, there is a legacy C/Flex lexical analyzer (`Lexical_Analyzer.l`) that can tokenize C code and produce human-readable output.

## Project Structure

```
.
├── lexical.jflex          # JFlex lexical analyzer specification for C-
├── grammar.cup            # Java CUP grammar specification for C-
├── Lexical_Analyzer.l     # Legacy C/Flex lexical analyzer (alternative implementation)
├── Test Case 1/           # First test case
│   ├── Input.txt          # Sample input code
│   └── Output.txt         # Expected lexical analysis output
└── Test Case 2/           # Second test case
    ├── Input.txt          # Sample input code
    └── Output.txt         # Expected lexical analysis output
```

## C- Language Features

### Data Types
- `int` - Integer type
- `void` - Void type (for functions)
- `bool` - Boolean type with `true` and `false` literals

### Keywords
- `if`, `else` - Conditional statements
- `while` - Loop construct
- `return` - Function return
- `break` - Loop control

### Operators
- **Arithmetic**: `+`, `-`, `*`, `/`
- **Assignment**: `=`, `+=`, `-=`, `/=`
- **Increment/Decrement**: `++`, `--`
- **Relational**: `<`, `>`, `<=`, `>=`, `==`, `!=`
- **Logical**: `&&` (AND), `||` (OR)

### Control Structures
- Conditional statements (`if`, `if-else`)
- While loops
- Function declarations with parameters
- Variable declarations (including arrays)
- Break statements

## Build Requirements

### Prerequisites
- **Java Development Kit (JDK)** - Version 8 or higher
- **JFlex** - Java lexical analyzer generator
- **Java CUP** - Java parser generator
- **C Compiler** (gcc/clang) - Required only for `Lexical_Analyzer.l`

### Installing JFlex
```bash
# On macOS with Homebrew
brew install jflex

# Or download from: https://jflex.de/
```

### Installing Java CUP
```bash
# Download from: http://www2.cs.tum.edu/projects/cup/
# Or use Maven/Gradle dependency
```

## Building the Project

### Option 1: Using JFlex and CUP (Recommended)

1. **Generate the Lexer from JFlex:**
   ```bash
   jflex lexical.jflex
   ```
   This generates `CLexer.java`

2. **Generate the Parser from CUP:**
   ```bash
   cup grammar.cup
   ```
   This generates parser classes and symbol definitions.

3. **Compile the Java files:**
   ```bash
   javac -cp .:java-cup-11b-runtime.jar *.java
   ```

### Option 2: Using the Legacy C/Flex Analyzer

1. **Generate the Lexer:**
   ```bash
   flex Lexical_Analyzer.l
   ```

2. **Compile the C code:**
   ```bash
   gcc lex.yy.c -lfl -o lexical_analyzer
   ```

## Usage

### JFlex/CUP Compiler (C- Language)

After building, you can use the compiler to analyze C- source code:

```bash
java -cp .:java-cup-11b-runtime.jar CLexer input_file.c-
```

### Legacy Lexical Analyzer

The legacy analyzer reads input interactively and generates a tokenized output:

```bash
./lexical_analyzer
# Enter the input filename when prompted
# Output will be written to Output.txt
```

The legacy analyzer identifies and categorizes:
- Preprocessor directives
- Keywords
- Identifiers
- Functions
- Operators (arithmetic, relational, logical, assignment)
- Delimiters
- Integers and floating-point numbers
- Strings
- Comments (single-line and multi-line)

## Grammar Specification

The C- grammar follows a context-free grammar with the following key productions:

- **Program**: A list of declarations
- **Declarations**: Variable or function declarations
- **Statements**: Expression statements, compound statements, selection statements, iteration statements, return statements, and break statements
- **Expressions**: Support for assignments, arithmetic operations, logical operations, and relational comparisons

See `grammar.cup` for the complete grammar specification.


Expected outputs for both test cases are provided in the respective `Output.txt` files.

