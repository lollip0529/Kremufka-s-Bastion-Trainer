scoreboard players set #fw_decided kbt.settings 0
scoreboard players set #fw_goal_found kbt.settings 0
execute if score #fw_mob_kind kbt.settings matches 0 run function kbt:fake_warp/decide_piglin
execute if score #fw_mob_kind kbt.settings matches 1..2 run function kbt:fake_warp/decide_hoglin
execute if score #fw_goal_found kbt.settings matches 1 run function kbt:fake_warp/root
