fill ~-8 ~1 ~-7 ~-3 ~4 ~-7 blackstone replace gilded_blackstone
setblock ~-11 ~ ~-3 structure_block{mode:"LOAD",rotation:"NONE",posX:3,posY:1,posZ:-4,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_0_1_2"}
execute positioned ~-11 ~ ~-3 run function bastionbuilder:internal/fast/seed_sb
setblock ~-11 ~1 ~-3 redstone_block
fill ~-11 ~ ~-3 ~-11 ~1 ~-3 cracked_polished_blackstone_bricks
execute positioned ~-4 ~4 ~-1 run function bastionbuilder:internal/place/mobs/piglin
