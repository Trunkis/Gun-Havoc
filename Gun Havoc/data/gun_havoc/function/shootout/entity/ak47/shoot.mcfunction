scoreboard players set @s gun_havoc.shootout.cooldown 2
scoreboard players remove @s gun_havoc.shootout.rounds 1

playsound entity.zombie.attack_wooden_door hostile @a ~ ~ ~ 5 0.5
playsound entity.zombie.attack_iron_door hostile @a ~ ~ ~ 4.5 1.75
playsound ui.stonecutter.take_result hostile @a ~ ~ ~ 7.25 0.1

$execute anchored eyes positioned ^ ^ ^ facing entity @e[x=0,tag=gun_havoc.shootout.target,type=!#gun_havoc:non_living] eyes rotated ~$(horizontal) ~$(vertical) summon marker run function gun_havoc:shootout/entity/ak47/projectile

execute if score @s gun_havoc.shootout.rounds matches ..0 run function gun_havoc:shootout/entity/ak47/reload