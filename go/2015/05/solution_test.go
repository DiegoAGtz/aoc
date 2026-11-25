package solutions_2015_05

import "testing"

func TestPartOne(t *testing.T) {
	t.Run("the one from the page", func(t *testing.T) {
		got := PartOne([]string{
			"ugknbfddgicrmopn",
			"aaa",
			"jchzalrnumimnmhp",
			"haegwjzuvuyypxyu",
			"dvszwmarrgswjxmb",
		})
		want := 2
		assertCorrectMessage(t, got, want)
	})
}

func TestPartTwo(t *testing.T) {
	t.Run("the one from the page", func(t *testing.T) {
		got := PartTwo([]string{
			"qjhvhtzxzqqjkmpb",
			"xxyxx",
			"uurcxstgmygtbstg",
			"ieodomkazucvgmuy",
			"jdckfjdtjsszdzhj",
			"dodjadoqyxsuazxt",
			"rurtxgibkeaibofs",
		})
		want := 5
		assertCorrectMessage(t, got, want)
	})
}

func assertCorrectMessage(t testing.TB, got, want any) {
	t.Helper()
	if got != want {
		t.Errorf("got \"%v\" want \"%v\"", got, want)
	}
}
