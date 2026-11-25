package main

import (
	"fmt"

	solutions_2015_05 "github.com/diegoagtz/aoc/2015/05"
)

func main() {
	fmt.Println("Hello world")
	input := solutions_2015_05.ReadInput("input5.txt")
	partOne := solutions_2015_05.PartOne(input)
	fmt.Println("Solution part one:", partOne)

	partTwo := solutions_2015_05.PartTwo(input)
	fmt.Println("Solution part two:", partTwo)
}
