module day04

import utils

// A straightforward solution in which we simply try every possible length
// between one and the line length. For every length, we create an array
// of assigned colors with the current target length, initially all set
// to '?'. We then iterate through the colors, and for each non-? color
// check whether the current color matches the assigned one (using modulo
// by length to get the assigned color index). If no color has been assigned
// yet, we set the assigned color to the current color and move on; otherwise,
// we check whether the current color is equal to the assigned color, and
// return false otherwise. We return the first length for which there are
// no incompatible colors, or the total line length if all lengths fail.
//
// Since the input contains a lot of duplicate lines (e.g. '??' appears more
// than 200 times), I figured I could speed this up using memoization, i.e.
// store the result of previous lines to skip redundant calculations, but
// this was actually slightly slower than just solving all duplicate lines.
// The duplicate lines are mostly very short, so simply re-solving them is
// likely faster than the map indexing operations required for memoization.

pub fn solve_a(lines []string, _ string) utils.Solution {
	mut total := 0

	for line in lines {
		total += solve_line(line)
	}

	return total
}
