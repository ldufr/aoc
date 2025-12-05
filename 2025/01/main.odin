package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"
import "core:testing"

part1 :: proc(data: string) -> int {
    pos := 50
    res := 0
    line := string(data)
    for line in strings.split_lines_iterator(&line) {
        count, ok := strconv.parse_int(line[1:], 10)
        if !ok {
            panic("Invalid input")
        }
        count %= 100
        if line[0] == 'R' {
            pos += count
            if 99 < pos {
                pos -= 100
            }
        } else {
            pos -= count
            if pos < 0 {
                pos += 100
            }
        }
        if pos == 0 {
            res += 1
        }
    }

    return res;
}

main :: proc() {
    data, ok := os.read_entire_file("input.txt")
    if !ok {
        panic("Couldn't read the file")
    }

    res := part1(string(data))
    fmt.printf("result: %d\n", res)
}

@(test)
test_part1 :: proc(t: ^testing.T) {
    data := "L68\nL30\nR48\nL5\nR60\nL55\nL1\nL99\nR14\nL82"
    res := part1(data)
    testing.expect_value(t, res, 3)
}

