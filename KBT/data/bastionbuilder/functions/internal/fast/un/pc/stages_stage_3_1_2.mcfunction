setblock ~-1 ~1 ~-2 air
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-9 ~ ~-6 ~-1 ~1 ~-2 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-10 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:0,posZ:1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_1_2"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~-10 ~ ~-7 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-10 ~1 ~-7 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-10 ~ ~-7 ~-10 ~1 ~-7 polished_blackstone_bricks
execute positioned ~-1 ~1 ~-2 run function bastionbuilder:internal/place/blocks/gold
