# Makefile for CSE233 - Lab 5 (Process Management)
CC     = gcc


TARGETS = Ex1 output_program Ex6

.PHONY: all run run-fork run-linker run-loader run-shell ldd clean

all: $(TARGETS)

# Exercise 1: fork()
Ex1: Ex1.c
	$(CC) $Ex1.c -o Ex1

# Exercise 5: two source files compiled and linked into one executable
output_program: file1.c file2.c
	$(CC) file1.c file2.c -o output_program

# Exercise 6: simple program for ldd
Ex6: Ex6.c
	$(CC) Ex6.c -o Ex6

# Run every C program
run: all run-fork run-linker run-loader

run-fork: Ex1
	./Ex1

run-linker: output_program
	./output_program

run-loader: Ex6
	./Ex6

# Exercise 6 task: list the shared libraries the program needs
ldd: Ex6
	ldd Ex6

# Exercises 2-4: shell commands (background jobs, kill, STOP/CONT)
run-shell:
	bash ./exercises_2_4.sh

clean:
	rm -f $(TARGETS) *.o
