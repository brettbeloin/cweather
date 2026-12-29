# -*- MakeFile -*- 

CC = clang
VERSION = -std=c17
CFLAGS = -g -Wall -Wextra -Wpedantic -Wshadow
STRICT = -Werror -Wconversion -Wmissing-prototypes -Wformat=2 -Wconditional-uninitialized -Wcast-qual
SANITIZE = -fsanitize=address,undefined -fno-omit-frame-pointer
LDFLAGS =
LDLIBS =

SRC = src
OBJ = obj
BIN = bin
EXE = $(BIN)/cweather

CFLAGS += $(shell pkg-config --cflags gtk4)
LDLIBS += $(shell pkg-config --libs gtk4)

# Builds are strict by default. "make loose" leaves out the STRICT flags.
ifeq (,$(filter loose,$(MAKECMDGOALS)))
CFLAGS += $(STRICT)
endif

# "make debug" adds runtime memory checks. It can be combined with loose or run.
ifneq (,$(filter debug,$(MAKECMDGOALS)))
CFLAGS += $(SANITIZE)
LDFLAGS += $(SANITIZE)
endif

FILES   = $(wildcard $(SRC)/*.c)
HEADERS = $(wildcard $(SRC)/*.h)
OBJS    = $(FILES:$(SRC)/%.c=$(OBJ)/%.o)
DEPS    = $(OBJS:.o=.d)

strict loose debug: all

all: $(EXE) compile_flags.txt

run: $(EXE) compile_flags.txt
	@./$(EXE)

$(EXE): $(OBJS)
	@mkdir -p $(@D)
	$(CC) $(VERSION) $(LDFLAGS) $^ $(LDLIBS) -o $@

$(OBJ)/%.o: $(SRC)/%.c Makefile compile_flags.txt
	@mkdir -p $(@D)
	$(CC) $(VERSION) $(CFLAGS) -MMD -MP -c $< -o $@

# Checked every time, but only rewritten when the flags change, so switching
# between strict, loose and debug recompiles everything.
compile_flags.txt: FORCE
	@printf "%s\n" $(VERSION) $(CFLAGS) | cmp -s - $@ || printf "%s\n" $(VERSION) $(CFLAGS) > $@

FORCE:

# Static analysis only: finds bugs such as uninitialized values without building.
analyze:
	$(CC) --analyze --analyzer-output text -Xclang -analyzer-werror $(VERSION) $(CFLAGS) $(FILES)

clean:
	@echo "Cleaning Project"
	@rm -rf $(BIN) $(OBJ) compile_flags.txt

-include $(DEPS)

.PHONY: all strict loose debug run analyze clean FORCE
