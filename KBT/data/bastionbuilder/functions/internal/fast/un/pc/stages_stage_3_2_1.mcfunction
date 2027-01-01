execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-7 ~ ~2 ~-1 ~2 ~10 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-3 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:0,posZ:2,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_2_1"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~-3 ~ ~ run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-3 ~1 ~ redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-3 ~ ~ ~-3 ~1 ~ cracked_polished_blackstone_bricks
