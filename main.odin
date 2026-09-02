package main 

import "core:fmt"

Hero :: struct {
    name : string ,
    health : int , 
    attack : int ,
}


take_damage :: proc(target: ^Hero, damage: int) {
    target.health -= damage
    if target.health < 0 {
        target.health = 0
    }
}


main :: proc() {
    player := Hero{name = "thor", health = 100, attack = 25}
    monster := Hero{name = "goblin", health = 60, attack = 15}

    fmt.println("--- ⚔️ BATTLE START ⚔️ ---")


    for player.health > 0 && monster.health > 0 {
         take_damage(&monster, player.attack)
         fmt.println(player.name, "attacked", monster.name, "health:", monster.health)
        
         if monster.health <= 0 {
            break
         }

            take_damage(&player, monster.attack)
            fmt.println(monster.name, "attacked", player.name, "health:", player.health)
            fmt.println("------------------------")
    }
    
    
    if player.health > 0 {
        fmt.println("🏆", player.name, "won the battle!")
    } else {
        fmt.println("💀 Monster defeated you!")
    }


}
