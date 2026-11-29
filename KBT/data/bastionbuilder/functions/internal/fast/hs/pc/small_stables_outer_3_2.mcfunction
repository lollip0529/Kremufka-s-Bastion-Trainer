execute if score #run_floor kbt.settings matches 2 run setblock ~-5 ~2 ~-7 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~-4 ~2 ~-6 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~-3 ~3 ~-7 netherrack
fill ~-9 ~ ~-7 ~-7 ~1 ~-3 blackstone replace gilded_blackstone
setblock ~-11 ~4 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:2,posY:-4,posZ:-3,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_outer_3_2"}
execute positioned ~-11 ~4 ~-4 run function bastionbuilder:internal/fast/seed_sb
setblock ~-11 ~5 ~-4 redstone_block
fill ~-11 ~4 ~-4 ~-11 ~5 ~-4 air
execute positioned ~-4 ~1 ~-6 run function bastionbuilder:internal/place/mobs/hoglin
