execute if score #fw_mob_kind kbt.settings matches 2 if entity @e[type=minecraft:piglin,tag=kbt.fw_mob,distance=..8,limit=1] run function kbt:fake_warp/hoglin_flee
execute if score #fw_decided kbt.settings matches 0 run function kbt:fake_warp/decide_hoglin_wander
