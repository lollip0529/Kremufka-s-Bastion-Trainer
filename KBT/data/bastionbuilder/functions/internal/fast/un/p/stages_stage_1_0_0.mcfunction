execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/p/stages_stage_1_0_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/pb/stages_stage_1_0_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~ ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_1_0_0"}
execute positioned ~ ~ ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~1 redstone_block
fill ~ ~ ~1 ~ ~1 ~1 polished_blackstone_bricks
execute positioned ~7 ~1 ~5 run function bastionbuilder:internal/place/blocks/gold
execute positioned ~3 ~2 ~1 run function bastionbuilder:internal/place/mobs/piglin
