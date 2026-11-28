execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/p/stages_stage_1_0_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~-7 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/stages_stage_1_0_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~-7 redstone_block
setblock ~-11 ~1 ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_1_0_2"}
execute positioned ~-11 ~1 ~-7 run function bastionbuilder:internal/fast/seed_sb
setblock ~-11 ~2 ~-7 redstone_block
fill ~-11 ~1 ~-7 ~-11 ~2 ~-7 cracked_polished_blackstone_bricks
execute positioned ~-7 ~1 ~-5 run function bastionbuilder:internal/place/blocks/gold
execute positioned ~-3 ~2 ~-1 run function bastionbuilder:internal/place/mobs/piglin
