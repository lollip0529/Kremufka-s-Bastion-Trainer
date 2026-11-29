data merge block ~1 ~1 ~5 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #run_floor kbt.settings matches 2 run setblock ~3 ~1 ~6 netherrack
fill ~10 ~3 ~1 ~10 ~3 ~1 blackstone replace gilded_blackstone
setblock ~ ~3 ~4 structure_block{mode:"LOAD",rotation:"NONE",posX:10,posY:0,posZ:-3,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/large_stables_inner_3_0"}
execute positioned ~ ~3 ~4 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~4 ~4 redstone_block
fill ~ ~3 ~4 ~ ~4 ~4 air
execute positioned ~3 ~1 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~3 ~1 ~6 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~1 ~1 ~5 run function bastionbuilder:internal/utils/chest_loot/mark_chest
