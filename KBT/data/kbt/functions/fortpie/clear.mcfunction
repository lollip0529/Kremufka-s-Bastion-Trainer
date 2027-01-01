function kbt:fortpie/cancel
execute as @e[type=minecraft:armor_stand,tag=kbt.fortpie,tag=kbt.fort_center] at @s positioned ~-3 ~ ~-4 run function kbt:fortpie/clear_here
execute as @e[type=minecraft:armor_stand,tag=kbt.fortpie,tag=!kbt.fort_center] at @s run function kbt:fortpie/clear_here
