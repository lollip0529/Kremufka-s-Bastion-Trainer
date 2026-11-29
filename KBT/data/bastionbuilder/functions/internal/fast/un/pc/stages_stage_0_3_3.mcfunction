setblock ~6 ~4 ~ air
fill ~ ~1 ~-5 ~3 ~5 ~-1 blackstone replace gilded_blackstone
setblock ~ ~ ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:1,posZ:1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_0_3_3"}
execute positioned ~ ~ ~-6 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~-6 redstone_block
fill ~ ~ ~-6 ~ ~1 ~-6 polished_blackstone_bricks
execute positioned ~1 ~2 ~-6 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~6 ~4 ~ run function bastionbuilder:internal/place/blocks/gold
