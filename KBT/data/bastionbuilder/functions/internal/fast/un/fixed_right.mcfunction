execute unless score #bb_clean_fixed kbt.settings matches 1 run function bastionbuilder:internal/fast/un/fixed_right_full
execute if score #bb_clean_fixed kbt.settings matches 1 run data merge block ~-9 ~41 ~25 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #bb_clean_fixed kbt.settings matches 1 run data merge block ~-9 ~41 ~26 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #bb_clean_fixed kbt.settings matches 1 run data merge block ~-9 ~41 ~30 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #bb_clean_fixed kbt.settings matches 1 unless score #bb_ov_rng bastion.temp = #bb_un_right_start bastion.temp run function bastionbuilder:internal/fast/un/fixed_right_clean
scoreboard players operation #bb_un_right_start bastion.temp = #bb_ov_rng bastion.temp
setblock ~-18 ~43 ~18 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-19,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/un/fixed_right_ov0"}
execute positioned ~-18 ~43 ~18 run function bastionbuilder:internal/fast/seed_sb
scoreboard players operation #bb_un_right_0 bastion.temp = #bb_ov_rng bastion.temp
setblock ~-18 ~44 ~18 redstone_block
fill ~-18 ~43 ~18 ~-18 ~44 ~18 air
setblock ~-18 ~43 ~18 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-19,posZ:0,integrity:0.0001f,name:"bastionbuilder:fast/un/fixed_right_ov1"}
execute positioned ~-18 ~43 ~18 run function bastionbuilder:internal/fast/seed_sb
scoreboard players operation #bb_un_right_1 bastion.temp = #bb_ov_rng bastion.temp
setblock ~-18 ~44 ~18 redstone_block
fill ~-18 ~43 ~18 ~-18 ~44 ~18 polished_blackstone_bricks
