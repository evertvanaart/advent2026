module day01

import utils

// I spent some time rewriting the solution of part A to make it more
// generic, allowing us to reuse the top three structure for finding
// the bottom three. Specifically, the TopThree struct now contains
// a comparator function, which is (a > b) for part A and (a < b)
// for part B; in addition, we change the initial threshold count
// value from zero to max_int. These two simple changes allow us to
// reuse the code of the first part, except for the factory function
// for the initial TopThree object. Since the logic is the identical,
// the runtime is also the same, at around 0.1 ms.

fn TopThree.lowest() TopThree {
	return TopThree{
		comparator:      fn (a int, b int) bool { return a < b }
		threshold_count: max_int
		threshold_index: 0
		entries:         [
			TopEntry{-1, max_int},
			TopEntry{-1, max_int},
			TopEntry{-1, max_int},
		]
	}
}

pub fn solve_b(lines []string, _ string) utils.Solution {
	counts := calculate_counts(lines)
	product := find_top_three(counts, TopThree.lowest)
	return product
}
