module day03

import utils

// When parsing the forest, we now create a single array containing all tree
// positions. We then find pairs of trees A and B, where the index of B is
// always higher than the index of A; since trees are added as we parse the
// input (left to right, top to bottom), this means that the row of tree B
// will always be equal to or greater than the row of A. We additionally
// reject pairs where B is below or to the left of A; this leaves us with
// pairs in which A is the top corner, and B the right corner (or top-left
// and top-right, respectively, in case of non-rotated squares). We can
// then calculate the positions of the corresponding left and bottom
// corners, and check whether both positions contain a tree.
//
// This is fairly naive, but it still runs in just a few milliseconds. The
// time complexity is O(N^2), where N is the total number of trees, around
// 1500 for the real input. One optimization, which reduced runtime from
// ~4ms to ~3ms, is to skip to the next tree A as soon as we encounter a
// tree B for which the row difference between A and B is larger than the
// column index of A, which means that the left-most corner of the square
// would be outside of the grid. Since trees are ordered by increasing
// row index, the same will be true for all remaining Bs, so we can
// immediately skip to the next tree A.

struct Position {
	row int
	col int
}

struct ForestB {
	fields []Field
	trees  []Position
	rows   int
	cols   int
}

fn (forest ForestB) is_in_grid(pos Position) bool {
	return pos.row >= 0
		&& pos.col >= 0
		&& pos.row < forest.rows
		&& pos.col < forest.cols
}

fn (forest ForestB) is_tree(pos Position) bool {
	if !forest.is_in_grid(pos) {
		return false
	}

	index := pos.row * forest.cols + pos.col
	return forest.fields[index] == Field.tree
}

fn parse_forest_b(lines []string) ForestB {
	cols := lines[0].len
	rows := lines.len

	mut fields := []Field{len: rows * cols}
	mut trees := []Position{}

	for row in 0 .. rows {
		line := lines[row]

		for col in 0 .. cols {
			if line[col] == tree_byte {
				fields[cols * row + col] = Field.tree
				trees << Position{row, col}
			}
		}
	}

	return ForestB{
		fields: fields
		trees:  trees
		rows:   rows
		cols:   cols
	}
}

fn count_squares_b(forest ForestB) int {
	mut squares := 0

	nr_trees := forest.trees.len

	outer: for tree_index_a in 0 .. nr_trees {
		tree_pos_a := forest.trees[tree_index_a]

		inner: for tree_index_b in tree_index_a + 1 .. nr_trees {
			tree_pos_b := forest.trees[tree_index_b]

			// Skip if B is below or to the left of A.
			if tree_pos_b.col <= tree_pos_a.col {
				continue inner
			}

			row_diff := tree_pos_b.row - tree_pos_a.row
			col_diff := tree_pos_b.col - tree_pos_a.col

			// If the difference in rows between A and B is larger than the
			// column index of A, the left corner will be outside of the grid.
			// This will also be true for all remaining trees in the inner loop
			// (since the trees are ordered by their row index), so we can skip
			// to the next outer loop, i.e. select a new tree A.
			if row_diff > tree_pos_a.col {
				continue outer
			}

			left_pos := Position{tree_pos_a.row + col_diff, tree_pos_a.col - row_diff}
			bottom_pos := Position{left_pos.row + row_diff, left_pos.col + col_diff}

			if forest.is_tree(left_pos) && forest.is_tree(bottom_pos) {
				squares += 1
			}
		}
	}

	return squares
}

pub fn solve_b(lines []string, _ string) utils.Solution {
	forest := parse_forest_b(lines)
	return count_squares_b(forest)
}
