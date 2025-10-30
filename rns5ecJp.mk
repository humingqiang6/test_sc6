# Makefile for C++ project
# Target name
TARGET = myapp

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Source files directory
SRCDIR = src

# Source files
SOURCES = $(wildcard $(SRCDIR)/*.cpp)

# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Test directory
TESTDIR = test

# Build target
build: $(TARGET)

# Link object files to create executable
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile source files to object files
$(SRCDIR)/%.o: $(SRCDIR)/%.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test: build
	@echo "Running tests..."
	@if [ -d "$(TESTDIR)" ] && [ -f "$(TESTDIR)/test_runner" ]; then \
		./$(TESTDIR)/test_runner; \
	else \
		echo "No test runner found. Compiling and running test files..."; \
		for test_file in $(TESTDIR)/*.cpp; do \
			if [ -f "$$test_file" ]; then \
				echo "Running test: $$test_file"; \
				$(CXX) $(CXXFLAGS) $$test_file -o test_temp && ./test_temp; \
				rm -f test_temp; \
			fi \
		done \
	fi

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)
	@echo "Cleaned build files"

# Phony targets
.PHONY: build test clean