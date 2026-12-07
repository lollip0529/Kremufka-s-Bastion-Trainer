scoreboard players set #fw_candidate kbt.settings 0
scoreboard players set #fw_card_ok kbt.settings 0
execute if block ~ ~ ~ #kbt:fake_warp/passable if block ~ ~1 ~ #kbt:fake_warp/passable run function kbt:fake_warp/n1_pass
execute if score #fw_candidate kbt.settings matches 0 if score #fw_can_up kbt.settings matches 1 positioned ~ ~1 ~ if block ~ ~ ~ #kbt:fake_warp/passable if block ~ ~1 ~ #kbt:fake_warp/passable if block ~ ~-1 ~ #kbt:fake_warp/support run function kbt:fake_warp/n1_up
