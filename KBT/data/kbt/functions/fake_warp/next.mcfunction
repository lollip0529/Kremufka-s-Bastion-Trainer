execute if entity @e[type=minecraft:piglin,tag=kbt.fw_pending] as @e[type=minecraft:piglin,tag=kbt.fw_pending,limit=1] run function kbt:fake_warp/select_mob
execute unless entity @e[type=minecraft:piglin,tag=kbt.fw_current] run function kbt:fake_warp/finish
