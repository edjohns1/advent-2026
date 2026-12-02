package main

import "core:fmt"
import "core:os"
import "core:strings"

main :: proc() {
    input, _ := os.read_entire_file_from_path("./input.txt", context.temp_allocator)

    colors := [?]u8{'r','o','y','g','b','v'}
    current_index := 0
    distance := 0

    for next_char in input {
        if next_char == 10 do break // newline
        distance += 1
        current_index = (current_index+1) % len(colors)
        
        color_loop: for _ in colors {
            if colors[current_index] == next_char do break color_loop
            distance += 1
            current_index = (current_index+1) % len(colors)
        }
    }
    fmt.println("Part 1:", distance)

    counts := [?]int{0, 0, 0, 0, 0, 0}
    for next_char in input {
        switch next_char {
        case 'r': counts[0] += 1
        case 'o': counts[1] += 1
        case 'y': counts[2] += 1
        case 'g': counts[3] += 1
        case 'b': counts[4] += 1
        case 'v': counts[5] += 1
        }
    }

    max_distance_list: [dynamic]u8
    for _ in 0 ..< counts[0] do append(&max_distance_list, 'r')
    for _ in 0 ..< counts[1] do append(&max_distance_list, 'v')
    for _ in 0 ..< counts[2] do append(&max_distance_list, 'b')
    for _ in 0 ..< counts[3] do append(&max_distance_list, 'g')
    for _ in 0 ..< counts[4] do append(&max_distance_list, 'y')
    for _ in 0 ..< counts[5] do append(&max_distance_list, 'o')

    colors_2 := [?]u8{'r','v','b','g','y','o'}

    max_distance := 0
    current_index = 0
    for next_char in max_distance_list {
        max_distance += 1
        current_index = (current_index+1) % len(colors_2)
        
        color_loop_2: for _ in colors_2 {
            if colors[current_index] == next_char do break color_loop_2
            max_distance += 1
            current_index = (current_index+1) % len(colors_2)
        }
    }

    fmt.println("Part 2:", max_distance)
}
