fill ~-10 ~ ~-7 ~-2 ~2 ~-1 blackstone replace gilded_blackstone
setblock ~-1 ~ ~-3 structure_block{mode:"LOAD",rotation:"NONE",posX:-9,posY:0,posZ:-4,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_2_2"}
execute positioned ~-1 ~ ~-3 run function bastionbuilder:internal/fast/seed_sb
setblock ~-1 ~1 ~-3 redstone_block
fill ~-1 ~ ~-3 ~-1 ~1 ~-3 polished_blackstone_bricks
