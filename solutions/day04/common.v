module day04

const any_color = u8(`?`)

fn try_length(line string, length int) bool {
	mut assigned_colors := []u8{len: length, init: any_color}

	for index in 0 .. line.len {
		current_color := line[index]

		if current_color == any_color {
			continue
		}

		current_pos := index % length
		assigned_color := assigned_colors[current_pos]

		if assigned_color == any_color {
			assigned_colors[current_pos] = current_color
		} else if assigned_color != current_color {
			return false
		}
	}

	return true
}

fn solve_line(line string) int {
	for length in 1 .. line.len {
		if try_length(line, length) {
			return length
		}
	}

	return line.len
}
