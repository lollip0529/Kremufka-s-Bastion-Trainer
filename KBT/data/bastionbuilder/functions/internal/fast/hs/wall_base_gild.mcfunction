scoreboard players operation #bb_hs_wall_start bastion.temp = #bb_ov_rng bastion.temp
setblock ~-16 ~-1 ~16 structure_block{mode:"LOAD",rotation:"NONE",integrity:0.01f,name:"bastionbuilder:fast/hs/wall_base_ov0"}
execute positioned ~-16 ~-1 ~16 run function bastionbuilder:internal/fast/seed_sb
scoreboard players operation #bb_hs_wall_0 bastion.temp = #bb_ov_rng bastion.temp
setblock ~-16 ~ ~16 redstone_block
fill ~-16 ~-1 ~16 ~-16 ~ ~16 air
