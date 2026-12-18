.PHONY : all clean fclean re bonus dyn dyn-bonus install-dyn uninstall-dyn
CC = cc
CFLAGS = -Wall -Wextra -Werror
EXTRA_CFLAGS =
DEPENDANCIES = -MMD -MP
NO_DIR = --no-print-directory
MAKE := $(MAKE) -j $(NO_DIR)
NAME = libft.a
NAME_DYN = libft.so

# Installation directory for the dynamic library (searched by ldconfig)
P_LIB_INSTALL = /usr/local/lib

CC_DEBUG = clang
CC_DEBUG_CFLAGS = -g3 -D DEBUG=1 -Weverything -Wno-padded -pedantic -O2 -Wwrite-strings -Wconversion -Wno-suggest-override -Wno-suggest-destructor-override -Wno-incompatible-pointer-types-discards-qualifiers
#############################################################################################
#                                                                                           #
#                                         DIRECTORIES                                       #
#                                                                                           #
#############################################################################################
# Source directories
P_SRC = src/
# Sub-directories
P_MEM = mem/
P_CHAR = char/
P_STR = str/
P_PRINT = print/
P_SORT = sort/
P_SWAP = swap/
P_LST = lst/
P_LST_MANIPULATION = manipulation/
P_FT_PRINTF = ft_printf/

# Object directories
P_OBJ = .obj/
P_OBJ_DYN = .obj-dyn/

# Header directories
P_INC = inc/

#############################################################################################
#                                                                                           #
#                                           FILES                                           #
#                                                                                           #
#############################################################################################
# Headers
INC = \
	libft.h

# Source files
SRC = \
	ft_atoi.c \
	ft_atoi_base.c \
	ft_itoa.c \
	ft_frees.c \
	ft_frees_va.c \
	
SRC_MEM = \
	ft_memset.c \
	ft_bzero.c \
	ft_memcpy.c \
	ft_memmove.c \
	ft_memchr.c \
	ft_memcmp.c \
	ft_calloc.c 

SRC_CHAR = \
	ft_isalpha.c \
	ft_isdigit.c \
	ft_isalnum.c \
	ft_isascii.c \
	ft_isprint.c \
	ft_toupper.c \
	ft_tolower.c \
	ft_isspace.c 

SRC_STR = \
	ft_strlen.c \
	ft_strlcpy.c \
	ft_strlcat.c \
	ft_strchr.c \
	ft_strrchr.c \
	ft_strcmp.c \
	ft_strncmp.c \
	ft_strnstr.c \
	ft_strdup.c \
	ft_strmapi.c \
	ft_striteri.c \
	ft_substr.c \
	ft_strjoin.c \
	ft_strjoins.c \
	ft_strjoins_va.c \
	ft_strtrim.c \
	ft_split.c 

SRC_SORT = \
	ft_rev_int.c

SRC_SWAP = \
	ft_swap.c \
	ft_swap_no_temp.c

SRC_PRINT = \
	ft_putchar_fd.c \
	ft_putstr_fd.c \
	ft_putendl_fd.c \
	ft_putnbr_fd.c \
	ft_putnbr_base.c \
	ft_putnbr_base_hex.c \
	ft_convert_base.c \
	ft_putpointer_fd.c
	
SRC_LST = \
	ft_lstnew_bonus.c \
	ft_lstadd_front_bonus.c \
	ft_lstsize_bonus.c \
	ft_lstlast_bonus.c \
	ft_lstadd_back_bonus.c \
	ft_lstdelone_bonus.c \
	ft_lstclear_bonus.c \
	ft_lstiter_bonus.c \
	ft_lstmap_bonus.c

SRC_LST_MANIPULATION = \
	ft_swap_nodes.c 

SRC_FT_PRINTF = \
	ft_printf.c

#############################################################################################
#                                                                                           #
#                                        MANIPULATION                                       #
#                                                                                           #
#############################################################################################
SRCS =	\
	$(addprefix $(P_SRC), $(SRC)) \
	$(addprefix $(P_SRC)$(P_MEM), $(SRC_MEM)) \
	$(addprefix $(P_SRC)$(P_CHAR), $(SRC_CHAR)) \
	$(addprefix $(P_SRC)$(P_STR), $(SRC_STR)) \
	$(addprefix $(P_SRC)$(P_PRINT), $(SRC_PRINT)) \
	$(addprefix $(P_SRC)$(P_SORT), $(SRC_SORT)) \
	$(addprefix $(P_SRC)$(P_SWAP), $(SRC_SWAP)) \
	$(addprefix $(P_SRC)$(P_FT_PRINTF), $(SRC_FT_PRINTF)) 

# List of object files (redirect to P_OBJ)
OBJS = $(subst $(P_SRC), $(P_OBJ), $(SRCS:.c=.o))
P_OBJS = $(subst $(P_SRC), $(P_OBJ), $(SRCS))

# List of depedencies
DEPS = $(OBJS:%.o=%.d)

# Objects for the dynamic library (compiled with -fPIC, separate directory)
OBJS_DYN = $(subst $(P_SRC), $(P_OBJ_DYN), $(SRCS:.c=.o))
DEPS_DYN = $(OBJS_DYN:%.o=%.d)

# List of header files
INCS = $(addprefix $(P_INC), $(INC))

# Bonus
SRCS_BONUS =	\
	$(SRCS) \
	$(addprefix $(P_SRC)$(P_LST), $(SRC_LST)) \

OBJS_BONUS = $(subst $(P_SRC), $(P_OBJ), $(SRCS_BONUS:.c=.o))
DEPS_BONUS = $(OBJS_BONUS:%.o=%.d)
OBJS_DYN_BONUS = $(subst $(P_SRC), $(P_OBJ_DYN), $(SRCS_BONUS:.c=.o))
#############################################################################################
#                                                                                           #
#                                          RULES                                            #
#                                                                                           #
#############################################################################################
all:
	@$(MAKE) $(NAME)

