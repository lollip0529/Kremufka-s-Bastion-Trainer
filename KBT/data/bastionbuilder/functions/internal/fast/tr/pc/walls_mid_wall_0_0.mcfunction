data merge block ~3 ~11 ~22 {Items:[],LootTable:"minecraft:chests/bastion_other"}
fill ~ ~ ~5 ~4 ~14 ~20 blackstone replace gilded_blackstone
setblock ~ ~ ~5 structure_block{mode:"LOAD",rotation:"NONE",integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_mid_wall_0_0"}
execute positioned ~ ~ ~5 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~5 redstone_block
fill ~ ~ ~5 ~ ~1 ~5 air
execute positioned ~1 ~2 ~10 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~1 ~2 ~13 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~2 ~11 ~21 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~3 ~11 ~22 run function bastionbuilder:internal/utils/chest_loot/mark_chest
