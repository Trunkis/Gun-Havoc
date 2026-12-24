scoreboard players set @s gun_havoc.shootout.cooldown 5
scoreboard players remove @s gun_havoc.shootout.rounds 1

playsound entity.player.attack.crit hostile @a ~ ~ ~ 5 0.9
playsound entity.zombie.break_wooden_door hostile @a ~ ~ ~ 5 2
playsound entity.player.breath hostile @a ~ ~ ~ 5 1.25

$execute anchored eyes positioned ^ ^ ^ facing entity @e[x=0,tag=gun_havoc.shootout.target,type=!#gun_havoc:non_living] eyes rotated ~$(horizontal) ~$(vertical) summon marker run function gun_havoc:shootout/entity/pistol/projectile

execute if score @s gun_havoc.shootout.rounds matches ..0 run function gun_havoc:shootout/entity/ak47/reload