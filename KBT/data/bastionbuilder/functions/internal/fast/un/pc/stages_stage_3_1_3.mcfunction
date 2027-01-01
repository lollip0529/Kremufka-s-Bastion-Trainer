setblock ~2 ~1 ~-1 air
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~2 ~ ~-9 ~6 ~1 ~-1 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~ ~-1 structure_block{mode:"LOAD",rotation:"NONE",posX:2,posY:0,posZ:-8,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_1_3"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~ ~ ~-1 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~1 ~-1 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~ ~ ~-1 ~ ~1 ~-1 cracked_polished_blackstone_bricks
execute positioned ~2 ~1 ~-1 run function bastionbuilder:internal/place/blocks/gold
