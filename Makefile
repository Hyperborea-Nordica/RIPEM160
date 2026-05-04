CC=gcc
CFLAGS=-O2 -std=c89 -Wall -Wextra -pedantic

.PHONY: all clean test

all: rmd160.exe rmd128.exe

rmd160.exe: hashtest.c rmd160.c rmd160.h
	$(CC) $(CFLAGS) hashtest.c rmd160.c -o $@

rmd128.exe: hashtest.c rmd128.c rmd128.h
	$(CC) $(CFLAGS) -DRMDsize=128 hashtest.c rmd128.c -o $@

test: all
	./rmd160.exe -x
	./rmd128.exe -x

clean:
	rm -f rmd160.exe rmd128.exe


