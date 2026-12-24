advancement revoke @s only gun_havoc:motion_snipers_sniper
execute unless score @s gun_havoc.motion_snipers_sniper.cooldown matches 0 run return fail

playsound block.sniffer_egg.crack player @a ~ ~ ~ 1 2

scoreboard players set @s gun_havoc.motion_snipers_sniper.cooldown 200

playsound entity.zombie.attack_wooden_door player @a ~ ~ ~ 1 0.9 0.2
playsound entity.zombie.attack_iron_door player @a ~ ~ ~ 0.9 1.15 0.2
playsound ui.stonecutter.take_result player @a ~ ~ ~ 1.25 0.1 0.33

tag @s add gun_havoc.shooting
execute anchored eyes positioned ^ ^ ^ summon marker run function gun_havoc:motion_snipers_sniper/projectile
tag @s remove gun_havoc.shooting

rotate @s ~ ~-45