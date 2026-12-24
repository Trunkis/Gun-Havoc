execute unless block ~ ~ ~ #gun_havoc:nonsolid run return fail

execute as @e[dx=0,limit=1,type=!#gun_havoc:non_living,tag=!gun_havoc.shooting] positioned ~-1 ~-1 ~-1 if entity @s[dx=0] run return run damage @s 0.8 gun_havoc:ignore by @e[x=0,limit=1,tag=gun_havoc.shooting,type=!#gun_havoc:non_living]

particle small_flame ~ ~ ~ 0 0 0 0 1 force @a

scoreboard players add @s gun_havoc.temp 1
execute positioned ^ ^ ^.5 unless score @s gun_havoc.temp matches 128.. run return run function gun_havoc:shootout/entity/pistol/projectile
kill