data merge block ~3 ~1 ~6 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
fill ~1 ~ ~ ~9 ~5 ~7 blackstone replace gilded_blackstone
setblock ~1 ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_inner_2_0"}
execute positioned ~1 ~ ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~1 ~1 redstone_block
fill ~1 ~ ~1 ~1 ~1 ~1 air
execute positioned ~4 ~1 ~2 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~6 ~1 ~4 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~7 ~1 ~2 run function bastionbuilder:internal/place/mobs/hoglin
execute positioned ~3 ~1 ~6 run function bastionbuilder:internal/utils/chest_loot/mark_chest
