package main

import (
	"bufio"
	"fmt"
	"os"
	"strconv"
)

func main() {
	position := 50
	count := 0

	file, _ := os.Open("../data/input.txt")
	defer file.Close()

	scanner := bufio.NewScanner(file)
	for scanner.Scan() {
		line := scanner.Text()
		direction := line[0]
		distance, _ := strconv.Atoi(line[1:])

		if direction == 'L' {
			position = (position - distance + 100) % 100
		} else {
			position = (position + distance) % 100
		}

		if position == 0 {
			count++
		}
	}

	fmt.Println(count)
}
