scoreboard players set #fw_comp_range kbt.settings 30
execute as @e[type=#kbt:fake_warp/mobs,tag=kbt.fw_mob,tag=!kbt.fw_current,distance=3..8,sort=random,limit=1] run function kbt:fake_warp/target_entity
