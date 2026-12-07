scoreboard players set #fw_range kbt.settings 7
function kbt:fake_warp/random
scoreboard players operation #fw_choice kbt.settings = #fw_random kbt.settings
execute if score #fw_choice kbt.settings matches 0 run function kbt:fake_warp/idle_wait
execute if score #fw_choice kbt.settings matches 1..2 run function kbt:fake_warp/goal
execute if score #fw_choice kbt.settings matches 3..4 run function kbt:fake_warp/target_nearest_piglin
execute if score #fw_choice kbt.settings matches 5..6 run function kbt:fake_warp/target_random_piglin
execute if score #fw_decided kbt.settings matches 0 run function kbt:fake_warp/decide_piglin_fallback
