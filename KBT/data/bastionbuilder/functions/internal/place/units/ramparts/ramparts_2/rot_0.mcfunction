scoreboard players set #bb_cur_var bastion.temp 2
scoreboard players set #bb_keep_slot bastion.temp 0
execute unless score #bb_clean kbt.settings matches 1 run function bastionbuilder:internal/fast/un/ramp_r2_base_full
execute if score #bb_clean kbt.settings matches 1 unless score #bb_slot_prev bastion.temp matches 2 run function bastionbuilder:internal/fast/un/ramp_r2_base_full
execute if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 2 run function bastionbuilder:internal/fast/un/ramp_r2_base_clean
execute if score #bb_keep_slot bastion.temp matches 0 run function bastionbuilder:internal/fast/un/ramp_r2_roll
scoreboard players add current bastion.rng 3
function bastionbuilder:internal/extensions/units/ramparts/ramparts_2/rot_0
