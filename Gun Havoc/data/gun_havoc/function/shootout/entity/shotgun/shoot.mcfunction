scoreboard players set @s gun_havoc.shootout.cooldown 12
scoreboard players remove @s gun_havoc.shootout.rounds 1

playsound entity.zombie.attack_wooden_door hostile @a ~ ~ ~ 5 1.8 0
playsound entity.zombie.break_wooden_door hostile @a ~ ~ ~ 5 1.2 0
playsound entity.zombie.attack_iron_door hostile @a ~ ~ ~ 5 0.4 0
playsound entity.frostbite.death hostile @a ~ ~ ~ 4.5 0.2 0

scoreboard players set #PHC.Shootout gun_havoc.temp 8
function gun_havoc:shootout/entity/shotgun/shoot_loop

execute if score @s gun_havoc.shootout.rounds matches ..0 run function gun_havoc:shootout/entity/shotgun/reload