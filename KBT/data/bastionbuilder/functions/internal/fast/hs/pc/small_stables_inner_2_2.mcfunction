data merge block ~-3 ~1 ~-6 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
fill ~-9 ~ ~-7 ~-1 ~5 ~ blackstone replace gilded_blackstone
setblock ~-8 ~4 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-4,posZ:-3,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_inner_2_2"}
execute positioned ~-8 ~4 ~-4 run function bastionbuilder:internal/fast/seed_sb
setblock ~-8 ~5 ~-4 redstone_block
fill ~-8 ~4 ~-4 ~-8 ~5 ~-4 air
execute positioned ~-4 ~1 ~-2 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-6 ~1 ~-4 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~-7 ~1 ~-2 run function bastionbuilder:internal/place/mobs/hoglin
execute positioned ~-3 ~1 ~-6 run function bastionbuilder:internal/utils/chest_loot/mark_chest
