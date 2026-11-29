execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/p/stages_rot_stage_1_0_1"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/stages_rot_stage_1_0_1"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~ redstone_block
setblock ~-7 ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_rot_stage_1_0_1"}
execute positioned ~-7 ~ ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~-7 ~1 ~1 redstone_block
fill ~-7 ~ ~1 ~-7 ~1 ~1 polished_blackstone_bricks
