# Makefile for C++ project

# Compiler
CXX = g++
# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g
# Target name
TARGET = main
# Source files
SOURCES = $(wildcard *.cpp)
# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
all: build

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJECTS)

# Compile source files to object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (placeholder - customize as needed)
test:
	@echo "Running tests..."
	# Add your test commands here, for example:
	# ./run_tests
	# Or use a testing framework like Google Test
	@echo "Tests completed."

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)
	@echo "Build artifacts cleaned."

# Phony targets
.PHONY: all build test clean