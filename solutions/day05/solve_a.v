module day05

import arrays
import utils

// We first parse the buttons by splitting the input by spaces, removing the
// square brackets, and determining the type of button based on its contents;
// the result is a list of objects that all implement the Button interface,
// with an apply() function that applies the button's effect.
//
// Next, we compute all possible values in three steps. In each step, we have
// an array of input values (just zero in the first step), and for each input
// value we apply all possible buttons. If the resulting output value has not
// been encountered before (which is tracked using the all_values set), we add
// it to a list of output values, and these output values become the input of
// the next step. Finally, we sum up all the values in the all_values set.
//
// Note, V does have a Set object in the datatypes module, but behind the
// screens it's just a map to dummy u8 values. Since the Set type is harder
// to work with than the regular map (it doesn't support the 'in' syntax,
// for example), I've opted to just use the dummy map approach directly.

pub fn solve_a(lines []string, _ string) utils.Solution {
	buttons := lines[0].split(' ').map(parse_button(it))

	mut all_values := map[int]u8{}
	mut input_values := []int{}

	all_values[0] = 1
	input_values << 0

	for _ in 0 .. 3 {
		mut output_values := []int{}

		for input_value in input_values {
			for button in buttons {
				output_value := button.apply(input_value)

				if output_value !in all_values {
					all_values[output_value] = 1
					output_values << output_value
				}
			}
		}

		input_values = output_values.clone()
	}

	return arrays.fold(all_values.keys(), 0, |a, b| a + b)
}
