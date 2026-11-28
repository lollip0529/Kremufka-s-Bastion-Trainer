execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/p/stages_stage_0_2_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~-7 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/stages_stage_0_2_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~-7 redstone_block
execute positioned ~-2 ~4 ~-4 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~-4 ~4 ~-1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-7 ~4 ~-6 run function bastionbuilder:internal/place/blocks/gold
execute positioned ~-1 ~4 ~-6 run function bastionbuilder:internal/utils/chest_loot/mark_chest
