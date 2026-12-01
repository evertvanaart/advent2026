module day01

import utils

// We first create a count map, containing the number of occurrences for
// each ID. We could then sort the entries in this map and take the IDs
// of the three entries with the highest counts, but since we are only
// interested in the top three, this is somewhat overkill.
//
// Instead, we iterate through all entries in the count map, and keep
// track of the current top three. The top three structure consists of
// the IDs and counts of the three highest entries encountered so far,
// and also tracks the count and index of the threshold entry, i.e.
// the entry at #3 in the current top three. We can quickly discard
// count map entries if their count is below that of the threshold
// entry; otherwise, we replace the threshold entry, and find the
// new threshold count and index. This means we have a linear scan
// over all lines (N) to populate the count map, followed by a scan
// over all unique IDs (which in the worst case is also N) to track
// the top three items, resulting in a time complexity of O(N).
//
// This will not work if there are multiple IDs tied for third place,
// but we can assume that this won't happen based on the question.

fn TopThree.highest() TopThree {
	return TopThree{
		comparator:      fn (a int, b int) bool { return a > b }
		threshold_count: 0
		threshold_index: 0
		entries:         [
			TopEntry{-1, 0},
			TopEntry{-1, 0},
			TopEntry{-1, 0},
		]
	}
}

pub fn solve_a(lines []string, _ string) utils.Solution {
	counts := calculate_counts(lines)
	product := find_top_three(counts, TopThree.highest)
	return product
}
