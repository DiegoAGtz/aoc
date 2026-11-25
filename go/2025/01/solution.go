package main

import (
	"bufio"
	"fmt"
	"os"
	"strconv"
)

func check(e error) {
	if e != nil {
		panic(e)
	}
}

func readInput(path string) []string {
	f, err := os.Open(path)
	check(err)
	defer f.Close()

	scanner := bufio.NewScanner(f)
	content := []string{}
	for scanner.Scan() {
		content = append(content, scanner.Text())
	}
	return content
}

func partOne(rotations []string) int {
	dial := 50
	zeroes := 0
	for _, rotation := range(rotations) {
		steps, _ := strconv.Atoi(rotation[1:])

		if rotation[0] == 'L' {
			steps *= -1
		}
		dial += steps
		dial %= 100

		if dial == 0 {
			zeroes++
		}
	}
	return zeroes
}

func partTwo(rotations []string) int {
	dial := 50
	zeroes := 0
	for _, rotation := range(rotations) {
		starting_position := dial
		steps, _ := strconv.Atoi(rotation[1:])

		if rotation[0] == 'L' {
			steps *= -1
		}
		dial += steps
		quotient := int(dial/100)
		dial %= 100
		zeroes += abs(quotient)

		if rotation[0] == 'L' && dial == 0 {
			zeroes++
		} else if rotation[0] == 'L' && starting_position == 0 {
			zeroes -= 1
		}
	}
	return zeroes
}

func abs(a int) int {
	if a < 0 {
		return -a
	}
	return a
}

func main() {
	input := readInput("input.txt")
	fmt.Println("Part one:", partOne(input))
	fmt.Println("Part two:", partTwo(input))
}
