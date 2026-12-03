#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdbool.h>

long size;

long cToI(long x, long y) {
    return x + (y*size);
}

int main(void)
{
    bool pointerInit = false;
    bool* trees;

    char *line = NULL;
    size_t len = 0;
    ssize_t read;
    int lineIndex = 0;
    FILE* fptr = fopen("data.txt", "r");
    while ((read = getline(&line, &len, fptr)) != -1) {
        if (!pointerInit) {
            pointerInit = true;
            size = read - 1;
            trees = (bool*)calloc(size*size, sizeof(bool));
        }
        if (read <= 1) {
            break;
        }
        for (long i = 0; i < read; i++) {
            trees[cToI(i, lineIndex)] = line[i] == '#';
        }
        lineIndex++;
    };
    free(line);

    long count = 0;

    for (long x = 0; x < size - 1; x++) {
        for (long y = 0; y < size - 1; y++) {
            long topLeft = cToI(x, y);
            if (!trees[topLeft]) {
                continue;
            }
            for (long length = 1; length < size - x && length < size - y; length++) {
                for (long perp = 0; length + perp < size - y && x >= perp; perp++) {
                    long topRight = cToI(x + length, y + perp);
                    if (!trees[topRight])
                    {
                        continue;
                    }
                    long bottomRight = cToI(x + length - perp, y + length + perp);
                    if (!trees[bottomRight])
                    {
                        continue;
                    }
                    long bottomLeft = cToI(x - perp, y + length);
                    if (!trees[bottomLeft])
                    {
                        continue;
                    }
                    count++;
                }
            }
        }
    }
    printf("%ld\n", count);
    return 0;
}
