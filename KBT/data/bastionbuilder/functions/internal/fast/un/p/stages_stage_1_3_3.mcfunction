execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-4,name:"bastionbuilder:fast/un/p/stages_stage_1_3_3"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~-7 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~-11 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/stages_stage_1_3_3"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~-11 redstone_block
execute positioned ~4 ~2 ~-5 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~1 ~4 ~-4 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~6 ~4 ~-7 run function bastionbuilder:internal/place/blocks/gold
