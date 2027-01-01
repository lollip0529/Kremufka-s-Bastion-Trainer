execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-6 ~ ~ ~-4 ~ ~2 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-7 ~ ~7 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:0,posZ:-7,integrity:0.01f,name:"bastionbuilder:fast/un/pg/fillers_stage_0_1"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~-7 ~ ~7 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-7 ~1 ~7 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-7 ~ ~7 ~-7 ~1 ~7 polished_blackstone_bricks
