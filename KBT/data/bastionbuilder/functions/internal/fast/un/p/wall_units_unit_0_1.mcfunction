execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-7,name:"bastionbuilder:fast/un/p/wall_units_unit_0_1"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~7 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/wall_units_unit_0_1"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~ redstone_block
setblock ~-7 ~ ~10 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:0,posZ:-10,integrity:0.01f,name:"bastionbuilder:fast/un/pg/wall_units_unit_0_1"}
execute positioned ~-7 ~ ~10 run function bastionbuilder:internal/fast/seed_sb
setblock ~-7 ~1 ~10 redstone_block
fill ~-7 ~ ~10 ~-7 ~1 ~10 polished_blackstone_bricks
execute positioned ~-5 ~1 ~10 run function bastionbuilder:internal/place/blocks/gold
