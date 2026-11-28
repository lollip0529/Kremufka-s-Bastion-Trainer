execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-2,name:"bastionbuilder:fast/un/p/stages_stage_3_3_1"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~2 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-2,name:"bastionbuilder:fast/un/pb/stages_stage_3_3_1"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~2 redstone_block
setblock ~-7 ~ ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:0,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_3_1"}
execute positioned ~-7 ~ ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~-7 ~1 ~2 redstone_block
fill ~-7 ~ ~2 ~-7 ~1 ~2 polished_blackstone_bricks
