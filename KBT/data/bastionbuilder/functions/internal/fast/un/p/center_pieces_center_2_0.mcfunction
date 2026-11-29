execute unless score #run_floor kbt.settings matches 2 run setblock ~1 ~ ~8 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:0,posZ:-8,name:"bastionbuilder:fast/un/p/center_pieces_center_2_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~1 ~1 ~8 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/center_pieces_center_2_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~2 ~ ~7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-7,integrity:0.01f,name:"bastionbuilder:fast/un/pg/center_pieces_center_2_0"}
execute positioned ~2 ~ ~7 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~1 ~7 redstone_block
fill ~2 ~ ~7 ~2 ~1 ~7 polished_blackstone_bricks
execute positioned ~1 ~1 ~7 run function bastionbuilder:internal/utils/chest_loot/mark_chest
