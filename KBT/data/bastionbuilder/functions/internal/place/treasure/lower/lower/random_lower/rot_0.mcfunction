execute if score treasure_wall bastion.settings matches -1 run scoreboard players set max bastion.rng 100
execute if score treasure_wall bastion.settings matches 0 run scoreboard players set max bastion.rng 37
execute if score treasure_wall bastion.settings matches 1 run scoreboard players set max bastion.rng 30
execute if score treasure_wall bastion.settings matches 2 run scoreboard players set max bastion.rng 33
function bastionbuilder:internal/utils/rng/new_int
scoreboard players operation #bb_wall_pick bastion.temp = out bastion.rng
execute if score treasure_wall bastion.settings matches -1 run scoreboard players operation treasure_lower bastion.temp = #bb_wall_pick bastion.temp
execute if score treasure_wall bastion.settings matches 0 run function bastionbuilder:internal/fast/tr/wall_0_pick
execute if score treasure_wall bastion.settings matches 1 run function bastionbuilder:internal/fast/tr/wall_1_pick
execute if score treasure_wall bastion.settings matches 2 run function bastionbuilder:internal/fast/tr/wall_2_pick
scoreboard players set #bb_t_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score treasure_lower bastion.temp = #last_t_lo kbt.settings run scoreboard players set #bb_t_same bastion.temp 1
execute if score #bb_t_same bastion.temp matches 1 run function bastionbuilder:internal/fast/tr/check_sidewalls
execute if score #bb_inplace kbt.settings matches 1 if score #bb_t_same bastion.temp matches 0 run function bastionbuilder:internal/fast/tr/clear_ext
execute if score #run_floor kbt.settings matches 2 unless score #bb_buried_same kbt.settings matches 1 run function bastionbuilder:internal/fast/tr/clear_ext
scoreboard players operation #last_t_lo kbt.settings = treasure_lower bastion.temp
execute if score #run_floor kbt.settings matches 2 unless score #bb_clean_fixed kbt.settings matches 1 run function bastionbuilder:internal/fast/tr/buried_base
execute if score #bb_inplace kbt.settings matches 1 run function bastionbuilder:internal/fast/tr/clear_flow_lava
scoreboard players set #bb_decay_same bastion.temp 0
execute if score #t_decay kbt.settings = #bb_tr_decay bastion.temp run scoreboard players set #bb_decay_same bastion.temp 1
scoreboard players set #bb_reuse_lower bastion.temp 0
execute if score #bb_t_same bastion.temp matches 1 if score #bb_ov_rng bastion.temp = #bb_tr_shell_start bastion.temp if score #bb_decay_same bastion.temp matches 1 run scoreboard players set #bb_reuse_lower bastion.temp 1
function bastionbuilder:internal/fast/tr/shell
execute unless score #gp_slice kbt.settings matches 1 run function bastionbuilder:internal/place/treasure/lower/lower/random_lower/finish
