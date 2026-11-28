execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-2,name:"bastionbuilder:fast/un/p/stages_stage_1_2_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~2 ~2 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/stages_stage_1_2_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute positioned ~9 ~2 ~3 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~7 ~1 ~6 run function bastionbuilder:internal/utils/chest_loot/mark_chest
