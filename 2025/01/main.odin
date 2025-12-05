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

part2 :: proc(data: string) -> int {
    pos := 50
    res := 0
    line := string(data)
    for line in strings.split_lines_iterator(&line) {
        count, ok := strconv.parse_int(line[1:], 10)
        if !ok {
            panic("Invalid input")
        }

        res += count / 100
        count %= 100

        if line[0] == 'R' {
            pos += count
            if 99 < pos {
                pos -= 100
                res += 1
            }
        } else {
            if pos != 0 && pos < count {
                res += 1
            }
            pos -= count
            if pos < 0 {
                pos += 100
            } else if pos == 0 {
                res += 1
            }
        }
    }

    return res;
}

main :: proc() {
    data, ok := os.read_entire_file("input.txt")
    if !ok {
        panic("Couldn't read the file")
    }

    res1 := part1(string(data))
    fmt.printf("part1: %d\n", res1)

    res2 := part2(string(data))
    fmt.printf("part2: %d\n", res2)
}

@(test)
test_part1 :: proc(t: ^testing.T) {
    data := "L68\nL30\nR48\nL5\nR60\nL55\nL1\nL99\nR14\nL82"
    res := part1(data)
    testing.expect_value(t, res, 3)
}

@(test)
test_part2 :: proc(t: ^testing.T) {
    data := "L68\nL30\nR48\nL5\nR60\nL55\nL1\nL99\nR14\nL82"
    res := part2(data)
    testing.expect_value(t, res, 6)
}

@(test)
test_part2_large_right :: proc(t: ^testing.T) {
    data := "R1000"
    res := part2(data)
    testing.expect_value(t, res, 10)
}

@(test)
test_part2_finish_at_0 :: proc(t: ^testing.T) {
    data := "L150\nL50"
    res := part2(data)
    testing.expect_value(t, res, 2)
}
