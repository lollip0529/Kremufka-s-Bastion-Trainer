data merge block ~1 ~1 ~7 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~2 ~ ~ ~8 ~1 ~10 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~2 ~ ~7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-7,integrity:0.01f,name:"bastionbuilder:fast/un/pg/center_pieces_center_2_0"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~2 ~ ~7 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~2 ~1 ~7 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~2 ~ ~7 ~2 ~1 ~7 polished_blackstone_bricks
execute positioned ~1 ~1 ~7 run function bastionbuilder:internal/utils/chest_loot/mark_chest
