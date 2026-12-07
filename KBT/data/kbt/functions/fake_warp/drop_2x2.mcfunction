scoreboard players set #fw_sup kbt.settings 1
execute unless block ~0 ~-2 ~0 #kbt:fake_warp/support unless block ~0 ~-2 ~-1 #kbt:fake_warp/support unless block ~-1 ~-2 ~0 #kbt:fake_warp/support unless block ~-1 ~-2 ~-1 #kbt:fake_warp/support run scoreboard players set #fw_sup kbt.settings 0
execute if score #fw_sup kbt.settings matches 1 positioned ~ ~-1 ~ run function kbt:fake_warp/drop_land1
execute if score #fw_sup kbt.settings matches 0 if block ~0 ~-2 ~0 #kbt:fake_warp/passable if block ~0 ~-2 ~-1 #kbt:fake_warp/passable if block ~-1 ~-2 ~0 #kbt:fake_warp/passable if block ~-1 ~-2 ~-1 #kbt:fake_warp/passable run function kbt:fake_warp/drop_2x2_2
