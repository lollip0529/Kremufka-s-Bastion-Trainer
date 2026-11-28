execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/p/stages_stage_0_0_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~-7 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/stages_stage_0_0_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~-7 redstone_block
setblock ~-11 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:9,posY:0,posZ:1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_0_0_2"}
execute positioned ~-11 ~ ~-7 run function bastionbuilder:internal/fast/seed_sb
setblock ~-11 ~1 ~-7 redstone_block
fill ~-11 ~ ~-7 ~-11 ~1 ~-7 polished_blackstone_bricks
execute positioned ~-7 ~1 ~-6 run function bastionbuilder:internal/place/blocks/gold
execute positioned ~-7 ~2 ~-1 run function bastionbuilder:internal/place/mobs/piglin
