data merge block ~8 ~1 ~3 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~ ~ ~ ~8 ~1 ~10 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~4 ~ ~8 structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:0,posZ:-8,integrity:0.01f,name:"bastionbuilder:fast/un/pg/center_pieces_center_0_0"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~4 ~ ~8 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~4 ~1 ~8 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~4 ~ ~8 ~4 ~1 ~8 cracked_polished_blackstone_bricks
execute positioned ~8 ~1 ~3 run function bastionbuilder:internal/utils/chest_loot/mark_chest
