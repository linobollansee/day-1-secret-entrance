package main

import (
	"bufio"
	"fmt"
	"os"
	"strconv"
)

// countZeroCrossings counts how many times the dial points at 0 during a rotation
func countZeroCrossings(position int, direction rune, distance int) (int, int) {
	zeroCount := 0

	if direction == 'L' {
		// Rotating left (decreasing numbers)
		for i := 0; i < distance; i++ {
			position = (position - 1 + 100) % 100
			if position == 0 {
				zeroCount++
			}
		}
	} else { // direction == 'R'
		// Rotating right (increasing numbers)
		for i := 0; i < distance; i++ {
			position = (position + 1) % 100
			if position == 0 {
				zeroCount++
			}
		}
	}

	return position, zeroCount
}

// solvePart2 solves part 2 of the secret entrance puzzle
func solvePart2(filename string) (int, error) {
	file, err := os.Open(filename)
	if err != nil {
		return 0, err
	}
	defer file.Close()

	position := 50 // Starting position
	totalZeros := 0

	scanner := bufio.NewScanner(file)
	for scanner.Scan() {
		line := scanner.Text()
		if len(line) == 0 {
			continue
		}

		direction := rune(line[0])
		distance, err := strconv.Atoi(line[1:])
		if err != nil {
			return 0, err
		}

		var zeros int
		position, zeros = countZeroCrossings(position, direction, distance)
		totalZeros += zeros
	}

	if err := scanner.Err(); err != nil {
		return 0, err
	}

	return totalZeros, nil
}

func main() {
	result, err := solvePart2("../data/input.txt")
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error: %v\n", err)
		os.Exit(1)
	}
	fmt.Printf("Password (Part 2): %d\n", result)
}
