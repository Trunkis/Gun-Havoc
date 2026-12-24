tag @a remove gun_havoc.shooting
execute as @a at @s run function gun_havoc:player

execute at @a as @e[distance=..100,type=!#gun_havoc:non_living_and_players] at @s run function gun_havoc:shootout/entity/tick

schedule function gun_havoc:loop 1t