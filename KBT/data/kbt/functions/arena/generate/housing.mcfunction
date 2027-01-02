function kbt:arena/resolve_terrain
function kbt:arena/resolve_housing_lava
function kbt:arena/generate/select_origin
scoreboard players set #gen_target kbt.settings 2
execute in minecraft:the_nether run function kbt:arena/pad/select
execute unless score #arena_pad kbt.settings matches 1..2 in minecraft:the_nether positioned 1000 0 1000 run function kbt:arena/generate/build
execute if score #arena_pad kbt.settings matches 1 in minecraft:the_nether positioned 2024 0 1000 run function kbt:arena/generate/build
execute if score #arena_pad kbt.settings matches 2 in minecraft:the_nether positioned 1512 0 1000 run function kbt:arena/generate/build
