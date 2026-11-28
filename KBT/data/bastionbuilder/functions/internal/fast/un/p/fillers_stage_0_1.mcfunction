execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-7,name:"bastionbuilder:fast/un/p/fillers_stage_0_1"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~7 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/fillers_stage_0_1"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-7 ~1 ~ redstone_block
setblock ~-7 ~ ~7 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:0,posZ:-7,integrity:0.01f,name:"bastionbuilder:fast/un/pg/fillers_stage_0_1"}
execute positioned ~-7 ~ ~7 run function bastionbuilder:internal/fast/seed_sb
setblock ~-7 ~1 ~7 redstone_block
fill ~-7 ~ ~7 ~-7 ~1 ~7 polished_blackstone_bricks
