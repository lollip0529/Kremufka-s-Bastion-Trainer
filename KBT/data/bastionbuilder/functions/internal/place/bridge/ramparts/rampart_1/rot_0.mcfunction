scoreboard players set #bb_cur_var bastion.temp 1
scoreboard players set #bb_keep_slot bastion.temp 0
execute unless score #bb_clean kbt.settings matches 1 run function bastionbuilder:internal/fast/br/ramp_r1_base_full
execute if score #bb_clean kbt.settings matches 1 unless score #bb_slot_prev bastion.temp matches 1 run function bastionbuilder:internal/fast/br/ramp_r1_base_full
execute if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 1 run function bastionbuilder:internal/fast/br/ramp_r1_base_clean
execute if score #bb_keep_slot bastion.temp matches 0 run function bastionbuilder:internal/fast/br/ramp_r1_roll
scoreboard players add current bastion.rng 10
function bastionbuilder:internal/extensions/bridge/ramparts/rampart_1/rot_0
