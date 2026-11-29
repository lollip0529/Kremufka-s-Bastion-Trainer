data merge block ~-1 ~1 ~-5 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-3 ~1 ~-6 netherrack
fill ~-10 ~3 ~-1 ~-10 ~3 ~-1 blackstone replace gilded_blackstone
setblock ~-13 ~4 ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:3,posY:-1,posZ:6,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/large_stables_inner_3_2"}
execute positioned ~-13 ~4 ~-7 run function bastionbuilder:internal/fast/seed_sb
setblock ~-13 ~5 ~-7 redstone_block
fill ~-13 ~4 ~-7 ~-13 ~5 ~-7 air
execute positioned ~-3 ~1 ~-3 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-3 ~1 ~-6 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-1 ~1 ~-5 run function bastionbuilder:internal/utils/chest_loot/mark_chest
