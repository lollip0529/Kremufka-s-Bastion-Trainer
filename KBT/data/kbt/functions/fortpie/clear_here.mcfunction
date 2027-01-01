execute if block ~ ~ ~ minecraft:structure_block{name:"kbt:fortpie"} run function kbt:fortpie/finish_here
execute if entity @s[tag=kbt.fort_small] positioned ~ 128 ~ run function kbt:fortpie/clear_room
execute unless entity @s[tag=kbt.fort_small] if score @s kbt.blaze matches 1..48 if score @s kbt.spawn matches 1..48 run function kbt:fortpie/clear_custom
execute if entity @s[tag=kbt.fort_spawner] run forceload remove ~3 ~4
execute unless entity @s[tag=kbt.fort_center,tag=!kbt.fort_wide] run function kbt:fortpie/release_area
kill @s
