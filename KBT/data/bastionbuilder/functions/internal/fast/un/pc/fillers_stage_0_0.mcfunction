fill ~ ~ ~4 ~2 ~ ~6 blackstone replace gilded_blackstone
setblock ~ ~3 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:2,integrity:0.01f,name:"bastionbuilder:fast/un/pg/fillers_stage_0_0"}
execute positioned ~ ~3 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~4 ~2 redstone_block
fill ~ ~3 ~2 ~ ~4 ~2 cracked_polished_blackstone_bricks
