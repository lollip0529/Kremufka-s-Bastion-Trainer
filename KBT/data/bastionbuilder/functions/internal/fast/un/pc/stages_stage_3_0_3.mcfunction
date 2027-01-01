execute unless score #bb_u_keep bastion.temp matches 1 run fill ~ ~1 ~-9 ~7 ~2 ~-4 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~ ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:1,posZ:-3,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_0_3"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~ ~ ~-6 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~1 ~-6 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~ ~ ~-6 ~ ~1 ~-6 polished_blackstone_bricks
