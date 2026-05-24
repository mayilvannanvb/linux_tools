CC = gcc

SRC_DIR = src
BUILD_DIR = build
BIN_DIR = bin
INCLUDE = -Iinclude

CFLAGS = -Wall -Wextra $(INCLUDE) -MMD -MP

MODE ?= debug

ifeq ($(MODE),debug)
CFLAGS += -g -DDEBUG
else ifeq ($(MODE),release)
CFLAGS += -O2 -DNDEBUG
endif

SRC = $(wildcard $(SRC_DIR)/*.c)

COMMON_SRC = $(filter-out $(SRC_DIR)/myls.c $(SRC_DIR)/mycat.c $(SRC_DIR)/mycp.c,$(SRC))

COMMON_OBJ = $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(COMMON_SRC))

TARGETS = \
$(BIN_DIR)/myls \
$(BIN_DIR)/mycat \
$(BIN_DIR)/mycp

.PHONY: all clean debug release install uninstall package

all: $(TARGETS)

$(BIN_DIR)/myls: $(BUILD_DIR)/myls.o $(COMMON_OBJ)
	$(CC) $^ -o $@

$(BIN_DIR)/mycat: $(BUILD_DIR)/mycat.o $(COMMON_OBJ)
	$(CC) $^ -o $@

$(BIN_DIR)/mycp: $(BUILD_DIR)/mycp.o $(COMMON_OBJ)
	$(CC) $^ -o $@

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	$(CC) $(CFLAGS) -c $< -o $@

debug:
	$(MAKE) clean
	$(MAKE) MODE=debug

release:
	$(MAKE) clean
	$(MAKE) MODE=release

install: all
	mkdir -p $(BIN_DIR)/installed
	cp $(TARGETS) $(BIN_DIR)/installed/

uninstall:
	rm -rf $(BIN_DIR)/installed

package:
	tar -czf linux_tools.tar.gz Makefile include src

clean:
	rm -f $(BUILD_DIR)/*.o $(BUILD_DIR)/*.d $(BIN_DIR)/myls $(BIN_DIR)/mycat $(BIN_DIR)/mycp linux_tools.tar.gz

-include $(BUILD_DIR)/*.d
