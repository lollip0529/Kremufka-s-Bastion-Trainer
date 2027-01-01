setblock ~-16 ~-1 ~16 structure_block{mode:"LOAD",rotation:"NONE",integrity:0.01f,name:"bastionbuilder:fast/hs/wall_base_gr"}
execute store result block ~-16 ~-1 ~16 seed long 1 run scoreboard players get #bb_hs_wall_0 bastion.temp
setblock ~-16 ~ ~16 redstone_block
fill ~-16 ~-1 ~16 ~-16 ~ ~16 air
setblock ~-16 ~-1 ~16 structure_block{mode:"LOAD",rotation:"NONE",integrity:0.0001f,name:"bastionbuilder:fast/hs/wall_base_gr"}
execute store result block ~-16 ~-1 ~16 seed long 1 run scoreboard players get #bb_hs_wall_1 bastion.temp
setblock ~-16 ~ ~16 redstone_block
fill ~-16 ~-1 ~16 ~-16 ~ ~16 air
