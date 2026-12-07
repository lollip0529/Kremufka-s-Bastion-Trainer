scoreboard players set #fw_range kbt.settings 3
function kbt:fake_warp/random
scoreboard players operation #fw_choice kbt.settings = #fw_random kbt.settings
execute if score #fw_choice kbt.settings matches 0 run function kbt:fake_warp/idle_wait
execute if score #fw_choice kbt.settings matches 1..2 run function kbt:fake_warp/goal
