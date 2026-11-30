all: Ex1 output_program Ex6

Ex1: Ex1.c
	gcc Ex1.c -o Ex1

output_program: file1.c file2.c
	gcc file1.c file2.c -o output_program

Ex6: Ex6.c
	gcc Ex6.c -o Ex6

run: run-fork run-linker run-loader

run-fork: Ex1
	./Ex1

run-linker: output_program
	./output_program

run-loader: Ex6
	./Ex6

ldd: Ex6
	ldd Ex6

run-shell:
	bash exercises_2_4.sh

clean:
	rm -f Ex1 output_program Ex6

.PHONY: all run run-fork run-linker run-loader ldd run-shell clean
