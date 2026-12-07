scoreboard players set #fw_comp_range kbt.settings 20
execute unless entity @e[type=minecraft:piglin,tag=kbt.fw_mob,tag=!kbt.fw_current,distance=..2] as @e[type=minecraft:piglin,tag=kbt.fw_mob,tag=!kbt.fw_current,distance=2..8,sort=nearest,limit=1] run function kbt:fake_warp/target_entity
