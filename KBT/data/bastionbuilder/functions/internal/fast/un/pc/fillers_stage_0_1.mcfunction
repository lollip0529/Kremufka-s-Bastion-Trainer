fill ~-6 ~ ~ ~-4 ~ ~2 blackstone replace gilded_blackstone
setblock ~-7 ~ ~7 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:0,posZ:-7,integrity:0.01f,name:"bastionbuilder:fast/un/pg/fillers_stage_0_1"}
execute positioned ~-7 ~ ~7 run function bastionbuilder:internal/fast/seed_sb
setblock ~-7 ~1 ~7 redstone_block
fill ~-7 ~ ~7 ~-7 ~1 ~7 polished_blackstone_bricks
