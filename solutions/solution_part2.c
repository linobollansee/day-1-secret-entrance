/*
 * Day 1: Secret Entrance - Part Two
 * Counts how many times the dial points at 0 during rotations (method 0x434C49434B).
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/**
 * Result structure to hold position and zero count
 */
typedef struct {
    int position;
    int zero_count;
} RotationResult;

/**
 * Count how many times the dial points at 0 during a rotation.
 * 
 * @param position Current dial position (0-99)
 * @param direction 'L' for left or 'R' for right
 * @param distance Number of clicks to rotate
 * @return RotationResult with new position and zero count
 */
RotationResult count_zero_crossings(int position, char direction, int distance) {
    RotationResult result;
    result.zero_count = 0;
    
    if (direction == 'L') {
        // Rotating left (decreasing numbers)
        for (int i = 0; i < distance; i++) {
            position = (position - 1 + 100) % 100;
            if (position == 0) {
                result.zero_count++;
            }
        }
    } else { // direction == 'R'
        // Rotating right (increasing numbers)
        for (int i = 0; i < distance; i++) {
            position = (position + 1) % 100;
            if (position == 0) {
                result.zero_count++;
            }
        }
    }
    
    result.position = position;
    return result;
}

/**
 * Solve part 2 of the secret entrance puzzle.
 * 
 * @param filename Path to input file
 * @return The password (total zero count), or -1 on error
 */
int solve_part2(const char *filename) {
    FILE *file = fopen(filename, "r");
    if (!file) {
        perror("Error opening file");
        return -1;
    }
    
    int position = 50; // Starting position
    int total_zeros = 0;
    char line[256];
    
    while (fgets(line, sizeof(line), file)) {
        // Remove newline
        line[strcspn(line, "\r\n")] = 0;
        
        if (strlen(line) == 0) {
            continue;
        }
        
        char direction = line[0];
        int distance = atoi(line + 1);
        
        RotationResult result = count_zero_crossings(position, direction, distance);
        position = result.position;
        total_zeros += result.zero_count;
    }
    
    fclose(file);
    return total_zeros;
}

int main() {
    int result = solve_part2("../data/input.txt");
    if (result >= 0) {
        printf("Password (Part 2): %d\n", result);
        return 0;
    } else {
        return 1;
    }
}
