scoreboard players operation #bb_slot_rng bastion.temp = #bb_s_lw bastion.temp
scoreboard players operation #bb_s_lw bastion.temp = #bb_ov_rng bastion.temp
execute if score stables_left_gap bastion.settings matches ..-1 run function bastionbuilder:internal/place/hoglin_stable/walls/wall/random_wall/rot_270
execute if score stables_left_gap bastion.settings matches 0.. run function bastionbuilder:internal/place/hoglin_stable/walls/wall/left_wall/fixed_left_wall/rot_270
