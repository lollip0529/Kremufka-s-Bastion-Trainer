fill ~-13 ~ ~-15 ~ ~5 ~ blackstone replace gilded_blackstone
setblock ~-9 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:0,posZ:-15,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/stairs_stairs_1_3_2"}
execute positioned ~-9 ~ ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~-9 ~1 ~ redstone_block
fill ~-9 ~ ~ ~-9 ~1 ~ air
