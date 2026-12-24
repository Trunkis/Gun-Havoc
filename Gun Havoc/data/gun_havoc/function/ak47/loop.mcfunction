#execute unless items entity @s player.cursor poisonous_potato[custom_data~{gun_havoc:ak47}] unless items entity @s hotbar.* poisonous_potato[custom_data~{gun_havoc:ak47}] unless items entity @s mob.inventory.* poisonous_potato[custom_data~{gun_havoc:ak47}] unless items entity @s player.crafting.* poisonous_potato[custom_data~{gun_havoc:ak47}] run function gun_havoc:ak47/setup

##If the ak47 is in mainhand, display the ammo count and cooldown.
execute if items entity @s weapon.mainhand poisonous_potato[custom_data~{gun_havoc:ak47}] run item modify entity @s weapon.mainhand gun_havoc:ak47

scoreboard players remove @s[scores={gun_havoc.ak47.cooldown=1..}] gun_havoc.ak47.cooldown 1

##Shoot if player is right clicking the weapon.
execute if entity @s[advancements={gun_havoc:ak47=true}] run function gun_havoc:ak47/shoot