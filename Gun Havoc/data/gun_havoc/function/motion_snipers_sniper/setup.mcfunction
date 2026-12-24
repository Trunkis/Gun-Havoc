scoreboard players set @s gun_havoc.motion_snipers_sniper.cooldown 0

execute if items entity @s hotbar.* poisonous_potato[custom_data~{gun_havoc:motion_snipers_sniper}] run return fail
execute if items entity @s player.crafting.* poisonous_potato[custom_data~{gun_havoc:motion_snipers_sniper}] run return fail
execute if items entity @s player.cursor poisonous_potato[custom_data~{gun_havoc:motion_snipers_sniper}] run return fail
execute if items entity @s inventory.* poisonous_potato[custom_data~{gun_havoc:motion_snipers_sniper}] run return fail

give @s poisonous_potato[item_model=breeze_rod,consumable={animation:none,consume_seconds:999,sound:ambient.cave,has_consume_particles:false},food={nutrition:0,saturation:0,can_always_eat:true},custom_data={gun_havoc:motion_snipers_sniper},use_effects={can_sprint:true,speed_multiplier:1}]