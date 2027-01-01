execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-6 ~ ~1 ~-3 ~2 ~8 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-7 ~ ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:0,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_3_1"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~-7 ~ ~2 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-7 ~1 ~2 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-7 ~ ~2 ~-7 ~1 ~2 polished_blackstone_bricks
