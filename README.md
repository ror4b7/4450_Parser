# CS 4450 Python Parser Project

**Developed by Runtime Gamblers PoPL Edition**

December 11, 2026

## Team Members

* Rachel Reiter
* Brendan Callahan
* Hunter McCall
* Michael Randazzo

## Demo Video

[Watch the demo here](https://youtu.be/N35NPGaKW3Y)

## Description

A parser written in ANTLR4 for use in Python. The parser takes in a Python source file and either prints the associated parse tree or stops at and shows the first encountered parser error.

The project was built in three deliverable stages:

1. **Deliverable 1 (due 11/13):** arithmetic operators (`+ - * / %`) and assignment operators (`= += -= *= /=`)
2. **Deliverable 2 (due 11/20):** `if` / `elif` / `else` blocks, comparisons (`< <= > >= == !=`), and logical operators (`and`, `or`, `not`)
3. **Deliverable 3 (due 12/11):** `while` and `for ... in ...` loops, nested structures, and comments

Beyond the deliverable necessities, it also supports literals, lists, expressions, and operator precedence.

Python is indentation-sensitive, so the lexer handles it directly.

* A newline followed by one, two or three indent units produces the tokens `NL1`, `NL2` or `NL3`. One indent unit is a tab or four spaces.
* Each token marks a block at that nesting depth.
* Statements nest up to three levels deep: `block`, then `block2`, then `block3`.
* At the third level, only simple statements (assignments) are allowed.
* Blank lines and comment-only lines are absorbed into the newline tokens, so they don't affect block structure.

Comments are handled by the lexer too.

* Single-line comments (prefixed with `#`) are skipped.
* Triple-quoted blocks (`'''like so'''`) are also skipped.

## Setup

1. Open up a terminal of your choice.
2. Clone the repo and move into it:
   ```bash
   git clone https://github.com/ror4b7/4450_Parser.git
   cd 4450_Parser
   ```
3. Install Java if needed (JDK 11 or newer). Check with `java -version`.
4. If you haven't already, install ANTLR one of two ways:
   * **Option 1 (pip):**
     ```bash
     pip install antlr4-tools
     ```
   * **Option 2 (manual jar):** download https://www.antlr.org/download/antlr-4.13.2-complete.jar, add it to your `CLASSPATH`, and optionally create an `antlr4` alias:
     ```bash
     alias antlr4='java -jar /path/to/antlr-4.13.2-complete.jar'
     ```
5. Install the Python runtime:
   ```bash
   pip install antlr4-python3-runtime==4.13.2
   ```

## To Run

1. Generate the lexer and parser from the grammar:
   ```bash
   antlr4 -Dlanguage=Python3 PythonGrammar.g4
   ```
   Do this again any time `PythonGrammar.g4` is changed.
2. Parse a file:
   ```bash
   python main.py project_deliverable_3.py
   ```
3. Read the output to either see the parse tree or an error with a syntax description:
   ```
   Syntax error at line 12, column 4: <message>
   ```

Each deliverable has its own test file (`project_deliverable_1.py`, `project_deliverable_2.py`, `project_deliverable_3.py`). Deliverable 3's file also includes the code from the first two.

### Parse Tree Visualization

`main.py` prints the parse tree as a string. To see it as a picture, there are two ways.

**From the terminal:**

Run this command and a window will open with the parse tree:

```bash
antlr4-parse PythonGrammar.g4 program -gui project_deliverable_3.py
```

Swap in any of the test files to see its tree. The image can be saved from that window, or by taking a screenshot of it.

**From the web:**

1. Go to [lab.antlr.org](http://lab.antlr.org/).
2. Paste the contents of `PythonGrammar.g4` into the parser tab (delete the lexer tab).
3. Paste the test code into the input on the right.
4. Choose `program` as the start rule and run it. The visual parse tree shows up below.

## Requirements

* Python: 3.X, preferably version 3.10 or newer
* ANTLR: 4.13.2
* antlr4-python3-runtime: 4.13.2 (must match the ANTLR version)
* antlr4-tools: any recent version (provides the `antlr4` command)
* Java (JDK): 11 or newer

## Environment

* OS: Windows 10/11, Linux, or Mac
* Terminal: any shell that can run the necessary commands of `antlr4`, `python`, `pip`, and `java`