scoreboard players operation #fw_finish_context kbt.settings = #fw_context kbt.settings
execute unless score #fw_finish_context kbt.settings matches 1 run data modify storage kbt:general_practice scenario.fake_warp set from storage kbt:fake_warp results
execute as @e[type=#kbt:fake_warp/mobs,tag=kbt.fw_mob] run function kbt:fake_warp/hold
execute as @e[type=#kbt:fake_warp/mobs,tag=kbt.fw_mob] run function kbt:fake_warp/restore
kill @e[type=minecraft:armor_stand,tag=kbt.fw_helper]
scoreboard players set #fw_active kbt.settings 0
schedule clear kbt:fake_warp/tick
schedule clear kbt:fake_warp/tick_2
schedule clear kbt:fake_warp/tick_3
execute if score #fw_finish_context kbt.settings matches 1 as @a[tag=kbt.fw_owner,limit=1] at @s run function kbt:routes/practice/fake_warp/finish
execute unless score #fw_finish_context kbt.settings matches 1 if score #gp_loading kbt.settings matches 4 run function kbt:practice/loading/finish_ready
