module day03

import utils

// We parse the input to create a Forest structure, containing a large 1D
// array with all the fields as enum values (either tree or grass), as well
// as an array of arrays (one per row) containing the column indices of the
// trees in that row. For each row in this 2D array of tree columns indices,
// we check every unique combination of trees in this row; for every pair
// of trees, we compute the horizontal distance, and use that to calculate
// the target row (which is always below the current row). If that target
// row contains trees in both columns of the current pair, it's a square.
//
// Some observations as I tried to speed up this solution:
//
// - Specifying the Field enum type 'as u8' is slightly faster than using
//   the default type (275ms vs 285ms). On the other hand, changing fields
//   from enums to a boolean array (with trees as true and grass as false)
//   is not noticeably faster than using u8 enum values.
// - In general, if a struct element is accessed repeatedly, it's faster
//   to create a copy of its value, see e.g. 'rows' in the count function.
// - Using a single 1D array instead of a 2D arrays of arrays is faster.
// - Since the input is all ASCII, we can use basic string indexing and
//   check against the byte value of '#'; this is slightly faster than
//   first converting the string into an array of runes.

struct ForestA {
	fields []Field
	trees  [][]int
	rows   int
	cols   int
}

fn parse_forest_a(lines []string) ForestA {
	cols := lines[0].len
	rows := lines.len

	mut fields := []Field{len: rows * cols}
	mut trees := [][]int{len: rows}

	for row in 0 .. rows {
		line := lines[row]
		trees[row] = []int{}

		for col in 0 .. cols {
			if line[col] == tree_byte {
				fields[cols * row + col] = Field.tree
				trees[row] << col
			}
		}
	}

	return ForestA{
		fields: fields
		trees:  trees
		rows:   rows
		cols:   cols
	}
}

fn count_squares_a(forest ForestA) int {
	mut squares := 0
	rows := forest.rows
	cols := forest.cols

	row_loop: for row in 0 .. (rows - 1) {
		trees_in_row := forest.trees[row]
		nr_trees_in_row := trees_in_row.len

		outer_tree_loop: for tree_index_a in 0 .. (nr_trees_in_row - 1) {
			inner_tree_loop: for tree_index_b in tree_index_a + 1 .. nr_trees_in_row {
				tree_column_a := trees_in_row[tree_index_a]
				tree_column_b := trees_in_row[tree_index_b]
				distance := tree_column_b - tree_column_a
				target_row := row + distance

				if target_row >= rows {
					// The square would extend below the forest grid. In this case,
					// we can skip to the next outer loop, since all remaining trees
					// in the inner loop will have the same problem.
					continue outer_tree_loop
				}

				// Check if the target fields are both trees.
				if forest.fields[target_row * cols + tree_column_a] == Field.tree
					&& forest.fields[target_row * cols + tree_column_b] == Field.tree {
					squares += 1
				}
			}
		}
	}

	return squares
}

pub fn solve_a(lines []string, _ string) utils.Solution {
	forest := parse_forest_a(lines)
	return count_squares_a(forest)
}
