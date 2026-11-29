execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/p/stages_stage_1_2_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~-7 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/stages_stage_1_2_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~-7 redstone_block
execute positioned ~-9 ~2 ~-3 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~-7 ~1 ~-6 run function bastionbuilder:internal/utils/chest_loot/mark_chest
