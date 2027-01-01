setblock ~-5 ~1 ~10 air
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-6 ~ ~ ~-4 ~ ~2 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-7 ~ ~10 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:0,posZ:-10,integrity:0.01f,name:"bastionbuilder:fast/un/pg/wall_units_unit_0_1"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~-7 ~ ~10 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-7 ~1 ~10 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-7 ~ ~10 ~-7 ~1 ~10 polished_blackstone_bricks
execute positioned ~-5 ~1 ~10 run function bastionbuilder:internal/place/blocks/gold
