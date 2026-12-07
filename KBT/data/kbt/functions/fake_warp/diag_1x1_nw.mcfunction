scoreboard players operation #fw_nx kbt.settings = #fw_px kbt.settings
scoreboard players remove #fw_nx kbt.settings 1
scoreboard players operation #fw_nz kbt.settings = #fw_pz kbt.settings
scoreboard players remove #fw_nz kbt.settings 1
execute positioned ~-1 ~ ~-1 run function kbt:fake_warp/neighbor_1x1
