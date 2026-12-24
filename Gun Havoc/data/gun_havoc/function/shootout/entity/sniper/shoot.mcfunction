scoreboard players set @s gun_havoc.shootout.cooldown 200

playsound entity.zombie.attack_wooden_door hostile @a ~ ~ ~ 5 0.9
playsound entity.zombie.attack_iron_door hostile @a ~ ~ ~ 4.5 1.15
playsound ui.stonecutter.take_result hostile @a ~ ~ ~ 7.25 0.1

$execute anchored eyes positioned ^ ^ ^ facing entity @e[x=0,tag=gun_havoc.shootout.target,type=!#gun_havoc:non_living] eyes rotated ~$(horizontal) ~$(vertical) summon marker run function gun_havoc:shootout/entity/sniper/projectile