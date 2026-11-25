package solutions_2015_05

import (
	"bufio"
	"os"
)

func ReadInput(path string) []string {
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

func PartOne(input []string) int {
	vowelsMap := map[byte]struct{}{
		'a': {},
		'e': {},
		'i': {},
		'o': {},
		'u': {},
	}
	excludedMap := map[string]struct{}{
		"ab": {},
		"cd": {},
		"pq": {},
		"xy": {},
	}

	niceCount := 0

	for _, str := range input {
		vowelsCount := 0
		hasDouble := false
		hasExcludedStrings := false

		n := len(str)

		for i := range n {
			if _, ok := vowelsMap[str[i]]; ok {
				vowelsCount++
			}
			if i > 0 {
				if str[i-1] == str[i] {
					hasDouble = true
				}
				if _, ok := excludedMap[string([]byte{str[i-1], str[i]})]; ok {
					hasExcludedStrings = true
					break
				}
			}
		}

		if vowelsCount >= 3 && hasDouble && !hasExcludedStrings {
			niceCount++
		}
	}

	return niceCount
}

func PartTwo(input []string) int {
	niceCount := 0

	for _, str := range input {
		n := len(str)
		if n < 3 {
			continue
		}

		frequencyMap := make(map[string]int)
		hasPair := false
		hasRepeated := false

		for i := 1; i < n; i++ {
			if i > 1 {
				if str[i-2] == str[i] && str[i-1] != str[i] {
					hasRepeated = true
				}
			}

			if !hasPair {
				pair := string([]byte{str[i-1], str[i]})
				if v, ok := frequencyMap[pair]; ok {
					if i - 1 > v {
						hasPair = true
					}
				} else {
					frequencyMap[pair] = i
				}
			}
		}

		if hasRepeated  && hasPair {
			niceCount++
		}
	}

	return niceCount
}

func check(e error) {
	if e != nil {
		panic(e)
	}
}
