# ============================================================================
# Makefile for System Programming Lab Assignment 8
# Compiles a program from three source files with various build targets
# ============================================================================

# Compiler and compilation flags
CC = gcc
CFLAGS = -Wall -Wextra -O2
CFLAGS_DEBUG = -Wall -Wextra -g -O0
LIBS = -lm

# Project structure
TARGET = program
SOURCES = main.c utils.c math_utils.c
HEADERS = utils.h math_utils.h
OBJECTS = main.o utils.o math_utils.o
OUTPUT_DIR = bin
INSTALL_DIR = /usr/local/bin

# ============================================================================
# DEFAULT TARGETS
# ============================================================================

.PHONY: all clean install uninstall debug help

all: $(TARGET)

# ============================================================================
# COMPILATION RULES
# ============================================================================

# Link object files to create executable
$(TARGET): $(OBJECTS)
	@echo "Linking $@..."
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJECTS) $(LIBS)
	@echo "Build complete: $(TARGET)"

# Compile main.c
main.o: main.c $(HEADERS)
	@echo "Compiling main.c..."
	$(CC) $(CFLAGS) -c main.c

# Compile utils.c
utils.o: utils.c utils.h
	@echo "Compiling utils.c..."
	$(CC) $(CFLAGS) -c utils.c

# Compile math_utils.c
math_utils.o: math_utils.c math_utils.h
	@echo "Compiling math_utils.c..."
	$(CC) $(CFLAGS) -c math_utils.c

# ============================================================================
# SPECIAL TARGETS
# ============================================================================

# Debug build with debugging symbols
debug: clean
	@echo "Building debug version..."
	$(CC) $(CFLAGS_DEBUG) -o $(TARGET)_debug $(SOURCES) $(LIBS)
	@echo "Debug build complete: $(TARGET)_debug"

# Clean intermediate files
clean:
	@echo "Cleaning intermediate files..."
	@del /Q *.o 2>nul || echo No object files to remove
	@del /Q $(TARGET) 2>nul || echo No executable to remove
	@del /Q $(TARGET)_debug 2>nul || echo No debug executable to remove
	@echo "Clean complete"

# Install target - copies executable to install directory
install: $(TARGET)
	@echo "Installing $(TARGET) to $(INSTALL_DIR)..."
	@if not exist $(INSTALL_DIR) mkdir $(INSTALL_DIR)
	@copy $(TARGET) $(INSTALL_DIR)\$(TARGET) >nul
	@echo "Installation complete"

# Uninstall target - removes installed executable
uninstall:
	@echo "Removing $(TARGET) from $(INSTALL_DIR)..."
	@del /Q $(INSTALL_DIR)\$(TARGET) 2>nul || echo File not found
	@echo "Uninstall complete"

# Help target - displays available targets
help:
	@echo.
	@echo ============================================================================
	@echo Makefile for System Programming Lab Assignment 8
	@echo ============================================================================
	@echo Available targets:
	@echo.
	@echo   all         - Build the main executable (default target^)
	@echo   debug       - Build with debugging symbols and no optimization
	@echo   clean       - Remove intermediate files and executables
	@echo   install     - Copy executable to installation directory
	@echo   uninstall   - Remove executable from installation directory
	@echo   help        - Display this help message
	@echo   run         - Build and run the program
	@echo.
	@echo Available variables:
	@echo   CC          - C Compiler ^(default: gcc^)
	@echo   CFLAGS      - Compilation flags ^(default: -Wall -Wextra -O2^)
	@echo   LIBS        - Libraries to link ^(default: -lm^)
	@echo.
	@echo Example usage:
	@echo   make                          # Build normally
	@echo   make debug                    # Build with debugging info
	@echo   make clean                    # Clean build files
	@echo   make run                      # Build and run
	@echo   make CC=clang CFLAGS="-g"     # Build with custom settings
	@echo.

# Run the program
run: $(TARGET)
	@echo Running $(TARGET)...
	@echo.
	@.\$(TARGET)
	@echo.

# ============================================================================
# INFORMATION TARGET
# ============================================================================

info:
	@echo.
	@echo Project Information:
	@echo   Target:      $(TARGET)
	@echo   Compiler:    $(CC)
	@echo   Flags:       $(CFLAGS)
	@echo   Debug Flags: $(CFLAGS_DEBUG)
	@echo   Libraries:   $(LIBS)
	@echo   Sources:     $(SOURCES)
	@echo   Headers:     $(HEADERS)
	@echo   Objects:     $(OBJECTS)
	@echo.
