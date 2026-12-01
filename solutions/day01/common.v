module day01

// Entry of the top three, consisting of ID and count.

struct TopEntry {
	id    int
	count int
}

// Top three structure, containing the three highest (for part A) or
// lowest (for part B) counts encountered so far. The threshold index
// and count refer to the lowest entry in the top three (i.e., the
// entry at #3), and are used to quickly discard new entries.

struct TopThree {
	comparator fn (int, int) bool @[required]

	mut     threshold_count int
	mut     threshold_index int
	mut     entries         [3]TopEntry = [
		TopEntry{-1, 0},
		TopEntry{-1, 0},
		TopEntry{-1, 0},
	]
}

// Return true if the input value is over the threshold value of the
// top three, i.e. higher than the lowest top three value for part A
// and lower than the lowest top three value for part B.

fn (top_three TopThree) is_over_threshold(count int) bool {
	return top_three.comparator(count, top_three.threshold_count)
}

// Return the product of the three IDs in the top three.

fn (top_three TopThree) get_id_product() int {
	return top_three.entries[0].id * top_three.entries[1].id * top_three.entries[2].id
}

// Update the index and count of the threshold value, i.e. the minimum
// value (according to the comparator) in the current top three list.

fn (mut top_three TopThree) update_threshold() {
	mut new_threshold_count := top_three.entries[0].count
	mut new_threshold_index := 0

	for index in 1 .. 3 {
		if top_three.comparator(new_threshold_count, top_three.entries[index].count) {
			new_threshold_count = top_three.entries[index].count
			new_threshold_index = index
		}
	}

	top_three.threshold_count = new_threshold_count
	top_three.threshold_index = new_threshold_index
}

// Update the top three based on a new ID and count.

fn (mut top_three TopThree) update(id int, count int) {
	// Reject entries below or equal to the threshold value.
	if !top_three.is_over_threshold(count) {
		return
	}

	// Replace the current threshold entry and update the threshold.
	new_entry := TopEntry{id, count}
	top_three.entries[top_three.threshold_index] = new_entry
	top_three.update_threshold()
}

// Update the top three for all entries in the count map.

fn find_top_three(counts map[int]int, factory fn () TopThree) int {
	mut top_three := factory()

	for id, count in counts {
		top_three.update(id, count)
	}

	return top_three.get_id_product()
}

// Create and populate the count map.

fn calculate_counts(lines []string) map[int]int {
	mut counts := map[int]int{}

	for line in lines {
		id := line.int()
		counts[id] = counts[id] or { 0 } + 1
	}

	return counts
}
