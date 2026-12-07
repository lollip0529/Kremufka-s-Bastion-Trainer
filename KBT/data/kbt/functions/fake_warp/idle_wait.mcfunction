scoreboard players set #fw_decided kbt.settings 1
scoreboard players set #fw_range kbt.settings 31
function kbt:fake_warp/random
scoreboard players remove #fw_remaining kbt.settings 30
scoreboard players operation #fw_remaining kbt.settings -= #fw_random kbt.settings
scoreboard players set #fw_fails kbt.settings 0
execute if score #fw_remaining kbt.settings matches ..0 run function kbt:fake_warp/mob_done
