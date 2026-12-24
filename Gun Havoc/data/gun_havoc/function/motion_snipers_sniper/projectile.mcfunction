execute unless block ~ ~ ~ #gun_havoc:nonsolid run return fail

execute as @e[dx=0,type=!#gun_havoc:non_living,tag=!gun_havoc.shooting] positioned ~-1 ~-1 ~-1 run kill @s[dx=0]

particle gust ~ ~ ~ 0 0 0 0 1 force @a[distance=3.33..]

scoreboard players add @s gun_havoc.temp 1
execute positioned ^ ^ ^.2 unless score @s gun_havoc.temp matches 384.. run return run function gun_havoc:motion_snipers_sniper/projectile
kill