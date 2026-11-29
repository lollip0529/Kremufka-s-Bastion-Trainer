fill ~-8 ~ ~-14 ~ ~5 ~ blackstone replace gilded_blackstone
setblock ~-12 ~ ~-14 structure_block{mode:"LOAD",rotation:"NONE",posX:4,posY:0,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/stairs_stairs_3_2_2"}
execute positioned ~-12 ~ ~-14 run function bastionbuilder:internal/fast/seed_sb
setblock ~-12 ~1 ~-14 redstone_block
fill ~-12 ~ ~-14 ~-12 ~1 ~-14 air
