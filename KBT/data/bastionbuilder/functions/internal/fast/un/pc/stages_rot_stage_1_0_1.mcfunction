execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-7 ~ ~ ~ ~6 ~11 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-7 ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_rot_stage_1_0_1"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~-7 ~ ~1 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-7 ~1 ~1 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-7 ~ ~1 ~-7 ~1 ~1 polished_blackstone_bricks
