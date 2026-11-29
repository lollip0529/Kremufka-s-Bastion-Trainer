execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/p/stages_stage_1_0_1"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/stages_stage_1_0_1"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~ redstone_block
setblock ~-7 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_1_0_1"}
execute positioned ~-7 ~ ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~-7 ~1 ~ redstone_block
fill ~-7 ~ ~ ~-7 ~1 ~ polished_blackstone_bricks
execute positioned ~-5 ~1 ~7 run function bastionbuilder:internal/place/blocks/gold
execute positioned ~-1 ~2 ~3 run function bastionbuilder:internal/place/mobs/piglin
