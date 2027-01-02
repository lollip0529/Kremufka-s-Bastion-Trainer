data modify storage kbt:buried corner set value [0.0d,0.0d,0.0d]
scoreboard players operation #buried_x kbt.settings = #buried_min_x kbt.settings
scoreboard players remove #buried_x kbt.settings 10
execute if score #buried_x kbt.settings matches ..935 run scoreboard players set #buried_x kbt.settings 936
execute if score #buried_x kbt.settings matches 1041.. run scoreboard players set #buried_x kbt.settings 1040
execute if score #arena_pad kbt.settings matches 1 run scoreboard players add #buried_x kbt.settings 1024
execute if score #arena_pad kbt.settings matches 2 run scoreboard players add #buried_x kbt.settings 512
execute store result storage kbt:buried corner[0] double 1 run scoreboard players get #buried_x kbt.settings
scoreboard players operation #buried_y kbt.settings = #buried_min_y kbt.settings
scoreboard players remove #buried_y kbt.settings 10
execute if score #buried_y kbt.settings matches ..127 run scoreboard players set #buried_y kbt.settings 128
execute if score #buried_y kbt.settings matches 233.. run scoreboard players set #buried_y kbt.settings 232
execute unless score #arena_built_floor kbt.settings matches 2 if score #buried_y kbt.settings matches 128 run scoreboard players set #buried_y kbt.settings 129
execute store result storage kbt:buried corner[1] double 1 run scoreboard players get #buried_y kbt.settings
scoreboard players operation #buried_z kbt.settings = #buried_min_z kbt.settings
scoreboard players remove #buried_z kbt.settings 10
execute if score #buried_z kbt.settings matches ..935 run scoreboard players set #buried_z kbt.settings 936
execute if score #buried_z kbt.settings matches 1041.. run scoreboard players set #buried_z kbt.settings 1040
execute store result storage kbt:buried corner[2] double 1 run scoreboard players get #buried_z kbt.settings
data modify entity @s Pos set from storage kbt:buried corner
execute if score #arena_built_floor kbt.settings matches 2 at @s run fill ~ ~ ~ ~23 ~23 ~23 minecraft:netherrack replace #kbt:arena/not_netherrack
execute unless score #arena_built_floor kbt.settings matches 2 unless score #open_kit_only kbt.settings matches 1 at @s run fill ~ ~ ~ ~23 ~23 ~23 minecraft:air replace #kbt:arena/placed_blocks
execute unless score #arena_built_floor kbt.settings matches 2 if score #open_kit_only kbt.settings matches 1 at @s run fill ~ ~ ~ ~23 ~23 ~23 minecraft:air replace #kbt:arena/supplies
data remove storage kbt:buried corner
scoreboard players set #repair_done kbt.settings 1
kill @s
