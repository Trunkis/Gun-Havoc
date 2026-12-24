scoreboard players set @s gun_havoc.ak47.cooldown 0
scoreboard players set @s gun_havoc.ak47.rounds 30
scoreboard players set @s gun_havoc.ak47.mags 9999

execute if items entity @s hotbar.* poisonous_potato[custom_data~{gun_havoc:ak47}] run return fail
execute if items entity @s player.crafting.* poisonous_potato[custom_data~{gun_havoc:ak47}] run return fail
execute if items entity @s player.cursor poisonous_potato[custom_data~{gun_havoc:ak47}] run return fail
execute if items entity @s inventory.* poisonous_potato[custom_data~{gun_havoc:ak47}] run return fail

give @s poisonous_potato[item_model=blaze_rod,consumable={animation:none,consume_seconds:999,sound:ambient.cave,has_consume_particles:false},food={nutrition:0,saturation:0,can_always_eat:true},custom_data={gun_havoc:ak47},use_effects={can_sprint:true,speed_multiplier:1}]