module main

import os
import time
import utils

import solutions.day01
import solutions.day02
import solutions.day03
import solutions.day04
import solutions.day05
import solutions.day06
import solutions.day07
import solutions.day08
import solutions.day09
import solutions.day10
import solutions.day11
import solutions.day12

const profile_runs = 20

const solvers = map[string]utils.Solver {
    '01a': day01.solve_a, '01b': day01.solve_b
    '02a': day02.solve_a, '02b': day02.solve_b
    '03a': day03.solve_a, '03b': day03.solve_b
    '04a': day04.solve_a, '04b': day04.solve_b
    '05a': day05.solve_a, '05b': day05.solve_b
    '06a': day06.solve_a, '06b': day06.solve_b
    '07a': day07.solve_a, '07b': day07.solve_b
    '08a': day08.solve_a, '08b': day08.solve_b
    '09a': day09.solve_a, '09b': day09.solve_b
    '10a': day10.solve_a, '10b': day10.solve_b
    '11a': day11.solve_a, '11b': day11.solve_b
    '12a': day12.solve_a, '12b': day12.solve_b
}

fn read_file(filename string) []string {
    println("Reading input file '${filename}'...")
    lines := os.read_lines(filename) or { panic("Failed to read file '${filename}'") }
    return if lines#[-1] == '' { lines#[..-1] } else { lines }
}

fn validate_args(args []string) {
    if args.len < 2 { panic("Invalid number of arguments in ${args}") }
    if args[0].len != 3 { panic("Invalid length for day/part '${args[0]}'") }
}

fn run(solver utils.Solver, lines []string, input_name string) (utils.Solution, f64) {
    stopwatch := time.new_stopwatch()
    solution := solver(lines, input_name)
    elapsed_us := stopwatch.elapsed().microseconds()
    return solution, f64(elapsed_us) / 1000.0
}

fn main() {
    args := arguments()[1..]
    validate_args(args)

    day_part := args[0]
    day := day_part[..2]
    base_filename := args[1]
    input_filename := 'data/${day}/${base_filename}.txt'
    lines := read_file(input_filename)

    println("Fetching solver for day/part '${day_part}'...")
    solver := solvers[day_part] or { panic("No solver for day/part '${day_part}'") }

    if 'profile' in args || '--profile' in args {
        println("Profiling solution...")
        mut total_elapsed_ms := 0.0

        // ignore the time of the first run
        run(solver, lines, base_filename)

        for _ in 0..profile_runs {
            _, elapsed_ms := run(solver, lines, base_filename)
            total_elapsed_ms += elapsed_ms
        }

        average_elapsed_ms := total_elapsed_ms / f64(profile_runs)
        println("Average over ${profile_runs} runs: ${average_elapsed_ms:.3} ms")
    } else {
        println("Running solution...")

        solution, elapsed_ms := run(solver, lines, base_filename)

        println("")
        println("Solution: ${solution}")
        println("Completed in ${elapsed_ms:.3} ms")
    }
}
