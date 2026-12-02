package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:strconv"

main :: proc() {
    input, err := os.read_entire_file_from_path("./input.txt", context.temp_allocator)
    str := transmute(string)input
    lines := strings.split_lines(str, context.temp_allocator)

    counts := make(map[int]int)

    for line in lines {
        num, _ := strconv.parse_int(line)
        if num == 0 do continue
        counts[num] += 1
    }

    one, two, three: int
    first, second, third := 100, 100, 100
    for k, v in counts {
        // most
        if v > counts[one] {
            three = two
            two = one
            one = k
        }
        else if v > counts[two] && k != one {
            three = two
            two = k
        }
        else if v > counts[three] && (k != one || k != two) {
            three = k
        }

        // least
        if v < counts[first] {
            third = second
            second = first
            first = k
        }
        else if v < counts[second] && k != first {
            third = second
            second = k
        }
        else if v < counts[third] && (k != first || k != second) {
            third = k
        }
    }
    fmt.println("Part 1:", one*two*three)
    fmt.println("Part 2:", first*second*third)
}
