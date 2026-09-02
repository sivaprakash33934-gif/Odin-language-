package main 

import "core:fmt"

change_val :: proc(num: ^int) {
    num^ = 100 
}

main :: proc() {
    my_score:= 10 
    fmt.println("before:", my_score)

    change_val(&my_score)
    fmt.println("after:", my_score) 
}
