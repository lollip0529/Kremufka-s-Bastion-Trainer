fill ~2 ~ ~1 ~10 ~2 ~7 blackstone replace gilded_blackstone
setblock ~ ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:2,posY:0,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_2_0"}
execute positioned ~ ~ ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~1 redstone_block
fill ~ ~ ~1 ~ ~1 ~1 polished_blackstone_bricks
