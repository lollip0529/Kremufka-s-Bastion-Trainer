data modify storage kbt:buried opening set value {}
data modify storage kbt:buried opening.pos set from storage kbt:buried pos
execute if block ~ ~ ~ minecraft:netherrack run data modify storage kbt:buried opening.feet set value 1b
execute if block ~ ~1 ~ minecraft:netherrack run data modify storage kbt:buried opening.head set value 1b
execute unless score #arena_pad kbt.settings matches 1..2 run data modify storage kbt:buried home append from storage kbt:buried opening
execute if score #arena_pad kbt.settings matches 1 run data modify storage kbt:buried pad append from storage kbt:buried opening
execute if score #arena_pad kbt.settings matches 2 run data modify storage kbt:buried lava append from storage kbt:buried opening
data remove storage kbt:buried opening
fill ~ ~ ~ ~ ~1 ~ minecraft:air replace minecraft:netherrack
