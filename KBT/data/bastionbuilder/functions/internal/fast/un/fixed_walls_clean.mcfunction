setblock ~-15 ~8 ~35 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-8,posZ:-17,integrity:0.01f,name:"bastionbuilder:fast/un/fixed_walls_gr"}
execute store result block ~-15 ~8 ~35 seed long 1 run scoreboard players get #bb_un_walls_0 bastion.temp
setblock ~-15 ~9 ~35 redstone_block
fill ~-15 ~8 ~35 ~-15 ~9 ~35 air
setblock ~-15 ~8 ~35 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-8,posZ:-17,integrity:0.0001f,name:"bastionbuilder:fast/un/fixed_walls_gr"}
execute store result block ~-15 ~8 ~35 seed long 1 run scoreboard players get #bb_un_walls_1 bastion.temp
setblock ~-15 ~9 ~35 redstone_block
fill ~-15 ~8 ~35 ~-15 ~9 ~35 air
