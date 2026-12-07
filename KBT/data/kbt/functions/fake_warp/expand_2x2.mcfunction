scoreboard players operation #fw_parent kbt.settings = @s kbt.fw_id
scoreboard players operation #fw_parent_cum_t kbt.settings = @s kbt.fw_cum_t
scoreboard players operation #fw_px kbt.settings = @s kbt.fw_x
scoreboard players operation #fw_ny kbt.settings = @s kbt.fw_y
scoreboard players operation #fw_pz kbt.settings = @s kbt.fw_z
scoreboard players set #fw_can_up kbt.settings 0
execute if block ~0 ~2 ~0 #kbt:fake_warp/passable if block ~0 ~2 ~-1 #kbt:fake_warp/passable if block ~-1 ~2 ~0 #kbt:fake_warp/passable if block ~-1 ~2 ~-1 #kbt:fake_warp/passable run scoreboard players set #fw_can_up kbt.settings 1
scoreboard players set #fw_is_flat_or_drop kbt.settings 1
scoreboard players operation #fw_step_g kbt.settings = @s kbt.fw_g
scoreboard players add #fw_step_g kbt.settings 81920
scoreboard players operation #fw_cand_step_t kbt.settings = #fw_step_card kbt.settings
scoreboard players operation #fw_nx kbt.settings = #fw_px kbt.settings
scoreboard players add #fw_nx kbt.settings 1
scoreboard players operation #fw_nz kbt.settings = #fw_pz kbt.settings
execute positioned ~1 ~ ~ run function kbt:fake_warp/neighbor_2x2
scoreboard players operation #fw_d_e kbt.settings = #fw_card_ok kbt.settings
scoreboard players remove #fw_nx kbt.settings 2
execute positioned ~-1 ~ ~ run function kbt:fake_warp/neighbor_2x2
scoreboard players operation #fw_d_w kbt.settings = #fw_card_ok kbt.settings
scoreboard players add #fw_nx kbt.settings 1
scoreboard players add #fw_nz kbt.settings 1
execute positioned ~ ~ ~1 run function kbt:fake_warp/neighbor_2x2
scoreboard players operation #fw_d_s kbt.settings = #fw_card_ok kbt.settings
scoreboard players remove #fw_nz kbt.settings 2
execute positioned ~ ~ ~-1 run function kbt:fake_warp/neighbor_2x2
scoreboard players operation #fw_d_n kbt.settings = #fw_card_ok kbt.settings
scoreboard players add #fw_step_g kbt.settings 32768
scoreboard players operation #fw_cand_step_t kbt.settings = #fw_step_diag kbt.settings
execute if score #fw_d_e kbt.settings matches 1 if score #fw_d_n kbt.settings matches 1 run function kbt:fake_warp/diag_2x2_ne
execute if score #fw_d_w kbt.settings matches 1 if score #fw_d_n kbt.settings matches 1 run function kbt:fake_warp/diag_2x2_nw
execute if score #fw_d_e kbt.settings matches 1 if score #fw_d_s kbt.settings matches 1 run function kbt:fake_warp/diag_2x2_se
execute if score #fw_d_w kbt.settings matches 1 if score #fw_d_s kbt.settings matches 1 run function kbt:fake_warp/diag_2x2_sw
