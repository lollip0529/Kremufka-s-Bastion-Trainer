scoreboard players set #bb_cur_var bastion.temp 1
execute unless score #bb_clean kbt.settings matches 1 run function bastionbuilder:internal/fast/hs/ramp_r2_base_full
execute if score #bb_clean kbt.settings matches 1 unless score #bb_slot_prev bastion.temp matches 1 run function bastionbuilder:internal/fast/hs/ramp_r2_base_full
execute if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 1 run function bastionbuilder:internal/fast/hs/ramp_r2_base_clean
execute unless score #run_floor kbt.settings matches 2 if score #bb_inplace kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 0 run function bastionbuilder:internal/fast/hs/ramp_r2_clear_plate
setblock ~ ~14 ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-14,posZ:-15,integrity:0.01f,name:"bastionbuilder:fast/hs/ramp/r2_ov0"}
execute positioned ~ ~14 ~15 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~15 ~15 redstone_block
fill ~ ~14 ~15 ~ ~15 ~15 air
setblock ~ ~14 ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-14,posZ:-15,integrity:0.0001f,name:"bastionbuilder:fast/hs/ramp/r2_ov1"}
execute positioned ~ ~14 ~15 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~15 ~15 redstone_block
fill ~ ~14 ~15 ~ ~15 ~15 air
scoreboard players add current bastion.rng 3
function bastionbuilder:internal/extensions/hoglin_stable/ramparts/ramparts_2/rot_0
