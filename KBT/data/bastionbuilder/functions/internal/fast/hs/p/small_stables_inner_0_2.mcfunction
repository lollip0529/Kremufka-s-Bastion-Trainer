execute unless score #run_floor kbt.settings matches 2 run setblock ~-9 ~ ~-2 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:0,posZ:-5,name:"bastionbuilder:fast/hs/p/small_stables_inner_0_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-9 ~1 ~-2 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~ ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-3,name:"bastionbuilder:fast/hs/pb/small_stables_inner_0_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~-4 redstone_block
setblock ~-11 ~3 ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_inner_0_2"}
execute positioned ~-11 ~3 ~-6 run function bastionbuilder:internal/fast/seed_sb
setblock ~-11 ~4 ~-6 redstone_block
fill ~-11 ~3 ~-6 ~-11 ~4 ~-6 air
execute positioned ~-5 ~1 ~-3 run function bastionbuilder:internal/place/mobs/hoglin
