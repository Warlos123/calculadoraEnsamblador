all: calculadora

calculadora: calculadora.o 
	ld -g -o calculadora calculadora.o 

calculadora.o: 
	nasm -g -f elf64 -o calculadora.o calculadora.asm

clean:
	rm -f *.o calculadora