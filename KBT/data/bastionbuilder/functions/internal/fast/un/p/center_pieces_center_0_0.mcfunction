execute unless score #run_floor kbt.settings matches 2 run setblock ~1 ~ ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:0,posZ:-2,name:"bastionbuilder:fast/un/p/center_pieces_center_0_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~1 ~1 ~2 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/center_pieces_center_0_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~4 ~ ~8 structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:0,posZ:-8,integrity:0.01f,name:"bastionbuilder:fast/un/pg/center_pieces_center_0_0"}
execute positioned ~4 ~ ~8 run function bastionbuilder:internal/fast/seed_sb
setblock ~4 ~1 ~8 redstone_block
fill ~4 ~ ~8 ~4 ~1 ~8 cracked_polished_blackstone_bricks
execute positioned ~8 ~1 ~3 run function bastionbuilder:internal/utils/chest_loot/mark_chest
