package main 

import "core:fmt"

multiply :: proc(a: int, b: int) -> int {
    return a * b
}

main :: proc() {
    multiply_result := multiply(4, 5)
    fmt.println("Result:", multiply_result)
}
