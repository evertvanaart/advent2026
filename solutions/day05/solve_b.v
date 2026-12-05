module day05

import utils

// Almost exactly the same as the first part, with two changes:
//
// - Instead of taking exactly three steps, we keep stepping until the array
//   of input values is empty, indicating that no new values were encountered.
// - We now reject output values if they are 10,000 or higher.
//
// As an optimization, I also changed all_values from a map to a fixed size
// array of 10,000 values, since array indexing is usually faster than map
// indexing. This reduced the runtime from around 2.9ms to around 2.1ms.

pub fn solve_b(lines []string, _ string) utils.Solution {
	buttons := lines[0].split(' ').map(parse_button(it))

	mut all_values := [10000]u8{}
	mut input_values := []int{}

	all_values[0] = 1
	input_values << 0

	for input_values.len > 0 {
		mut output_values := []int{}

		for input_value in input_values {
			for button in buttons {
				output_value := button.apply(input_value)

				if output_value < 10000 && all_values[output_value] == 0 {
					all_values[output_value] = 1
					output_values << output_value
				}
			}
		}

		input_values = output_values.clone()
	}

	mut sum := 0
	for value in 0 .. 10000 {
		if all_values[value] == 1 {
			sum += value
		}
	}

	return sum
}
