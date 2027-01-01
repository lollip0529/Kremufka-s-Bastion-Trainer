setblock ~ ~4 ~-6 air
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-5 ~1 ~-3 ~-1 ~5 ~ blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-11 ~ ~-2 structure_block{mode:"LOAD",rotation:"NONE",posX:6,posY:1,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_0_3_2"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~-11 ~ ~-2 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~-11 ~1 ~-2 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~-11 ~ ~-2 ~-11 ~1 ~-2 polished_blackstone_bricks
execute positioned ~-6 ~2 ~-1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~ ~4 ~-6 run function bastionbuilder:internal/place/blocks/gold
