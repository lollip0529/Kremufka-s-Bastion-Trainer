schedule clear kbt:fake_warp/tick
schedule clear kbt:fake_warp/tick_2
schedule clear kbt:fake_warp/tick_3
execute if score #rp_warp_wait kbt.settings matches 1 run function kbt:routes/practice/fake_warp/cancel_state
execute in minecraft:the_nether as @e[type=#kbt:fake_warp/mobs,tag=kbt.fw_mob] run function kbt:fake_warp/restore
kill @e[type=minecraft:armor_stand,tag=kbt.fw_helper]
scoreboard players set #fw_active kbt.settings 0
scoreboard players set #fw_context kbt.settings 0
data remove storage kbt:fake_warp results
data remove storage kbt:fake_warp current
data remove storage kbt:fake_warp patch
data remove storage kbt:fake_warp pos
