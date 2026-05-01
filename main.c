#include <stdio.h>
#include "utils.h"
#include "math_utils.h"

int main() {
    printf("=== Makefile Lab Assignment ===\n\n");
    
    // Using utils functions
    printf("String operations:\n");
    print_separator();
    char buffer[100];
    string_concat("Hello", " ", "World", buffer);
    printf("Concatenated: %s\n\n", buffer);
    
    // Using math utilities
    printf("Math operations:\n");
    print_separator();
    int a = 15;
    int b = 7;
    printf("Numbers: a = %d, b = %d\n", a, b);
    printf("Sum: %d\n", add(a, b));
    printf("Difference: %d\n", subtract(a, b));
    printf("Product: %d\n", multiply(a, b));
    if (b != 0) {
        printf("Division: %d\n", divide(a, b));
    }
    printf("Max: %d\n", max(a, b));
    printf("Min: %d\n\n", min(a, b));
    
    printf("Program completed successfully!\n");
    return 0;
}
