####################################################################
#
# Standard makefile for CMPT 125 Spring 2027, SFU Surrey.
#
# Put this file in the folder containing your source code, and the
# compile your code with the make command, e.g. if your file is 
# helloworld.cpp, then:
#
#  $ make helloworld  # compiles helloworld.cpp 
#  g++ ...            # and makes the executable helloworld
#
# $ ./helloworld     # run the executable   
# Hello, World!
#
#####################################################################

# Set the C++ compiler options:
#   -std=c++20 
#    compiles using the C++20 standard
#   -Wall
#    turns on all warnings
#   -Wextra 
#    turns on even more warnings
#   -Werror
#    causes warnings to be errors 
#   -Wfatal-errors
#    stops the compiler after the first error
#   -Wno-sign-compare
#    turns off warnings for comparing signed and unsigned numbers
#   -Wnon-virtual-dtor
#    warns about non-virtual destructors
#   -g
#    puts debugging info into the executables (makes them larger)
#   -fsanitize=address
#    turns on address sanitization; don't use if using macOS leaks
#   -fsanitize=leak
#    turns on leak sanitization
#    (some compilers don't support -fsanitize)
CPPFLAGS = -std=c++20 -Wall -Wextra -Werror -Wfatal-errors -Wno-sign-compare -Wnon-virtual-dtor -fsanitize=address #-fsanitize=leak #-g
