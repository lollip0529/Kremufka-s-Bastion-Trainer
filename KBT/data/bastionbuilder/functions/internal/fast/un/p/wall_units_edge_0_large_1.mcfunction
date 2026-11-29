execute unless score #run_floor kbt.settings matches 2 run setblock ~-8 ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"bastionbuilder:fast/un/p/wall_units_edge_0_large_1"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-8 ~1 ~1 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-8 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/wall_units_edge_0_large_1"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-8 ~1 ~ redstone_block
setblock ~-8 ~ ~5 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-5,integrity:0.01f,name:"bastionbuilder:fast/un/pg/wall_units_edge_0_large_1"}
execute positioned ~-8 ~ ~5 run function bastionbuilder:internal/fast/seed_sb
setblock ~-8 ~1 ~5 redstone_block
fill ~-8 ~ ~5 ~-8 ~1 ~5 polished_blackstone_bricks
