execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-9 ~1 ~-7 ~-4 ~2 ~ blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-10 ~ ~-3 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:1,posZ:-4,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_0_2"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~-10 ~ ~-3 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-10 ~1 ~-3 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-10 ~ ~-3 ~-10 ~1 ~-3 polished_blackstone_bricks
