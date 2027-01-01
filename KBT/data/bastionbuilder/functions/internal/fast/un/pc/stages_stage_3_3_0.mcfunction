execute unless score #bb_u_keep bastion.temp matches 1 run fill ~1 ~ ~3 ~8 ~2 ~6 blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~ ~3 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:0,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_3_0"}
execute unless score #bb_u_keep bastion.temp matches 1 positioned ~ ~ ~3 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~1 ~3 redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~ ~ ~3 ~ ~1 ~3 polished_blackstone_bricks
