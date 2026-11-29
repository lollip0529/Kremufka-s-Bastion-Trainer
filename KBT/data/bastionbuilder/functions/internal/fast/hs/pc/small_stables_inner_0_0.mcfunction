execute if score #run_floor kbt.settings matches 2 run setblock ~4 ~3 ~2 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~4 ~3 ~3 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~6 ~3 ~2 netherrack
fill ~ ~ ~ ~11 ~5 ~7 blackstone replace gilded_blackstone
setblock ~ ~1 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_inner_0_0"}
execute positioned ~ ~1 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~2 ~2 redstone_block
fill ~ ~1 ~2 ~ ~2 ~2 air
execute positioned ~5 ~1 ~3 run function bastionbuilder:internal/place/mobs/hoglin
