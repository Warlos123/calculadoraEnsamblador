all: calculadora

calculadora: calculadora.o funciones.o
	ld -g -o calculadora calculadora.o funciones.o

calculadora.o: 
	nasm -g -f elf64 -o calculadora.o calculadora.asm

funciones.o:
	nasm -g -f elf64 -o funciones.o funciones.asm

clean:
	rm -f *.o calculadora