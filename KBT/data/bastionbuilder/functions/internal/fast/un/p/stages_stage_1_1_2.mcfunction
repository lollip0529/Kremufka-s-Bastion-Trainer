execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:0,name:"bastionbuilder:fast/un/p/stages_stage_1_1_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~2 ~-7 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/stages_stage_1_1_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~-7 redstone_block
execute positioned ~-8 ~4 ~-5 run function bastionbuilder:internal/place/blocks/gold
