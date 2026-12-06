execute store result entity @s NoAI byte 1 run scoreboard players get @s kbt.fw_ai
execute store result entity @s NoGravity byte 1 run scoreboard players get @s kbt.fw_grav
execute store result entity @s Invulnerable byte 1 run scoreboard players get @s kbt.fw_inv
data modify entity @s Motion set value [0d,0d,0d]
tag @s remove kbt.fw_mob
tag @s remove kbt.fw_pending
tag @s remove kbt.fw_current
