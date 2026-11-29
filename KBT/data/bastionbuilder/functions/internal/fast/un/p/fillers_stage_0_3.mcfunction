execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-4,name:"bastionbuilder:fast/un/p/fillers_stage_0_3"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~-7 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~-11 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/fillers_stage_0_3"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~-11 redstone_block
setblock ~ ~ ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:4,posY:0,posZ:4,integrity:0.01f,name:"bastionbuilder:fast/un/pg/fillers_stage_0_3"}
execute positioned ~ ~ ~-6 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~-6 redstone_block
fill ~ ~ ~-6 ~ ~1 ~-6 polished_blackstone_bricks
