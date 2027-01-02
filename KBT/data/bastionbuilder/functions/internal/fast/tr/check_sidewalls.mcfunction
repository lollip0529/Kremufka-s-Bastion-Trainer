function bastionbuilder:internal/fast/tr/select
scoreboard players set #bb_side_rad bastion.temp 3
scoreboard players set #bb_right_div bastion.temp 256
scoreboard players set #bb_left_div bastion.temp 27648
scoreboard players operation #bb_side_right bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_side_right bastion.temp /= #bb_right_div bastion.temp
scoreboard players operation #bb_side_right bastion.temp %= #bb_side_rad bastion.temp
scoreboard players operation #bb_side_left bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_side_left bastion.temp /= #bb_left_div bastion.temp
scoreboard players operation #bb_side_left bastion.temp %= #bb_side_rad bastion.temp
scoreboard players set #bb_back_div bastion.temp 1536
scoreboard players operation #bb_side_back bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_side_back bastion.temp /= #bb_back_div bastion.temp
scoreboard players operation #bb_side_back bastion.temp %= #bb_side_rad bastion.temp
execute if score #t_back_wall kbt.settings matches 1 run scoreboard players set #bb_side_back bastion.temp 0
execute if score #t_back_wall kbt.settings matches 2 run scoreboard players set #bb_side_back bastion.temp 2
execute if score #t_back_wall kbt.settings matches 3 run scoreboard players set #bb_side_back bastion.temp 1
execute if score #t_right_wall kbt.settings matches 1 run scoreboard players set #bb_side_right bastion.temp 2
execute if score #t_right_wall kbt.settings matches 2 run scoreboard players set #bb_side_right bastion.temp 1
execute if score #t_right_wall kbt.settings matches 3 run scoreboard players set #bb_side_right bastion.temp 0
execute if score #t_left_wall kbt.settings matches 1 run scoreboard players set #bb_side_left bastion.temp 0
execute if score #t_left_wall kbt.settings matches 2 run scoreboard players set #bb_side_left bastion.temp 1
execute if score #t_left_wall kbt.settings matches 3 run scoreboard players set #bb_side_left bastion.temp 2
execute unless score #bb_side_right bastion.temp = #last_tr_4 kbt.settings run scoreboard players set #bb_t_same bastion.temp 0
execute unless score #bb_side_left bastion.temp = #last_tr_18 kbt.settings run scoreboard players set #bb_t_same bastion.temp 0
execute unless score #bb_side_back bastion.temp = #last_tr_12 kbt.settings run scoreboard players set #bb_t_same bastion.temp 0
