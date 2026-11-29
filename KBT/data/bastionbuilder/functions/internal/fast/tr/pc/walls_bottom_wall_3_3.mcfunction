fill ~7 ~4 ~-4 ~23 ~15 ~ blackstone replace gilded_blackstone
setblock ~ ~4 ~-3 structure_block{mode:"LOAD",rotation:"NONE",posX:7,posY:0,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_bottom_wall_3_3"}
execute positioned ~ ~4 ~-3 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~5 ~-3 redstone_block
fill ~ ~4 ~-3 ~ ~5 ~-3 air
execute positioned ~4 ~6 ~-2 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~20 ~6 ~-2 run function bastionbuilder:internal/place/mobs/piglin
