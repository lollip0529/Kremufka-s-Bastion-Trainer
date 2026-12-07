scoreboard players set #fw_comp_range kbt.settings 0
scoreboard players set #fw_best_light kbt.settings 99
scoreboard players set #fw_flee_ok kbt.settings 0
execute as @e[type=minecraft:piglin,tag=kbt.fw_mob,distance=..8,sort=nearest,limit=1] run function kbt:fake_warp/hoglin_flee_dir
execute if score #fw_flee_ok kbt.settings matches 1 run function kbt:fake_warp/hoglin_flee_try
