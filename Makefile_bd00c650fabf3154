# Makefile for compilation and cleanup

# Compiler and flags
CC = gcc
CFLAGS = -Wall -g
TARGET = program
SOURCES = $(wildcard *.c)
OBJECTS = $(SOURCES:.c=.o)

# Default target
all: $(TARGET)

# Compilation target
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Compile source files to object files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target - removes object files and executable
clean:
	rm -f $(OBJECTS) $(TARGET)

# Very clean - removes everything including dependencies
clean-all: clean
	rm -f *.d

# Phony targets
.PHONY: all clean clean-all