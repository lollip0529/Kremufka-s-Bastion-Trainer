scoreboard players operation @s kbt.fw_parent = #fw_parent kbt.settings
scoreboard players operation @s kbt.fw_g = #fw_cost kbt.settings
scoreboard players operation @s kbt.fw_cum_t = #fw_parent_cum_t kbt.settings
scoreboard players operation @s kbt.fw_cum_t += #fw_cand_step_t kbt.settings
function kbt:fake_warp/recompute_f
