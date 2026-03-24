# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: bde-luce <bde-luce@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/05/13 13:01:43 by bde-luce          #+#    #+#              #
#    Updated: 2025/05/13 13:01:43 by bde-luce         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

MAKEFLAGS += --no-print-directory

NAME = cub3D

CC = cc
CFLAGS = -Wall -Wextra -Werror

SRC_DIR = src
OBJ_DIR = obj
INC_DIR = inc
LIBFT_DIR = libft
GNL_DIR = get_next_line
MLX_DIR = mlx_linux

INCLUDES = -I$(INC_DIR) -I$(LIBFT_DIR)/inc -I$(GNL_DIR)/inc -I$(MLX_DIR) -I/usr/include
MLX_FLAGS = -L$(MLX_DIR) -lmlx_Linux -lXext -lX11 -lm -lz

SRC = $(shell find $(SRC_DIR) -name '*.c')
GNL_SRCS = $(shell find $(GNL_DIR)/src -name '*.c')

OBJS = $(patsubst $(SRC_DIR)/%.c,$(OBJ_DIR)/%.o,$(SRC))
GNL_OBJS = $(patsubst $(GNL_DIR)/src/%.c,$(OBJ_DIR)/get_next_line/%.o,$(GNL_SRCS))

LIBFT = $(LIBFT_DIR)/libft.a
MLX_LIB = $(MLX_DIR)/libmlx_Linux.a

MSG_BUILD = @echo "🔨 Building $(NAME)..."
MSG_DONE = @echo "✅ Done"
MSG_CLEAN = @echo "🧹 Cleaning objects..."
MSG_FCLEAN = @echo "🧼 Full clean..."
MSG_RE = @echo "🔁 Rebuilding..."

all: $(NAME)

$(NAME): $(OBJS) $(GNL_OBJS) $(LIBFT) $(MLX_LIB)
	$(MSG_BUILD)
	@$(CC) $(CFLAGS) -o $(NAME) $(OBJS) $(GNL_OBJS) $(LIBFT) $(MLX_LIB) $(MLX_FLAGS)
	$(MSG_DONE)

$(LIBFT):
	@echo "📚 Building libft..."
	@$(MAKE) -C $(LIBFT_DIR)

$(MLX_LIB):
	@echo "🖼️ Building mlx_linux..."
	@$(MAKE) -C $(MLX_DIR) > /dev/null 2>&1
	@echo "✅ mlx_linux built"

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(dir $@)
	@echo "🧱 Compiling $<"
	@$(CC) $(CFLAGS) $(INCLUDES) -c -o $@ $<

$(OBJ_DIR)/get_next_line/%.o: $(GNL_DIR)/src/%.c
	@mkdir -p $(dir $@)
	@echo "🧱 Compiling $<"
	@$(CC) $(CFLAGS) $(INCLUDES) -c -o $@ $<

clean:
	$(MSG_CLEAN)
	@$(MAKE) clean -C $(LIBFT_DIR)
	@$(MAKE) -C $(MLX_DIR) clean > /dev/null 2>&1
	@rm -rf $(OBJ_DIR)
	$(MSG_DONE)

fclean: clean
	$(MSG_FCLEAN)
	@$(MAKE) fclean -C $(LIBFT_DIR)
	@rm -f $(NAME)
	$(MSG_DONE)

re:
	$(MSG_RE)
	@$(MAKE) fclean
	@$(MAKE) all

.PHONY: all clean fclean re
