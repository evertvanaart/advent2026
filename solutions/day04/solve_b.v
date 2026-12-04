module day04

import utils

// We reuse the exact same solution of the first part, since it's fast enough:
// even without major optimizations or parallel processing, it runs in ~3ms.

pub fn solve_b(lines []string, _ string) utils.Solution {
	return solve_line(lines.join(''))
}
