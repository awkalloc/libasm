# To test an assembly function the steps to follow are:
# 1-> Compile the assembly function into an object with nasm -felf64
# 2-> Create a library called libasm.a to link all the object files
# 3-> To test the asm function you have to declare the prototype in C and create a main in C too
# 4-> Compile the main.c with the libasm.a library

NAME = libasm.a
ASM = nasm
ASMFLAGS = -f elf64
CC = cc
CFLAGS = -Wall -Wextra -Werror

SRC_DIR = srcs
OBJ_DIR = objs

SRC = ft_strlen.s ft_strcmp.s ft_write.s ft_read.s ft_strcpy.s ft_strdup.s

# srcs/ft_strlen.s -> obj/ft_strlen.o
OBJ = $(addprefix $(OBJ_DIR)/, $(SRC:.s=.o))

all: $(NAME)

$(NAME): $(OBJ)
	ar rcs $(NAME) $(OBJ)

# Create objs directory if it doesn't exist
$(OBJ_DIR):
	mkdir -p $(OBJ_DIR)

# Compile .s from srcs into objs/
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.s | $(OBJ_DIR)
	$(ASM) $(ASMFLAGS) $< -o $@

compile: main.c $(NAME)
	$(CC) $(CFLAGS) main.c $(NAME) -o libasm_test

clean:
	rm -rf $(OBJ_DIR)

fclean: clean
	rm -f $(NAME) libasm_test

re: fclean all