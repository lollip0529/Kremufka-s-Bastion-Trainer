execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-7,name:"bastionbuilder:fast/un/p/stages_stage_3_1_1"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~7 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-7,name:"bastionbuilder:fast/un/pb/stages_stage_3_1_1"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~7 redstone_block
setblock ~-7 ~ ~10 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:0,posZ:-9,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_1_1"}
execute positioned ~-7 ~ ~10 run function bastionbuilder:internal/fast/seed_sb
setblock ~-7 ~1 ~10 redstone_block
fill ~-7 ~ ~10 ~-7 ~1 ~10 polished_blackstone_bricks
execute positioned ~-2 ~1 ~1 run function bastionbuilder:internal/place/blocks/gold
