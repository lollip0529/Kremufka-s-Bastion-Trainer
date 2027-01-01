execute unless score #bb_clean_fixed kbt.settings matches 1 run function bastionbuilder:internal/fast/br/bridge_full
execute if score #bb_clean_fixed kbt.settings matches 1 unless score #bb_ov_rng bastion.temp = #bb_br_bridge_start bastion.temp run function bastionbuilder:internal/fast/br/bridge_clean
scoreboard players operation #bb_br_bridge_start bastion.temp = #bb_ov_rng bastion.temp
setblock ~-31 ~24 ~14 structure_block{mode:"LOAD",rotation:"NONE",posX:2,posY:-3,posZ:-6,integrity:0.0001f,name:"bastionbuilder:fast/br/bridge_ov0"}
execute positioned ~-31 ~24 ~14 run function bastionbuilder:internal/fast/seed_sb
scoreboard players operation #bb_br_bridge_0 bastion.temp = #bb_ov_rng bastion.temp
setblock ~-31 ~25 ~14 redstone_block
fill ~-31 ~24 ~14 ~-31 ~25 ~14 cracked_polished_blackstone_bricks
