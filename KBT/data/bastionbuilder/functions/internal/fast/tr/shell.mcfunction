execute unless score #bb_clean_fixed kbt.settings matches 1 run function bastionbuilder:internal/fast/tr/shell_full
execute if score #bb_clean_fixed kbt.settings matches 1 unless score #bb_ov_rng bastion.temp = #bb_tr_shell_start bastion.temp run function bastionbuilder:internal/fast/tr/shell_clean
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ov_rng bastion.temp = #bb_tr_shell_start bastion.temp if score #bb_decay_same bastion.temp matches 0 run function bastionbuilder:internal/fast/tr/shell_clean
scoreboard players operation #bb_tr_shell_start bastion.temp = #bb_ov_rng bastion.temp
scoreboard players operation #bb_tr_decay bastion.temp = #t_decay kbt.settings
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:-4,posZ:-32,integrity:0.01f,name:"bastionbuilder:fast/tr/sh_oair"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~2 ~4 ~32 integrity set value 0.02f
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
scoreboard players operation #bb_tr_shell_0 bastion.temp = #bb_ov_rng bastion.temp
execute unless score #t_decay kbt.settings matches 0 run setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:42,posZ:-30,integrity:0.105f,name:"bastionbuilder:fast/tr/sh_rair"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~2 ~4 ~32 integrity set value 0.210f
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
scoreboard players operation #bb_tr_shell_1 bastion.temp = #bb_ov_rng bastion.temp
execute unless score #t_decay kbt.settings matches 0 run setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:5,posY:-4,posZ:-30,integrity:0.01f,name:"bastionbuilder:fast/tr/sh_fgild"}
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
scoreboard players operation #bb_tr_shell_2 bastion.temp = #bb_ov_rng bastion.temp
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
execute positioned ~19 ~11 ~15 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~19 ~11 ~27 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~20 ~36 ~4 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~18 ~36 ~4 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~19 ~36 ~5 run function bastionbuilder:internal/place/mobs/piglin_melee
