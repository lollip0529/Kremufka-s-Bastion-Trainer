fill ~-4 ~5 ~-20 ~ ~14 ~-7 blackstone replace gilded_blackstone
setblock ~-4 ~ ~-19 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:5,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_mid_wall_1_2"}
execute positioned ~-4 ~ ~-19 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~1 ~-19 redstone_block
fill ~-4 ~ ~-19 ~-4 ~1 ~-19 air
execute positioned ~-1 ~7 ~-1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-1 ~7 ~-4 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-2 ~11 ~-20 run function bastionbuilder:internal/place/mobs/piglin
