execute if score #bb_u_keep bastion.temp matches 1 run scoreboard players operation #bb_ov_rng bastion.temp = #bb_un_lower_end bastion.temp
execute unless score #bb_u_keep bastion.temp matches 1 run scoreboard players operation #bb_un_lower_end bastion.temp = #bb_ov_rng bastion.temp
