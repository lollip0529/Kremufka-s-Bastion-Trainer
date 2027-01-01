execute unless score #bb_u_keep bastion.temp matches 1 run fill ~4 ~1 ~ ~9 ~2 ~7 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:4,posY:1,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_0_0"}
execute unless score #bb_u_keep bastion.temp matches 1 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~1 ~ redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~ ~ ~ ~ ~1 ~ polished_blackstone_bricks
