setblock ~-8 ~1 ~-1 air
execute if score #run_floor kbt.settings matches 2 run setblock ~-8 ~1 ~-5 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~-8 ~1 ~-4 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~-8 ~1 ~-3 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~-5 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~-3 netherrack
fill ~-6 ~5 ~-7 ~-1 ~5 ~ blackstone replace gilded_blackstone
setblock ~-13 ~4 ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:7,posY:1,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/large_stables_outer_1_2"}
execute positioned ~-13 ~4 ~-7 run function bastionbuilder:internal/fast/seed_sb
setblock ~-13 ~5 ~-7 redstone_block
fill ~-13 ~4 ~-7 ~-13 ~5 ~-7 air
execute positioned ~-7 ~1 ~-4 run function bastionbuilder:internal/place/mobs/hoglin
execute positioned ~-8 ~1 ~-1 run function bastionbuilder:internal/place/blocks/gold
