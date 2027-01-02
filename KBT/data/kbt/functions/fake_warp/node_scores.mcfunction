tag @s remove kbt.fw_new
execute if score #fw_cur_haz kbt.settings matches 2 run tag @s add kbt.fw_from_lava
scoreboard players operation @s kbt.fw_id = #fw_serial kbt.settings
scoreboard players operation @s kbt.fw_parent = #fw_parent kbt.settings
scoreboard players operation @s kbt.fw_x = #fw_nx kbt.settings
scoreboard players operation @s kbt.fw_y = #fw_ny kbt.settings
scoreboard players operation @s kbt.fw_z = #fw_nz kbt.settings
scoreboard players operation @s kbt.fw_g = #fw_step_g kbt.settings
scoreboard players operation @s kbt.fw_cum_t = #fw_parent_cum_t kbt.settings
scoreboard players operation @s kbt.fw_cum_t += #fw_cand_step_t kbt.settings
scoreboard players operation #fw_dx kbt.settings = #fw_nx kbt.settings
scoreboard players operation #fw_dy kbt.settings = #fw_ny kbt.settings
scoreboard players operation #fw_dz kbt.settings = #fw_nz kbt.settings
execute if score #fw_dx kbt.settings matches ..-1 run scoreboard players operation #fw_dx kbt.settings *= #fw_neg kbt.settings
execute if score #fw_dy kbt.settings matches ..-1 run scoreboard players operation #fw_dy kbt.settings *= #fw_neg kbt.settings
execute if score #fw_dz kbt.settings matches ..-1 run scoreboard players operation #fw_dz kbt.settings *= #fw_neg kbt.settings
scoreboard players operation #fw_hmax kbt.settings = #fw_dx kbt.settings
scoreboard players operation #fw_hmax kbt.settings > #fw_dy kbt.settings
scoreboard players operation #fw_hmax kbt.settings > #fw_dz kbt.settings
scoreboard players operation @s kbt.fw_h = #fw_dx kbt.settings
scoreboard players operation @s kbt.fw_h += #fw_dy kbt.settings
scoreboard players operation @s kbt.fw_h += #fw_dz kbt.settings
scoreboard players operation @s kbt.fw_h *= #fw_four kbt.settings
scoreboard players operation #fw_hmax kbt.settings *= #fw_six kbt.settings
scoreboard players operation @s kbt.fw_h += #fw_hmax kbt.settings
scoreboard players operation @s kbt.fw_f = @s kbt.fw_h
scoreboard players operation @s kbt.fw_f *= #fw_c_h kbt.settings
scoreboard players operation @s kbt.fw_f += @s kbt.fw_g
execute if score #fw_serial kbt.settings matches 0 run function kbt:fake_warp/root_finish
