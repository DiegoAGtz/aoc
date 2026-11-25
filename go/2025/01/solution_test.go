package main

import (
	"testing"
)


func TestPartOne(t *testing.T) {
	input := readInput("example1.txt")
	t.Run("With input", func(t *testing.T) {
		got := partOne(input)
		want := 3
		assertCorrectMessage(t, got, want)
	})
}

func TestPartTwo(t *testing.T) {
	input := readInput("example1.txt")
	t.Run("With input", func(t *testing.T) {
		got := partTwo(input)
		want := 6
		assertCorrectMessage(t, got, want)
	})
	input = readInput("example2.txt")
	t.Run("With input2", func(t *testing.T) {
		got := partTwo(input)
		want := 6
		assertCorrectMessage(t, got, want)
	})
	input = readInput("example3.txt")
	t.Run("With input3", func(t *testing.T) {
		got := partTwo(input)
		want := 4
		assertCorrectMessage(t, got, want)
	})
}

func assertCorrectMessage(t testing.TB, got, want any) {
	t.Helper()
	if got != want {
		t.Errorf("got \"%v\" want \"%v\"", got, want)
	}
}
