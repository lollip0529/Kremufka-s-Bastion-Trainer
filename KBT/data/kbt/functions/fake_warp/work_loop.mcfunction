scoreboard players set #fw_charge kbt.settings 160
execute if score #fw_state kbt.settings matches 1 run scoreboard players set #fw_charge kbt.settings 280
execute if score #fw_state kbt.settings matches 2 run scoreboard players operation #fw_charge kbt.settings = #fw_serial kbt.settings
execute if score #fw_state kbt.settings matches 2 run scoreboard players operation #fw_charge kbt.settings /= #fw_two kbt.settings
execute if score #fw_state kbt.settings matches 2 run scoreboard players add #fw_charge kbt.settings 360
execute if score #fw_state kbt.settings matches 3 run scoreboard players set #fw_charge kbt.settings 500
scoreboard players operation #fw_budget kbt.settings -= #fw_charge kbt.settings
scoreboard players add #fw_units kbt.settings 1
function kbt:fake_warp/step
execute if score #fw_active kbt.settings matches 1 if score #fw_budget kbt.settings matches 1.. if score #fw_units kbt.settings matches ..127 run function kbt:fake_warp/work_loop
