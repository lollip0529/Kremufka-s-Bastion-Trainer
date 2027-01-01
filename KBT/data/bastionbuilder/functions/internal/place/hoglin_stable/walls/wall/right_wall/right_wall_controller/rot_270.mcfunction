scoreboard players operation #bb_slot_rng bastion.temp = #bb_s_rw bastion.temp
scoreboard players operation #bb_s_rw bastion.temp = #bb_ov_rng bastion.temp
execute if score stables_right_gap bastion.settings matches ..-1 run function bastionbuilder:internal/place/hoglin_stable/walls/wall/random_wall/rot_270
execute if score stables_right_gap bastion.settings matches 0.. run function bastionbuilder:internal/place/hoglin_stable/walls/wall/right_wall/fixed_right_wall/rot_270
