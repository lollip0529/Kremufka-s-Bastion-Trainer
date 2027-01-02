scoreboard players remove #fw_budget kbt.settings 105
scoreboard players set #fw_ox kbt.settings 0
execute if score #fw_fx kbt.settings matches 1.. run scoreboard players set #fw_ox kbt.settings 7
execute if score #fw_fx kbt.settings matches ..-1 run scoreboard players set #fw_ox kbt.settings -7
scoreboard players set #fw_oz kbt.settings 0
execute if score #fw_fz kbt.settings matches 1.. run scoreboard players set #fw_oz kbt.settings 7
execute if score #fw_fz kbt.settings matches ..-1 run scoreboard players set #fw_oz kbt.settings -7
scoreboard players set #fw_range kbt.settings 7
function kbt:fake_warp/random
scoreboard players operation #fw_ox kbt.settings += #fw_random kbt.settings
scoreboard players remove #fw_ox kbt.settings 3
function kbt:fake_warp/random
scoreboard players operation #fw_oz kbt.settings += #fw_random kbt.settings
scoreboard players remove #fw_oz kbt.settings 3
scoreboard players set #fw_range kbt.settings 9
function kbt:fake_warp/random
scoreboard players operation #fw_oy kbt.settings = #fw_random kbt.settings
scoreboard players remove #fw_oy kbt.settings 4
scoreboard players operation #fw_tx kbt.settings = #fw_sx kbt.settings
scoreboard players operation #fw_tx kbt.settings += #fw_ox kbt.settings
scoreboard players operation #fw_ty kbt.settings = #fw_sy kbt.settings
scoreboard players operation #fw_ty kbt.settings += #fw_oy kbt.settings
scoreboard players operation #fw_tz kbt.settings = #fw_sz kbt.settings
scoreboard players operation #fw_tz kbt.settings += #fw_oz kbt.settings
execute if score #fw_tx kbt.settings > #fw_min_x kbt.settings if score #fw_tx kbt.settings <= #fw_max_x kbt.settings if score #fw_ty kbt.settings matches 129..253 if score #fw_tz kbt.settings matches 937..1063 run function kbt:fake_warp/ox_a
execute if score #fw_goal_found kbt.settings matches 1 run scoreboard players set #fw_decided kbt.settings 1
