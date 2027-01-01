execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-7 ~ ~ ~ ~6 ~11 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-7 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_2_1_1"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~-7 ~ ~ run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-7 ~1 ~ redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-7 ~ ~ ~-7 ~1 ~ cracked_polished_blackstone_bricks
execute positioned ~-1 ~2 ~2 run function bastionbuilder:internal/place/mobs/piglin
