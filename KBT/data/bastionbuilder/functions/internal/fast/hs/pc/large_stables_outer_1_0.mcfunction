setblock ~8 ~1 ~1 air
execute if score #run_floor kbt.settings matches 2 run setblock ~7 ~1 ~3 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~7 ~1 ~5 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~8 ~1 ~3 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~8 ~1 ~4 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~8 ~1 ~5 netherrack
fill ~1 ~5 ~ ~6 ~5 ~7 blackstone replace gilded_blackstone
setblock ~ ~3 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:2,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/large_stables_outer_1_0"}
execute positioned ~ ~3 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~4 ~2 redstone_block
fill ~ ~3 ~2 ~ ~4 ~2 air
execute positioned ~7 ~1 ~4 run function bastionbuilder:internal/place/mobs/hoglin
execute positioned ~8 ~1 ~1 run function bastionbuilder:internal/place/blocks/gold
