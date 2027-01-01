execute if score #run_floor kbt.settings matches 2 run fill ~ ~ ~-12 ~ ~1 ~-12 netherrack replace minecraft:air
execute positioned ~8 ~2 ~-11 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~11 ~6 ~-7 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~7 ~6 ~-8 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~9 ~7 ~-9 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute positioned ~7 ~2 ~-11 as @e[type=piglin, tag=bastion_mob, dx=4, dy=4, dz=4] run scoreboard players set @s kbt.origin 19
