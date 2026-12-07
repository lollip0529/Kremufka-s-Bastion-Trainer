scoreboard players set #fw_sup kbt.settings 1
execute unless block ~0 ~-4 ~0 #kbt:fake_warp/support unless block ~0 ~-4 ~-1 #kbt:fake_warp/support unless block ~-1 ~-4 ~0 #kbt:fake_warp/support unless block ~-1 ~-4 ~-1 #kbt:fake_warp/support run scoreboard players set #fw_sup kbt.settings 0
execute if score #fw_sup kbt.settings matches 1 positioned ~ ~-3 ~ run function kbt:fake_warp/drop_land3
