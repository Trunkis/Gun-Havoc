data modify storage gun_havoc:temp temp set value {}
execute store result storage gun_havoc:temp temp.value int 1 run scoreboard players get @s gun_havoc.shootout.inaccuracy
function gun_havoc:shootout/entity/inaccuracy/init with storage gun_havoc:temp temp

function gun_havoc:shootout/entity/shotgun/shoot_pellet with storage gun_havoc:temp temp
scoreboard players remove #PHC.Shootout gun_havoc.temp 1
execute if score #PHC.Shootout gun_havoc.temp matches 1.. run function gun_havoc:shootout/entity/shotgun/shoot_loop