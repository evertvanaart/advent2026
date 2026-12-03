# Advent of Code 2026

Checking out V this year!

Plain V, version `0.5.2`, no dependencies, parallel processing if and when useful.

```plain
Usage: v run main.v <task> <input>
 <task>     Day number (two digits) plus part ('a' or 'b')
 <input>    Input file base name, e.g. 'input' or 'sample'
Example: v main.v run 01a sample
```

For profiling (i.e., measuring the execution time), add the `--profile` argument, and use the `-prod` compiler flag, e.g. `v -prod run main.v 01a input --profile`.

# Results

The table below shows the average core runtime of each solution, recorded over an average of 20 runs. The core runtime does not include the time it takes to read the input file and split it into lines, but does include any additional input parsing. Reference environment: 2021 MacBook Pro with V version `0.5.2`.

| Day  | Part A (μs) | Part B (μs) |
| :--: | ----------: | ----------: |
|  01  |         100 |         101 |
|  02  |          10 |          11 |
|  03  |         122 |       3,133 |
|  04  |             |             |
|  05  |             |             |
|  06  |             |             |
|  07  |             |             |
|  08  |             |             |
|  09  |             |             |
|  10  |             |             |
|  11  |             |             |
|  12  |             |             |
