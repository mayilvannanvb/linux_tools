#include <stdio.h>
#include "utils.h"

int main(int argc, char *argv[]) {

    FILE *src;
    FILE *dest;

    char ch;

    if (argc != 3) {
        print_error("Usage: ./mycp source destination");
        return 1;
    }

    src = fopen(argv[1], "r");

    if (src == NULL) {
        print_error("Cannot open source file");
        return 1;
    }

    dest = fopen(argv[2], "w");

    if (dest == NULL) {
        print_error("Cannot open destination file");
        fclose(src);
        return 1;
    }

    while ((ch = fgetc(src)) != EOF) {

        fputc(ch, dest);
    }

    fclose(src);
    fclose(dest);

    return 0;
}
