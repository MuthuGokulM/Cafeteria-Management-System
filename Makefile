.PHNOY: all run clean 

all: ./bin/main

./bin/main: ./build/main.o ./build/product.o ./build/file.o
	mkdir -p ./bin
	gcc $^ -o ./bin/main

./build/main.o: ./src/main.c
	mkdir -p ./build
	gcc -I ./lib -c ./src/main.c -o ./build/main.o

./build/file.o: ./lib/file.h ./src/file.c
	 gcc -I ./lib -c ./src/file.c -o ./build/file.o

./build/product.o: ./lib/product.h ./src/product.c
	 gcc -I ./lib -c ./src/product.c -o ./build/product.o

run: ./bin/main
	./bin/main

clean:
	rm -rf ./bin ./build *.dat *.txt
