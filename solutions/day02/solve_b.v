module day02

import utils

// The description of the problem pretty much already spells out the solution:
// first we exhaust all red waypoints (each adding six steps), then we iterate
// from right to left through the colors: next we exhaust all violet waypoints,
// then all blue ones, and so on. The number of steps to the first waypoint of
// a new color depends on the distance between the current color and the next
// one, which we calculate using the same method as in part A. After the first
// waypoint of a new color, each next waypoint of that color adds another six
// steps, so the total step count for a color can be calculated as:
//
//   distance from previous color + 6 * (number of waypoints - 1)
//
// We first count the number of occurrences of each waypoint (i.e., the letter
// counts), then initialize the step count to the number of red waypoints times
// six. We then traverse the remaining five colors from right to left; if the
// number of waypoints of a color is larger than zero, we increment the step
// count using the equation above. The check wether the waypoint count of a
// color is non-zero isn't strictly needed for the real input since it does
// contain all colors, but some of the sample inputs do not.

const traversal_order = [5, 4, 3, 2, 1]

pub fn solve_b(lines []string, _ string) utils.Solution {
    waypoints := lines[0]
    mut counts := [6]int{}

    for waypoint_rune in waypoints.runes_iterator() {
        index := rune_to_index[waypoint_rune]
        counts[index] += 1
    }

    mut steps := 6 * counts[0]
    mut current_index := 0

    for next_index in traversal_order {
        if counts[next_index] > 0 {
            distance := match true {
                next_index > current_index { next_index - current_index }
                else { next_index - current_index + 6 }
            }

            steps += distance + 6 * (counts[next_index] - 1)
            current_index = next_index
        }
    }

    return steps
}
