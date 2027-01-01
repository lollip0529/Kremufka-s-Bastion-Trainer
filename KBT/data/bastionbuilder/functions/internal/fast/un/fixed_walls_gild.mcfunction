scoreboard players operation #bb_un_walls_start bastion.temp = #bb_ov_rng bastion.temp
setblock ~-15 ~8 ~35 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-8,posZ:-17,integrity:0.01f,name:"bastionbuilder:fast/un/fixed_walls_ov0"}
execute positioned ~-15 ~8 ~35 run function bastionbuilder:internal/fast/seed_sb
scoreboard players operation #bb_un_walls_0 bastion.temp = #bb_ov_rng bastion.temp
setblock ~-15 ~9 ~35 redstone_block
fill ~-15 ~8 ~35 ~-15 ~9 ~35 air
