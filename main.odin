package main 

import "core:fmt"

main :: proc() {
    total_score := 51
    if total_score >= 50 {
        fmt.println(" passed the level 🏆")
    }
    if total_score < 50 {
        fmt.println(" failed the level 🔃")
    }
}
