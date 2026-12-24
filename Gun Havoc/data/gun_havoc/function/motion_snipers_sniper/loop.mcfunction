#execute unless items entity @s player.cursor poisonous_potato[custom_data~{gun_havoc:motion_snipers_sniper}] unless items entity @s hotbar.* poisonous_potato[custom_data~{gun_havoc:motion_snipers_sniper}] unless items entity @s mob.inventory.* poisonous_potato[custom_data~{gun_havoc:motion_snipers_sniper}] unless items entity @s player.crafting.* poisonous_potato[custom_data~{gun_havoc:motion_snipers_sniper}] run function gun_havoc:motion_snipers_sniper/setup

execute if items entity @s weapon.mainhand poisonous_potato[custom_data~{gun_havoc:motion_snipers_sniper}] run item modify entity @s weapon.mainhand gun_havoc:motion_snipers_sniper

scoreboard players remove @s[scores={gun_havoc.motion_snipers_sniper.cooldown=1..}] gun_havoc.motion_snipers_sniper.cooldown 1

execute if entity @s[advancements={gun_havoc:motion_snipers_sniper=true}] run function gun_havoc:motion_snipers_sniper/shoot