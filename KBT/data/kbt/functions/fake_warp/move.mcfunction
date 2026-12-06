data remove storage kbt:fake_warp move_pos
execute if data storage kbt:fake_warp path[0] if score #fw_remaining kbt.settings matches 8.. run function kbt:fake_warp/move_one
execute if data storage kbt:fake_warp move_pos run data modify entity @e[type=minecraft:piglin,tag=kbt.fw_current,limit=1] Pos set from storage kbt:fake_warp move_pos
execute if score #fw_remaining kbt.settings matches ..7 as @e[type=minecraft:piglin,tag=kbt.fw_current,limit=1] run function kbt:fake_warp/mob_done
execute if score #fw_state kbt.settings matches 3 unless data storage kbt:fake_warp path[0] run scoreboard players set #fw_state kbt.settings 1
