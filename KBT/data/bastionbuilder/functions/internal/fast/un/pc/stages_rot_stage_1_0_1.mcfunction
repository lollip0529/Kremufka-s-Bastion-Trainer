fill ~-7 ~ ~ ~ ~6 ~11 blackstone replace gilded_blackstone
setblock ~-7 ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_rot_stage_1_0_1"}
execute positioned ~-7 ~ ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~-7 ~1 ~1 redstone_block
fill ~-7 ~ ~1 ~-7 ~1 ~1 polished_blackstone_bricks
