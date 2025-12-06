#include <stdio.h>
#include <stdlib.h>

int main() {
    FILE *fp = fopen("Puzzle1_C/input.txt", "r");
    if (!fp) {
        printf("Cannot open input.txt\n");
        return 1;
    }

    char buffer[1024];
    while (fgets(buffer, sizeof(buffer), fp)) {
        // Process each line here
    }

    fclose(fp);
    return 0;
}
