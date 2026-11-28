fill ~-7 ~1 ~4 ~ ~2 ~9 blackstone replace gilded_blackstone
setblock ~-3 ~ ~10 structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:1,posZ:-6,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_0_1"}
execute positioned ~-3 ~ ~10 run function bastionbuilder:internal/fast/seed_sb
setblock ~-3 ~1 ~10 redstone_block
fill ~-3 ~ ~10 ~-3 ~1 ~10 polished_blackstone_bricks
