execute unless block ~ ~ ~ #gun_havoc:nonsolid run return fail

execute as @e[dx=0,limit=1,type=!#gun_havoc:non_living,tag=!gun_havoc.shooting] positioned ~-1 ~-1 ~-1 if entity @s[dx=0] run return run damage @s 5 gun_havoc:ignore by @a[x=0,limit=1,tag=gun_havoc.shooting]

particle small_flame ~ ~ ~ 0 0 0 0 1 force @a[distance=3.33..]

scoreboard players add @s gun_havoc.temp 1
execute positioned ^ ^ ^.25 unless score @s gun_havoc.temp matches 256.. run return run function gun_havoc:ak47/projectile
kill