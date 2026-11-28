execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~3 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-3,name:"bastionbuilder:fast/un/p/stages_stage_1_3_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~3 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/stages_stage_1_3_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute positioned ~5 ~2 ~4 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~4 ~4 ~1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~7 ~4 ~6 run function bastionbuilder:internal/place/blocks/gold
