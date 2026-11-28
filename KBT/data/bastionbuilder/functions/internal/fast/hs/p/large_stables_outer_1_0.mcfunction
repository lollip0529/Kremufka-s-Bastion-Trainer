execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/p/large_stables_outer_1_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/large_stables_outer_1_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~ ~3 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:2,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/large_stables_outer_1_0"}
execute positioned ~ ~3 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~4 ~2 redstone_block
fill ~ ~3 ~2 ~ ~4 ~2 air
execute positioned ~7 ~1 ~4 run function bastionbuilder:internal/place/mobs/hoglin
execute positioned ~8 ~1 ~1 run function bastionbuilder:internal/place/blocks/gold
