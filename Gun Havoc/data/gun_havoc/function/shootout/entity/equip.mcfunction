execute store result score @s gun_havoc.shootout.weapon_type run random value 1..4 gun_havoc:seed
execute store result score @s gun_havoc.shootout.inaccuracy run random value 200..1000 gun_havoc:seed

#Init fuck you mode
attribute @s follow_range modifier add gun_havoc:shootout 8 add_multiplied_total
attribute @s attack_damage modifier add gun_havoc:shootout -0.999 add_multiplied_total
item replace entity @s weapon.mainhand with air

execute if score @s gun_havoc.shootout.weapon_type matches 1 run return run function gun_havoc:shootout/entity/pistol/setup

execute if score @s gun_havoc.shootout.weapon_type matches 2 run return run function gun_havoc:shootout/entity/ak47/setup

execute if score @s gun_havoc.shootout.weapon_type matches 4 run return run function gun_havoc:shootout/entity/shotgun/setup