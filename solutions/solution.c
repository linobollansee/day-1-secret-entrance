#include <stdio.h>
#include <string.h>

int main() {
    int position = 50;
    int count = 0;
    char line[10];
    
    FILE *file = fopen("../data/input.txt", "r");
    
    while (fgets(line, sizeof(line), file)) {
        char direction = line[0];
        int distance;
        sscanf(line + 1, "%d", &distance);
        
        if (direction == 'L') {
            position = (position - distance + 100) % 100;
        } else {
            position = (position + distance) % 100;
        }
        
        if (position == 0) {
            count++;
        }
    }
    
    fclose(file);
    printf("%d\n", count);
    
    return 0;
}
