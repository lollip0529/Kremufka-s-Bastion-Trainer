execute if entity @s[tag=kbt.fort_top] run setblock ~ ~ ~ minecraft:netherrack
execute unless entity @s[tag=kbt.fort_top] run setblock ~ ~ ~ minecraft:air
execute if entity @s[tag=kbt.fort_power] run setblock ~ ~-1 ~ minecraft:netherrack
execute unless entity @s[tag=kbt.fort_power] run setblock ~ ~-1 ~ minecraft:air
