scoreboard players set #bb_u_keep bastion.temp 0
execute if score #bb_u_same bastion.temp matches 1 if score #bb_ov_rng bastion.temp = #bb_un_lower_start bastion.temp run scoreboard players set #bb_u_keep bastion.temp 1
scoreboard players operation #bb_un_lower_start bastion.temp = #bb_ov_rng bastion.temp
