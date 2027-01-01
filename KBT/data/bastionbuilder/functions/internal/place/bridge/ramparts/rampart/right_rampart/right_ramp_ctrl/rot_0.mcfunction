scoreboard players operation #bb_slot_rng bastion.temp = #bb_b_rr bastion.temp
scoreboard players operation #bb_b_rr bastion.temp = #bb_ov_rng bastion.temp
execute if score bridge_right_rampart bastion.settings matches ..-1 run function bastionbuilder:internal/place/bridge/ramparts/rampart/random_rampart/rot_0
execute if score bridge_right_rampart bastion.settings matches 0.. run function bastionbuilder:internal/place/bridge/ramparts/rampart/right_rampart/fixed_right_ramp/rot_0
