scoreboard players operation #fort_width kbt.settings = @s kbt.blaze
scoreboard players operation #fort_depth kbt.settings = @s kbt.spawn
execute if score #fort_width kbt.settings matches 1..48 if score #fort_depth kbt.settings matches 1..48 positioned ~ 128 ~ run function kbt:fortpie/clear_area
scoreboard players set #arena_floor_dirty kbt.settings 1
execute if score #arena_built_floor kbt.settings matches 2 run scoreboard players set #arena_buried_dirty kbt.settings 1
scoreboard players set #arena_built_type kbt.settings -2
