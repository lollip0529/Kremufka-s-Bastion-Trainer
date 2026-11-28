execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~-8 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-3,name:"bastionbuilder:fast/un/p/stages_stage_2_0_3"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~-8 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~-11 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/stages_stage_2_0_3"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~-11 redstone_block
setblock ~ ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-4,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_2_0_3"}
execute positioned ~ ~ ~-7 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~-7 redstone_block
fill ~ ~ ~-7 ~ ~1 ~-7 polished_blackstone_bricks
execute positioned ~1 ~2 ~-2 run function bastionbuilder:internal/place/mobs/piglin