# Create static library 
$(NAME): $(OBJS) $(INCS)
	@if ar -rcs $(NAME) $(OBJS); then \
		echo "$(Green)Creating library $@$(Color_Off)"; \
	else \
		echo "$(Red)Error creating $@$(Color_Off)"; \
	fi

$(P_OBJ)%.o: $(P_SRC)%.c $(INCS)
	@mkdir -p $(dir $@)
	@if $(CC) $(CFLAGS) $(EXTRA_CFLAGS) $(DEPENDANCIES) -I $(P_INC) -c $< -o $@; then \
		echo "$(Cyan)Compiling $<$(Color_Off)"; \
	else \
		echo "$(Red)Error creating $@$(Color_Off)"; \
	fi

# Create dynamic library (shared object)
dyn:
	@$(MAKE) $(NAME_DYN)

$(NAME_DYN): $(OBJS_DYN) $(INCS)
	@if $(CC) -shared -Wl,--no-undefined -o $(NAME_DYN) $(OBJS_DYN); then \
		echo "$(Green)Creating dynamic library $@$(Color_Off)"; \
	else \
		echo "$(Red)Error creating $@$(Color_Off)"; \
	fi

$(P_OBJ_DYN)%.o: $(P_SRC)%.c $(INCS)
	@mkdir -p $(dir $@)
	@if $(CC) $(CFLAGS) $(EXTRA_CFLAGS) -fPIC $(DEPENDANCIES) -I $(P_INC) -c $< -o $@; then \
		echo "$(Cyan)Compiling $< (PIC)$(Color_Off)"; \
	else \
		echo "$(Red)Error creating $@$(Color_Off)"; \
	fi

dyn-bonus:
	@$(MAKE) $(NAME_DYN) OBJS_DYN="$(OBJS_DYN_BONUS)"

# Install the dynamic library system-wide (run with: sudo make install-dyn)
install-dyn: dyn
	@if install -m 755 $(NAME_DYN) $(P_LIB_INSTALL)/$(NAME_DYN) && ldconfig; then \
		echo "$(Green)Installed $(P_LIB_INSTALL)/$(NAME_DYN) (ldconfig updated)$(Color_Off)"; \
	else \
		echo "$(Red)Installation failed (try: sudo make install-dyn)$(Color_Off)"; \
	fi

uninstall-dyn:
	@if rm -f $(P_LIB_INSTALL)/$(NAME_DYN) && ldconfig; then \
		echo "$(Green)Uninstalled $(P_LIB_INSTALL)/$(NAME_DYN) (ldconfig updated)$(Color_Off)"; \
	else \
		echo "$(Red)Uninstallation failed (try: sudo make uninstall-dyn)$(Color_Off)"; \
	fi

bonus:
	@$(MAKE) all OBJS="$(OBJS_BONUS)"

# Debugging rules
debug:
	@$(MAKE) $(NAME) CFLAGS="$(CFLAGS) -g3"

debug-cc:
	@$(MAKE) $(NAME) CFLAGS="$(CC_DEBUG_CFLAGS)" CC="$(CC_DEBUG)" Cyan="$(Yellow)" Green="$(Purple)"


#############################################################################################
#                                                                                           #
#                                      Other RULES                                          #
#                                                                                           #
#############################################################################################
# Rules for clean up
clean:
	rm -rfd $(P_OBJ)
	rm -rfd $(P_OBJ_DYN)
	rm -rfd $(OBJS)
	rm -rfd $(DEPS)

clean-lib:
	rm -rfd $(P_LIB)

clean-bin:
	rm -f $(NAME) $(NAME_DYN)

clean-obj:
	@$(MAKE) clean

fclean:
	@$(MAKE) clean-obj
	@$(MAKE) clean-lib
	@$(MAKE) clean-bin

re:
	@$(MAKE) fclean
	@$(MAKE) all

# Aliases
clear: clean
fclear: fclean
flcean: fclean
flcear: fclean

#############################################################################################
#                                                                                           #
#                                           DEBUG                                           #
#                                                                                           #
#############################################################################################
# Debugging print
debug-print:
	@$(MAKE) debug-print-project
	@$(MAKE) debug-print-separator

debug-print-separator:
	@echo ""
	@echo "$(On_Yellow)____________________$(Color_Off)"
	@echo ""

define check_var
	@if [ "$(strip $(1))" = "" ]; then \
		echo "$(Red)No $(2) found$(Color_Off)"; \
	else \
		echo "$(Red)$(2): \n\t$(Blue)$(1)$(Color_Off)"; \
	fi
endef

debug-print-project:
	$(call check_var,$(NAME),"Project")
	$(call check_var,$(SRCS),"SRCS")
	$(call check_var,$(OBJS),"OBJS")
	$(call check_var,$(INCS),"INCS")
	$(call check_var,$(LIBS),"LIBS")

#############################################################################################
#                                                                                           #
#                                         COSMETIC                                          #
#                                                                                           #
#############################################################################################
# Reset
Color_Off=\033[0m       # Text Reset

# Regular Colors
Black=\033[0;30m
Red=\033[0;31m
Green=\033[0;32m
Yellow=\033[0;33m
Blue=\033[0;34m
Purple=\033[0;35m
Cyan=\033[0;36m
White=\033[0;37m

# Background
On_Black=\033[40m
On_Red=\033[41m
On_Green=\033[42m
On_Yellow=\033[43m
On_Blue=\033[44m
On_Purple=\033[45m
On_Cyan=\033[46m
On_White=\033[47m
