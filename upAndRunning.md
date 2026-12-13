# Getting Up and Running with C++

To compile and run C++ programs, you'll want at least these programs installed
on your computer:

- **A C++ compiler**: `g++` (for Linux) or `c++` (for macOS) are the compilers
  we're using.

- `make` is a "build tool" that simplifies calling the compiler with the correct
  options.

- **A memory checking tool to check**. On Linux, `valgrind` is a good choice
  (you can install it using the `apt` command given below), and on macOS `leaks`
  is good (it should come already installed), e.g. `leaks -atExit -- ./prog`
  will run `prog` and check for leaks.
  - C++ is notorious for memory errors, such as **memory leaks**. A C++ program
    can appear to work correctly, yet still suffer from a memory leak, where
    slowly but surely extra memory is used up. Memory-checking tools are
    designed to help find these kinds of errors.

- A coding editor, such as the popular (and free!) [Visual Studio
  Code](https://code.visualstudio.com/).
  - You can use other editors if you want. You can even use a plain text editor
    like Notepad on Windows (or TextEdit on Mac), but it will be much easier to
    write programs using [Visual Studio Code](https://code.visualstudio.com/),
    or an editor designed for writing programs.

- `git` is used for version control, and makes it easy to upload/download code
  on websites like [Github](https://githib.com/).

For Ubuntu Linux, you can install most of the needed software by typing this
command into a terminal:

```bash
sudo apt-get install git g++ make valgrind
```

For macOS, check out [the Homebrew package manager](https://brew.sh) can install
most missing software.

Generally, searching the web for "how do I install X on Windows" or "how do I install X on Mac" will lead you to instructions for installing X.

Another program you might want to install is [Fish](http://fishshell.com/), a
terminal shell program that many programmers prefer over
[Bash](https://en.wikipedia.org/wiki/Bash_(Unix_shell)) (the default shell
program on Ubuntu). On Ubuntu Linux you can get it like this:

  ```bash
 sudo apt-get install fish
  ```

On macOS, you can find it through [the Homebrew package manager](https://brew.sh).

To use it, type `fish` in a terminal command line.


## Basic Command-line Commands for the Terminal

In this course we'd like you to work from a **command-line** terminal, sometimes
called a **shell** window. It lets you interactively type commands to run
programs.

[BASH](http://en.wikipedia.org/wiki/Bash_(Unix_shell)) is the most common
default shell, and when you run a terminal you will see a prompt like this:

```bash
$
```

The `$` indicates the shell is waiting for you to type a command. 

The shell includes a complete programming language and dozens of commands (and
you can install hundreds more). Here is a brief summary of basic commands that
are often used in the terminal:

| Sample Command | Summary                                             |
| :------------- | :-------------------------------------------------- |
| `pwd`          | print the present working directory                 |
| `ls`           | list the files and folders in the current directory |
| `cd a2`        | change to directory a2                              |
| `rm old.cpp`   | delete the file old.cpp                             |
| `cp a1.cpp a1` | copy file a1.cpp to the folder a1                   |
| `man g++`      | display the manual page for the g++ command         |
| `less a1.cpp`  | display contents of a file one page at a time       |
| `cat a1.cpp`   | display contents of a file (unpaged)                |
| `time ./a1`    | display running time of program a1                  |

You can find lots of online help learning about the Linux command-line. For
example, [this
tutorial](http://www.ibm.com/developerworks/linux/library/l-lpic1-103-3/index.html)
and [this tutorial](http://cht.sh/) both discuss many basic Linux commands, with
helpful examples. AI also tends to be good at generating commands from English
descriptions. 

## Running C++ Programs in the Command Line Terminal

Lets walk through compiling and running a C++ program. First, download copies of
[[hello_world.cpp]], [[course makefile|makefile]] (make sure to save it with the
name `makefile`) and [[cmpt_error.h]] in the folder where you will be writing
your program.

Lets walk through compiling and running a C++ program. First, copy this program into a file called `hello_world.cpp` on your computer:

```cpp
// hello_world.cpp

#include <iostream>

using namespace std;

int main()
{
    cout << "Hello, World!" << endl;
}
```

Make sure the copy is *exact*: even one wrong character could cause an error.
Also, make sure to save it in a file named `hello_world.cpp`. Type `ls` in the
terminal to see the the file is there (the exact details might vary depending on
your computer):

```bash
$ ls 
hello_world.cpp
```

Type `pwd` (present working directory) to see which folder you are looking at in
the terminal (the path will vary depending on your computer):

```bash
$ pwd
/Users/tjd/Library/courses/125
```

Type `cat hello_world.cpp` to see the contents of `hello_world.cpp`:

```cpp
$ cat hello_world.cpp
// hello_world.cpp

#include <iostream>

using namespace std;

int main()
{
    cout << "Hello, World!" << endl;
}
```

Compile the program using `g++` (or `c++` on Mac):

```bash
$ g++ hello_world.cpp  
```

If the compiling succeeded, then there should be no message; if the was an error
(there shouldn't be!), you may see lots of text.

Assuming `g++` succeeded compile the program, there should no be a file called
`a.out` in your folder:

```bash
$ ls 
a.out     hello_world.cpp
```

`a.out` is the executable file created by the compiler. You run it like this:

```bash
$ ./a.out
Hello, World!
```

Notice you must type `./` first before the name.

## Timing a Program

If you want to time how long it takes a program to run, you can use the `time`
command like this:

```bash
$ time ./a.out
Hello, World!

________________________________________________________
Executed in    9.56 millis    fish           external
   usr time    1.59 millis    0.27 millis    1.33 millis
   sys time    5.33 millis    1.16 millis    4.17 millis
```

This example uses the [Fish](http://fishshell.com/) shell, and your output may
be formatted differently if you are using a different shell.

## File Redirection Using < and >

The `ls` command lists the files and folders in the current directory:

```bash
$ ls 
a.out     hello_world.cpp
```

The output of `ls` is printed to the screen, which is called **standard
output**. In C++, `cout` and `printf` print to standard output by default.

You can re-direct the output of a command to a file using the `>` **re-direction
operator**:

```bash
$ ls > listing.txt
$ cat listing.txt
a.out
hello_world.cpp
listing.txt
```
