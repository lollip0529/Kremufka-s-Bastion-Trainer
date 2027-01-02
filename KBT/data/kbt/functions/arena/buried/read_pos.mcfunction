data modify storage kbt:buried pos set from entity @s Pos
execute store result score #buried_x kbt.settings run data get storage kbt:buried pos[0]
execute if score #arena_pad kbt.settings matches 1 run scoreboard players remove #buried_x kbt.settings 1024
execute if score #arena_pad kbt.settings matches 2 run scoreboard players remove #buried_x kbt.settings 512
execute store result score #buried_y kbt.settings run data get storage kbt:buried pos[1]
execute store result score #buried_z kbt.settings run data get storage kbt:buried pos[2]
