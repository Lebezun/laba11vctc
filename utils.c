#include <stdio.h>
#include <string.h>
#include "utils.h"

void print_separator(void) {
    printf("------------------------------------\n");
}

void string_concat(const char *str1, const char *str2, const char *str3, char *result) {
    if (result == NULL) return;
    
    strcpy(result, str1);
    strcat(result, str2);
    strcat(result, str3);
}
