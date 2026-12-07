execute unless block ~ ~ ~ #kbt:fake_warp/non_solid if score #fw_climb_steps kbt.settings matches ..23 if score #fw_ty kbt.settings matches ..252 run function kbt:fake_warp/goal_climb_up
execute if block ~ ~ ~ #kbt:fake_warp/passable run function kbt:fake_warp/goal_eval
