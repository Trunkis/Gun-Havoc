advancement revoke @s only gun_havoc:ak47
execute unless score @s gun_havoc.ak47.cooldown matches 0 run return fail

playsound block.sniffer_egg.crack player @a ~ ~ ~ 1 2

scoreboard players set @s gun_havoc.ak47.cooldown 2
scoreboard players remove @s[scores={gun_havoc.ak47.rounds=1..}] gun_havoc.ak47.rounds 1

execute if score @s[scores={gun_havoc.ak47.mags=..0}] gun_havoc.ak47.rounds matches ..0 run return fail

playsound entity.zombie.attack_wooden_door player @a ~ ~ ~ 1 0.5 0.2
playsound entity.zombie.attack_iron_door player @a ~ ~ ~ 0.9 1.75 0.2
playsound ui.stonecutter.take_result player @a ~ ~ ~ 1.25 0.1 0.33

tag @s add gun_havoc.shooting
execute anchored eyes positioned ^ ^ ^ summon marker run function gun_havoc:ak47/projectile
tag @s remove gun_havoc.shooting

rotate @s ~ ~-2.5
execute if score @s gun_havoc.ak47.rounds matches ..0 run function gun_havoc:ak47/reload