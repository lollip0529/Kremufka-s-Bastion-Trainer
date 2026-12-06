execute unless entity @e[tag=kbt.fw_open] run scoreboard players set #fw_state kbt.settings 1
execute if score #fw_expanded kbt.settings matches 48.. run scoreboard players set #fw_state kbt.settings 1
execute if score #fw_state kbt.settings matches 2 run function kbt:fake_warp/select_node
