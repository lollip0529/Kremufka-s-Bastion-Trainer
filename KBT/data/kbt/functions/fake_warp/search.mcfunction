scoreboard players operation #fw_budget kbt.settings -= #fw_charge kbt.settings
execute if score #fw_expanded kbt.settings matches 48.. run function kbt:fake_warp/search_end
execute if score #fw_state kbt.settings matches 2 if score #fw_since_best kbt.settings matches 18.. if score #fw_closest_id kbt.settings matches 1.. run function kbt:fake_warp/search_end
execute if score #fw_state kbt.settings matches 2 run function kbt:fake_warp/select_node
execute if score #fw_state kbt.settings matches 2 if score #fw_budget kbt.settings matches 1.. run function kbt:fake_warp/search
