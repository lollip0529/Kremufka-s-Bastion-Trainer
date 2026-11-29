execute if score #run_floor kbt.settings matches 2 run setblock ~-6 ~3 ~-2 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~-4 ~3 ~-3 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~-4 ~3 ~-2 netherrack
fill ~-11 ~ ~-7 ~ ~5 ~ blackstone replace gilded_blackstone
setblock ~-11 ~3 ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_inner_0_2"}
execute positioned ~-11 ~3 ~-6 run function bastionbuilder:internal/fast/seed_sb
setblock ~-11 ~4 ~-6 redstone_block
fill ~-11 ~3 ~-6 ~-11 ~4 ~-6 air
execute positioned ~-5 ~1 ~-3 run function bastionbuilder:internal/place/mobs/hoglin
