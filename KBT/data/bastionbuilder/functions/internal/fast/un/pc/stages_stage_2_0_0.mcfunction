fill ~ ~ ~ ~11 ~6 ~7 blackstone replace gilded_blackstone
setblock ~ ~ ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_2_0_0"}
execute positioned ~ ~ ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~2 redstone_block
fill ~ ~ ~2 ~ ~1 ~2 polished_blackstone_bricks
execute positioned ~2 ~2 ~1 run function bastionbuilder:internal/place/mobs/piglin
