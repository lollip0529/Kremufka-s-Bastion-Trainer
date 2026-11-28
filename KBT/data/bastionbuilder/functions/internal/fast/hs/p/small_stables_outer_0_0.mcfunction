execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/p/small_stables_outer_0_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/small_stables_outer_0_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~ ~1 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_outer_0_0"}
execute positioned ~ ~1 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~2 ~2 redstone_block
fill ~ ~1 ~2 ~ ~2 ~2 air
execute positioned ~6 ~1 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~7 ~1 ~1 run function bastionbuilder:internal/place/mobs/piglin
