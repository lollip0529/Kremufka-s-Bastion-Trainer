setblock ~8 ~1 ~6 air
fill ~7 ~ ~2 ~9 ~3 ~7 blackstone replace gilded_blackstone
setblock ~ ~ ~5 structure_block{mode:"LOAD",rotation:"NONE",posX:7,posY:0,posZ:-3,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_inner_1_0"}
execute positioned ~ ~ ~5 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~5 redstone_block
fill ~ ~ ~5 ~ ~1 ~5 air
execute positioned ~5 ~1 ~3 run function bastionbuilder:internal/place/mobs/hoglin
execute positioned ~8 ~1 ~6 run function bastionbuilder:internal/place/blocks/gold
