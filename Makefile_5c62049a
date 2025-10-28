# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
LDFLAGS = 
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)
TARGET = main

# Default target
all: build

# Build target
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET) $(LDFLAGS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test: build
	@echo "Running tests..."
	# Add your test commands here, for example:
	# ./test_runner
	# Or run the built executable with test inputs
	# ./$(TARGET) < test_input.txt
	@echo "Tests completed!"

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)
	@echo "Clean completed!"

# Additional clean target that removes more files
distclean: clean
	rm -f *~ *.bak
	@echo "Distclean completed!"

.PHONY: all build test clean distclean