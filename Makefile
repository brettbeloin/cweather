CC = clang
CFLAGS = -Wall -Wextra
LDLIBS =

SRC = src
OBJ = obj
BIN = bin
OUT = $(BIN)/cweather

CFLAGS += $(shell pkg-config --cflags gtk+-3.0)
LDLIBS += $(shell pkg-config --libs gtk+-3.0)

FILES   = $(wildcard $(SRC)/*.c)
HEADERS = $(wildcard $(SRC)/*.h)
OBJS    = $(FILES:$(SRC)/%.c=$(OBJ)/%.o)
DEPS    = $(OBJS:.o=.d)

all: $(OUT)

$(OUT): $(OBJS)
	@mkdir -p $(@D)
	$(CC) $^ $(LDLIBS) -o $@

$(OBJ)/%.o: $(SRC)/%.c Makefile
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

run: $(OUT)
	@./$(OUT)

clean:
	@echo "Cleaning Project"
	@rm -rf $(BIN) $(OBJ)

-include $(DEPS)

.PHONY: all run clean
