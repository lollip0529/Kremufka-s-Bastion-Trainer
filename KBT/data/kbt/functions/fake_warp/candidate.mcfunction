scoreboard players set #fw_candidate kbt.settings 1
scoreboard players set #fw_found_node kbt.settings 0
execute in minecraft:the_end as @e[type=minecraft:armor_stand,tag=kbt.fw_node,distance=..0.05,limit=1] run function kbt:fake_warp/candidate_existing
execute if score #fw_found_node kbt.settings matches 0 if score #fw_nx kbt.settings >= #fw_lo_x kbt.settings if score #fw_nx kbt.settings <= #fw_hi_x kbt.settings if score #fw_ny kbt.settings >= #fw_lo_y kbt.settings if score #fw_ny kbt.settings <= #fw_hi_y kbt.settings if score #fw_nz kbt.settings >= #fw_lo_z kbt.settings if score #fw_nz kbt.settings <= #fw_hi_z kbt.settings run function kbt:fake_warp/candidate_accept
