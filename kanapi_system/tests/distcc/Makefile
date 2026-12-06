all:
	./generate_functions.sh
	@echo "preprocesing"
	time -p gcc -E -o test_gcc0.i test_gcc0.c
	@echo "compilation"
	time -p gcc -S -o test_gcc0.s test_gcc0.i
	@echo "assembly"
	time -p as test_gcc0.s -o test_gcc0.o
	@echo "linking"
	time -p gcc -o test_gcc0 test_gcc0.o

