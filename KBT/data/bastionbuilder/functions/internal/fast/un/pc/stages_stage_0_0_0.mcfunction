setblock ~7 ~1 ~6 air
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~ ~ ~4 ~2 ~ ~6 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~2 ~3 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-2,posZ:1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_0_0_0"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~ ~2 ~3 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~3 ~3 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~ ~2 ~3 ~ ~3 ~3 cracked_polished_blackstone_bricks
execute positioned ~7 ~1 ~6 run function bastionbuilder:internal/place/blocks/gold
execute positioned ~7 ~2 ~1 run function bastionbuilder:internal/place/mobs/piglin
