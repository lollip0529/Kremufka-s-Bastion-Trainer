scoreboard players set #fw_light kbt.settings 2
execute if score #fw_mob_kind kbt.settings matches 0 if predicate kbt:fake_warp/light_low run scoreboard players set #fw_light kbt.settings 1
execute if score #fw_mob_kind kbt.settings matches 0 if predicate kbt:fake_warp/light_0 run scoreboard players set #fw_light kbt.settings 0
execute if score #fw_mob_kind kbt.settings matches 1.. run scoreboard players set #fw_light kbt.settings 0
execute if score #fw_light kbt.settings < #fw_best_light kbt.settings run function kbt:fake_warp/goal_accept
