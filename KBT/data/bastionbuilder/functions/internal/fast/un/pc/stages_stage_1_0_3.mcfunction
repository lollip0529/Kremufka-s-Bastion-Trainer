setblock ~5 ~1 ~-7 air
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~ ~ ~-11 ~7 ~6 ~ blackstone replace gilded_blackstone
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-11,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_1_0_3"}
execute unless score #bb_u_keep bastion.temp matches 1 run function bastionbuilder:internal/fast/seed_sb
execute unless score #bb_u_keep bastion.temp matches 1 run setblock ~ ~1 ~ redstone_block
execute unless score #bb_u_keep bastion.temp matches 1 run fill ~ ~ ~ ~ ~1 ~ polished_blackstone_bricks
execute positioned ~5 ~1 ~-7 run function bastionbuilder:internal/place/blocks/gold
execute positioned ~1 ~2 ~-3 run function bastionbuilder:internal/place/mobs/piglin
