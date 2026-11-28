fill ~ ~ ~-11 ~7 ~6 ~ blackstone replace gilded_blackstone
setblock ~ ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-4,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_2_0_3"}
execute positioned ~ ~ ~-7 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~-7 redstone_block
fill ~ ~ ~-7 ~ ~1 ~-7 polished_blackstone_bricks
execute positioned ~1 ~2 ~-2 run function bastionbuilder:internal/place/mobs/piglin
