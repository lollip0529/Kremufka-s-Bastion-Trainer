setblock ~7 ~1 ~5 air
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~ ~ ~ ~11 ~6 ~7 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_1_0_0"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~ ~ ~1 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~1 ~1 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~ ~ ~1 ~ ~1 ~1 polished_blackstone_bricks
execute positioned ~7 ~1 ~5 run function bastionbuilder:internal/place/blocks/gold
execute positioned ~3 ~2 ~1 run function bastionbuilder:internal/place/mobs/piglin
