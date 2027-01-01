setblock ~ ~4 ~6 air
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~1 ~1 ~ ~5 ~5 ~3 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~ ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:1,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_0_3_0"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~ ~ ~2 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~1 ~2 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~ ~ ~2 ~ ~1 ~2 polished_blackstone_bricks
execute positioned ~6 ~2 ~1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~ ~4 ~6 run function bastionbuilder:internal/place/blocks/gold
