execute store result score #fort_x kbt.settings run data get entity @s Pos[0]
execute store result score #fort_z kbt.settings run data get entity @s Pos[2]
execute if entity @s[tag=kbt.fort_center] run scoreboard players remove #fort_x kbt.settings 3
execute if entity @s[tag=kbt.fort_center] run scoreboard players remove #fort_z kbt.settings 4
execute if score #arena_pad kbt.settings matches 1 run scoreboard players remove #fort_x kbt.settings 1024
execute if score #arena_pad kbt.settings matches 2 run scoreboard players remove #fort_x kbt.settings 512
scoreboard players set #fort_inside kbt.settings 0
execute if score #fort_x kbt.settings matches 936..1063 if score #fort_z kbt.settings matches 936..1063 run scoreboard players set #fort_inside kbt.settings 1
execute if score #fort_inside kbt.settings matches 1 if score #arena_built_floor kbt.settings matches 2 run scoreboard players set #fort_inside kbt.settings 2
# Only the floor needs repair at the edge. Leave any existing player edits marked dirty.
execute if score #fort_inside kbt.settings matches 1 if score #arena_floor_dirty kbt.settings matches 0 run scoreboard players set #arena_floor_dirty kbt.settings -1
execute unless score #fort_inside kbt.settings matches 2 run fill ~ ~ ~ ~6 ~5 ~7 minecraft:air replace #kbt:arena/not_air
execute if score #fort_inside kbt.settings matches 2 run function kbt:fortpie/refill_room
kill @e[type=!minecraft:player,tag=!kbt.fortpie,dx=6,dy=125,dz=7]
