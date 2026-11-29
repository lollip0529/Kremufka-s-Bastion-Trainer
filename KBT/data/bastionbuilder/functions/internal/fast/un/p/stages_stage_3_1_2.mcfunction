execute unless score #run_floor kbt.settings matches 2 run setblock ~-10 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:0,posZ:0,name:"bastionbuilder:fast/un/p/stages_stage_3_1_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-10 ~1 ~-7 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-10 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:0,posZ:0,name:"bastionbuilder:fast/un/pb/stages_stage_3_1_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-10 ~1 ~-7 redstone_block
setblock ~-10 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:0,posZ:1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_1_2"}
execute positioned ~-10 ~ ~-7 run function bastionbuilder:internal/fast/seed_sb
setblock ~-10 ~1 ~-7 redstone_block
fill ~-10 ~ ~-7 ~-10 ~1 ~-7 polished_blackstone_bricks
execute positioned ~-1 ~1 ~-2 run function bastionbuilder:internal/place/blocks/gold
