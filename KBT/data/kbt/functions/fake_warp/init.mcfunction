function kbt:fake_warp/cancel
scoreboard objectives add kbt.fw_id dummy
scoreboard objectives add kbt.fw_parent dummy
scoreboard objectives add kbt.fw_g dummy
scoreboard objectives add kbt.fw_h dummy
scoreboard objectives add kbt.fw_f dummy
scoreboard objectives add kbt.fw_cum_t dummy
scoreboard objectives add kbt.fw_haz dummy
scoreboard objectives add kbt.fw_ai dummy
scoreboard objectives add kbt.fw_grav dummy
scoreboard objectives add kbt.fw_inv dummy
scoreboard objectives add kbt.fw_x dummy
scoreboard objectives add kbt.fw_y dummy
scoreboard objectives add kbt.fw_z dummy
scoreboard objectives add kbt.warp dummy
scoreboard objectives add kbt.fw_mode dummy
execute unless score #fake_warp kbt.settings matches 0..3 run scoreboard players set #fake_warp kbt.settings 0
