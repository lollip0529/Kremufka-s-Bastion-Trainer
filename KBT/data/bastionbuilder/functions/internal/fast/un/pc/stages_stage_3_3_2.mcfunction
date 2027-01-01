execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-8 ~ ~-6 ~-1 ~2 ~-3 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-3 ~ ~-5 structure_block{mode:"LOAD",rotation:"NONE",posX:-5,posY:0,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_3_2"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~-3 ~ ~-5 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-3 ~1 ~-5 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-3 ~ ~-5 ~-3 ~1 ~-5 cracked_polished_blackstone_bricks
