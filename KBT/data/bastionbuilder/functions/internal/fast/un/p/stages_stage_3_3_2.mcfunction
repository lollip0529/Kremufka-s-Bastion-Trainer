execute unless score #run_floor kbt.settings matches 2 run setblock ~-8 ~ ~-3 structure_block{mode:"LOAD",rotation:"NONE",posX:-3,posY:0,posZ:-4,name:"bastionbuilder:fast/un/p/stages_stage_3_3_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-8 ~1 ~-3 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-8 ~ ~-3 structure_block{mode:"LOAD",rotation:"NONE",posX:-3,posY:0,posZ:-4,name:"bastionbuilder:fast/un/pb/stages_stage_3_3_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-8 ~1 ~-3 redstone_block
setblock ~-3 ~ ~-5 structure_block{mode:"LOAD",rotation:"NONE",posX:-5,posY:0,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_3_2"}
execute positioned ~-3 ~ ~-5 run function bastionbuilder:internal/fast/seed_sb
setblock ~-3 ~1 ~-5 redstone_block
fill ~-3 ~ ~-5 ~-3 ~1 ~-5 cracked_polished_blackstone_bricks
