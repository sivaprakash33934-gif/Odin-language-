package main 

import "core:fmt"

main :: proc() {
    
    names: [3]string = {"Arun", "Bala", "Chandru"}

    for val in names {
        fmt.println( " names ", val)
    }
}
