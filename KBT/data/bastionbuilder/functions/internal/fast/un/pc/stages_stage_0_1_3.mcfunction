execute unless score #bb_u_keep bastion.temp matches 1 run fill ~7 ~1 ~-8 ~7 ~4 ~-3 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:7,posY:1,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_0_1_3"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~ ~ ~-7 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~1 ~-7 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~ ~ ~-7 ~ ~1 ~-7 polished_blackstone_bricks
execute positioned ~1 ~4 ~-4 run function bastionbuilder:internal/place/mobs/piglin
