# -*- MakeFile -*- 

CC = clang
CFLAGS = -Wall -Wextra -Werror -Wconversion -Wpedantic -Wshadow -I/usr/include/gtk-4.0 -I/usr/include/pango-1.0 -I/usr/include/fribidi -I/usr/include/harfbuzz -I/usr/include/gdk-pixbuf-2.0 -I/usr/include/glycin-2 -I/usr/include/cairo -I/usr/include/freetype2 -I/usr/include/libpng16 -I/usr/include/pixman-1 -I/usr/include/graphene-1.0 -I/usr/lib/graphene-1.0/include -mfpmath=sse -msse -msse2 -I/usr/include/glib-2.0 -I/usr/lib/glib-2.0/include -DWITH_GZFILEOP -I/usr/include/libmount -I/usr/include/blkid -I/usr/include/elogind -I/usr/include/sysprof-6 -pthread
LDLIBS =

SRC = src
OBJ = obj
BIN = bin
EXE = $(BIN)/cweather

CFLAGS += $(shell pkg-config --cflags gtk4)
LDLIBS += $(shell pkg-config --libs gtk4)

# Builds are strict by default. "make loose" keeps the warnings but drops -Werror.
ifneq (,$(filter loose,$(MAKECMDGOALS)))
CFLAGS := $(filter-out -Werror,$(CFLAGS))
endif

FILES   = $(wildcard $(SRC)/*.c)
HEADERS = $(wildcard $(SRC)/*.h)
OBJS    = $(FILES:$(SRC)/%.c=$(OBJ)/%.o)
DEPS    = $(OBJS:.o=.d)

all: $(EXE) compile_flags.txt

strict loose: all

run: $(EXE) compile_flags.txt
	@./$(EXE)

$(EXE): $(OBJS)
	@mkdir -p $(@D)
	$(CC) $^ $(LDLIBS) -o $@

$(OBJ)/%.o: $(SRC)/%.c Makefile compile_flags.txt
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

# Checked every time, but only rewritten when the flags change, so switching
# between strict and loose recompiles everything.
compile_flags.txt: FORCE
	@printf "%s\n" $(CFLAGS) | cmp -s - $@ || printf "%s\n" $(CFLAGS) > $@

FORCE:

clean:
	@echo "Cleaning Project"
	@rm -rf $(BIN) $(OBJ) compile_flags.txt

-include $(DEPS)

.PHONY: all strict loose run clean FORCE
