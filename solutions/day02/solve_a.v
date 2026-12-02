module day02

import utils

// Actually creating and searching through a string of repeating 'roygbv'
// blocks would be very inefficient. Instead, we convert the current waypoint
// character to an integer between zero and five, where r = 0, o = 1, and so
// on. This gives us the next index (next); comparing it to the current
// index (curr) allows us to determine the step count:
//
// - if next > curr, the next waypoint is in the same roygbv block, and
//   the number of steps to this waypoint is equal to next - curr.
// - if next < curr, the next waypoint is in the next roygbv block, and
//   the number of steps is equal to next - curr + 6.
// - if next == curr, we skip an entire block, so exactly six steps.
//
// This runs in around 10us with minimal memory usage.

pub fn solve_a(lines []string, _ string) utils.Solution {
    waypoints := lines[0]
    mut current_index := 0
    mut steps := 0

    for waypoint_rune in waypoints.runes_iterator() {
        next_index := rune_to_index[waypoint_rune]

        steps += match true {
            next_index > current_index { next_index - current_index }
            next_index < current_index { next_index - current_index + 6 }
            else { 6 }
        }

        current_index = next_index
    }

    return steps
}
