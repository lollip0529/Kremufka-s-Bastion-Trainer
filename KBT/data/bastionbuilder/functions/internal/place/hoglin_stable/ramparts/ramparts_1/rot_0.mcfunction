scoreboard players set #bb_cur_var bastion.temp 0
scoreboard players set #bb_keep_slot bastion.temp 0
execute unless score #bb_clean kbt.settings matches 1 run function bastionbuilder:internal/fast/hs/ramp_r1_base_full
execute if score #bb_clean kbt.settings matches 1 unless score #bb_slot_prev bastion.temp matches 0 run function bastionbuilder:internal/fast/hs/ramp_r1_base_full
execute if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 0 run function bastionbuilder:internal/fast/hs/ramp_r1_base_clean
execute if score #bb_keep_slot bastion.temp matches 0 run function bastionbuilder:internal/fast/hs/ramp_r1_roll
scoreboard players add current bastion.rng 6
function bastionbuilder:internal/extensions/hoglin_stable/ramparts/ramparts_1/rot_0
