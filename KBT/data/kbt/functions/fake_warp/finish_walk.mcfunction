scoreboard players operation #fw_max_t kbt.settings = #fw_remaining kbt.settings
scoreboard players set #fw_cap_t kbt.settings 200
scoreboard players operation #fw_max_t kbt.settings < #fw_cap_t kbt.settings
scoreboard players set #fw_was_truncated kbt.settings 0
execute if score @s kbt.fw_cum_t > #fw_remaining kbt.settings if score #fw_remaining kbt.settings matches ..200 run scoreboard players set #fw_was_truncated kbt.settings 1
execute if score @s kbt.fw_cum_t <= #fw_max_t kbt.settings run function kbt:fake_warp/finish_walk_land
execute if score @s kbt.fw_cum_t > #fw_max_t kbt.settings run function kbt:fake_warp/backtrack_start
