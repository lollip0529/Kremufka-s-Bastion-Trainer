execute store result entity @s Pos[0] double 0.000001 run scoreboard players get @s kbt.fw_x
execute store result entity @s Pos[1] double 0.000001 run scoreboard players get @s kbt.fw_y
execute store result entity @s Pos[2] double 0.000001 run scoreboard players get @s kbt.fw_z
data modify entity @s Motion set value [0d,0d,0d]
