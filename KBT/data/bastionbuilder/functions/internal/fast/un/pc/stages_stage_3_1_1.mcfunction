setblock ~-2 ~1 ~1 air
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-6 ~ ~1 ~-2 ~1 ~9 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-7 ~ ~10 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:0,posZ:-9,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_1_1"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~-7 ~ ~10 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-7 ~1 ~10 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-7 ~ ~10 ~-7 ~1 ~10 polished_blackstone_bricks
execute positioned ~-2 ~1 ~1 run function bastionbuilder:internal/place/blocks/gold
