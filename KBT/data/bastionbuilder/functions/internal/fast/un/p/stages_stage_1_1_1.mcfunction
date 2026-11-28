execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/p/stages_stage_1_1_1"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/stages_stage_1_1_1"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~ redstone_block
execute positioned ~-5 ~4 ~8 run function bastionbuilder:internal/place/blocks/gold
