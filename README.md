# CMPT 125 Spring 2027

In this course we will be using C++ (specifically C++20) in the Linux/Unix
environment. It is highly recommended that you install it on your own computer:

- **Windows** We recommend you use [WSL: the Windows Subsystem for
  Linux](https://learn.microsoft.com/en-us/windows/wsl/install). It's
  essentially a complete version of Linux that integrates well with Windows and
  is quite popular.
  - It's also possible to run C++ directly in Windows without using
    [WSL](https://learn.microsoft.com/en-us/windows/wsl/install). But we do not
    recommend that for this course, and might not be able to give you help if
    things don't work correctly. 

- **Mac** You can use the c++ compiler that comes in the Mac Terminal. You can
  install other tools (like `make`) using the [Homebrew package
  manager](https://brew.sh/).
  - **Note** The Mac uses Unix as it's operating system. Linux is an open source
    version of Unix, and so the two are very similar.

For editing and running C++ source code, we recommend you use [VS
Code](https://code.visualstudio.com/), a popular free programming editor that
can be set up to work nicely with Linux and C++.

You should also download load [makefile](makefile), and put it in every folder
that where you compile a C++ program. [makefile](makefile) contains the
compiling options we want you to use for this course. To compile
[hello_world.cpp](hello_world.cpp) with [makefile](makefile) in the same folder,
you would type: `make hello_word`. This creates the executable that you then run
by typing `./hello_world`.

You should also be able to run C++ in the CSIL Linux lab. You may even be able
to find online websites that will let you compile and run C++ programs.

**Note**: Installing and configuring software can be tricky. AI tools can be
quite helpful here, and so we encourage you to use them to get C++ set up on
your computer.

Here are some notes to help you [get up and running with C++](upAndRunning.md)
on your computer.

## Topic Outline

### Weeks 1-2

**Basic C++**: values, types (int, double/float, arrays, pointers,
string,vector), expressions, statements (if, switch, for, while), functions
(including basic of how call stack works)

**Examples**: basic small programs (e.g. reading lengths of sides of a triangle
to calculate its area); writing code to test code

### Weeks 3-4

**Pointers, arrays, and memory management**: understanding and using (raw)
pointers; common pointer challenges; using new and delete to allocate free store
memory.

**Examples**: basic array functions by passing a pointer and the size;
sum/min/max; simple sorting; concatenating two arrays; etc.

### Weeks 5-6

**Structs and OOP**: using structs (classes), and introducing abstraction (what
an object does versus how it is implemented), encapsulation, privacy, const
correctness, constructors/destructors for consistent creation and deletion, and
inheritance and polymorphism (mostly for interfaces)

**Examples**: creating a vector/string-like class; using OOP to model simple
things like different kinds of employees

### Week 7

**Error-handling**: try/catch blocks, and other ways of dealing with errors
(e.g. error flags, returning an error value). Example: walk-through the
`cmpt_error.h` header.

Separate compilation.

Namespaces.

### Week 8

**Interesting algorithm examples**: calculating big powers efficiently (with
recursion); counting how many times *all* statements in the max function are
run; linear-search (and similar) algorithms

### Week 9-10

**Sorting**: basic sorts (bubble sort, insertion sort, selection sort); more
efficient sorting with mergesort. Using O-notation to describe algorithm running
times, and also a little bit on O-notation for memory usage

### Weeks 11-12

Introduction to linked lists. What is a linked list? How is different than an
array or vector? Why would you want to use one?

If there is time, easy and hard problems.
