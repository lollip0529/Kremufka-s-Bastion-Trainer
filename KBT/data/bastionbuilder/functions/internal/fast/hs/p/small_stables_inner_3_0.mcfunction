execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/p/small_stables_inner_3_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/small_stables_inner_3_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~ ~2 ~4 structure_block{mode:"LOAD",rotation:"NONE",posX:7,posY:-2,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_inner_3_0"}
execute positioned ~ ~2 ~4 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~3 ~4 redstone_block
fill ~ ~2 ~4 ~ ~3 ~4 air
execute positioned ~5 ~1 ~5 run function bastionbuilder:internal/place/mobs/piglin
