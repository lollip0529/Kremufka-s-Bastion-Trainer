execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-2,name:"bastionbuilder:fast/un/p/stages_stage_1_2_1"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~2 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/stages_stage_1_2_1"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~ redstone_block
execute positioned ~-3 ~2 ~9 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~-6 ~1 ~7 run function bastionbuilder:internal/utils/chest_loot/mark_chest
