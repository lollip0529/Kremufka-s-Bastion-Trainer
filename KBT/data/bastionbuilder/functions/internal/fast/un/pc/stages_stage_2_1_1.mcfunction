fill ~-7 ~ ~ ~ ~6 ~11 blackstone replace gilded_blackstone
setblock ~-7 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_2_1_1"}
execute positioned ~-7 ~ ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~-7 ~1 ~ redstone_block
fill ~-7 ~ ~ ~-7 ~1 ~ cracked_polished_blackstone_bricks
execute positioned ~-1 ~2 ~2 run function bastionbuilder:internal/place/mobs/piglin
