CC = gcc
CFLAGS = -Wall -c

all: prog

prog: main.o isEven.o isOdd.o
	$(CC) main.o isEven.o isOdd.o -o prog

main.o: main.c isEven.h isOdd.h
	$(CC) $(CFLAGS) main.c

isEven.o: isEven.c isEven.h
	$(CC) $(CFLAGS) isEven.c

isOdd.o: isOdd.c isOdd.h
	$(CC) $(CFLAGS) isOdd.c

clean:
	rm -rf *.o prog
