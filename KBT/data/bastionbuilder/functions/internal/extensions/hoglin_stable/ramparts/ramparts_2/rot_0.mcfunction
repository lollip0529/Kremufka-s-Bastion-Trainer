execute if score #run_floor kbt.settings matches 2 run fill ~ ~14 ~15 ~ ~15 ~15 netherrack replace minecraft:air
execute positioned ~7 ~3 ~13 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~9 ~3 ~11 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~11 ~3 ~12 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~12 ~3 ~13 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute positioned ~3 ~13 ~9 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute positioned ~7 ~3 ~11 as @e[type=piglin, tag=bastion_mob, dx=4, dy=0, dz=2] run scoreboard players set @s kbt.origin 14
