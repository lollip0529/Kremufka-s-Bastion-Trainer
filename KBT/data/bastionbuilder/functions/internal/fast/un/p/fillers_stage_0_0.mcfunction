execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~2 ~3 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-2,posZ:-3,name:"bastionbuilder:fast/un/p/fillers_stage_0_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~3 ~3 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/fillers_stage_0_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~ ~3 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:2,integrity:0.01f,name:"bastionbuilder:fast/un/pg/fillers_stage_0_0"}
execute positioned ~ ~3 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~4 ~2 redstone_block
fill ~ ~3 ~2 ~ ~4 ~2 cracked_polished_blackstone_bricks
