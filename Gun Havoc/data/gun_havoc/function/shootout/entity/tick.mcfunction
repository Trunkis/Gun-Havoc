##Has no weapon
execute unless score @s gun_havoc.shootout.weapon_type matches 1.. run function gun_havoc:shootout/entity/equip

##Continue if target or attacker
execute if predicate gun_havoc:has_target run return run function gun_havoc:shootout/entity/weapons
scoreboard players set #Temp gun_havoc.temp 0
execute on attacker run scoreboard players set #Temp gun_havoc.temp 1
execute if score #Temp gun_havoc.temp matches 1.. run return run function gun_havoc:shootout/entity/weapons