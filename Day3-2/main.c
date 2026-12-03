#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdbool.h>

const long SIZE = 1024;

int main(void)
{
    bool* trees = (bool*)malloc(SIZE*SIZE*sizeof(bool));
    if (trees == NULL) {
        return 1;
    }

    char *line = NULL;
    size_t len = 0;
    ssize_t read;
    int lineIndex = 0;
    while ((read = getline(&line, &len, stdin)) != -1) {
        if (read <= 1) {
            break;
        }
        for (long i = 0; i < read; i++) {
            trees[(lineIndex*SIZE) + i] = line[i] == '#';
        }
        lineIndex++;
    };
    free(line);
    return 0;
}
