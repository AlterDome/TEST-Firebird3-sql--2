

all:
	@echo " "

	gcc -Wall -c ./main.c 
	ld -wall -o  main  


clear:
	@echo " Clear... "
	rm -rf *.o
	
help: #
	@echo "  "
