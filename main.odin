package main 

import "core:fmt"

Game :: struct {
    name : string , 
    score : int ,
}

main :: proc() {
    g1 := Game{name = "sive", score = 98}

    fmt.println("player name:", g1.name)
    fmt.println("player score:", g1.score)
}

