execute store result score @s kbt.blaze run data get block ~ ~ ~ sizeX
execute store result score @s kbt.spawn run data get block ~ ~ ~ sizeZ
execute if block ~ ~ ~ minecraft:structure_block{sizeX:7,sizeY:6,sizeZ:8} run tag @s add kbt.fort_small
execute unless score @s kbt.blaze matches 1..48 run tellraw @a {"text":"Cannot load data/kbt/structures/fortpie.nbt Add the template and reload","color":"red"}
execute if entity @s[tag=kbt.fort_center,tag=!kbt.fort_small] if score @s kbt.blaze matches 1..48 if score @s kbt.spawn matches 1..48 run function kbt:fortpie/hold_area
