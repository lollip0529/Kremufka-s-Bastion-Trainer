scoreboard players remove #fw_budget kbt.settings 700
kill @e[type=minecraft:armor_stand,tag=kbt.fw_node]
execute if score #fw_remaining kbt.settings matches ..0 run function kbt:fake_warp/mob_done
execute if score #fw_state kbt.settings matches 1 if score #fw_fails kbt.settings matches 8.. run function kbt:fake_warp/mob_done
execute if score #fw_state kbt.settings matches 1 if score #fw_mob_kind kbt.settings matches 0..1 run function kbt:fake_warp/walk_1x1_prep
execute if score #fw_state kbt.settings matches 1 if score #fw_mob_kind kbt.settings matches 2 run function kbt:fake_warp/walk_2x2_prep
