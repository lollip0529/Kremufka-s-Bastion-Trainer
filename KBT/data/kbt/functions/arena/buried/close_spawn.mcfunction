data modify entity @s Pos set from storage kbt:buried openings[0].pos
execute at @s if data storage kbt:buried openings[0].feet run setblock ~ ~ ~ minecraft:netherrack
execute at @s if data storage kbt:buried openings[0].head run setblock ~ ~1 ~ minecraft:netherrack
data remove storage kbt:buried openings[0]
execute if data storage kbt:buried openings[0] run function kbt:arena/buried/close_spawn
kill @s
