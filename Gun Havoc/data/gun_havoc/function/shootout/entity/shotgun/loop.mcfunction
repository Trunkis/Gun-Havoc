execute if score @s[scores={gun_havoc.shootout.mags=..0}] gun_havoc.shootout.rounds matches ..0 run return fail

scoreboard players remove @s[scores={gun_havoc.shootout.cooldown=1..}] gun_havoc.shootout.cooldown 1
execute if score @s gun_havoc.shootout.cooldown matches 1.. run return fail

tag @s add gun_havoc.shooting
function gun_havoc:shootout/entity/target_priority

function gun_havoc:shootout/entity/shotgun/shoot
tag @s remove gun_havoc.shooting

execute on attacker run tag @s remove gun_havoc.shootout.target
execute on target run tag @s remove gun_havoc.shootout.target