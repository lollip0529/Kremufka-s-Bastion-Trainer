scoreboard players set #fw_candidate kbt.settings 1
execute unless score #arena_pad kbt.settings matches 1..2 in minecraft:the_end run function kbt:fake_warp/candidate_at
execute if score #arena_pad kbt.settings matches 1 in minecraft:the_end positioned ~-1024 ~ ~ run function kbt:fake_warp/candidate_at
execute if score #arena_pad kbt.settings matches 2 in minecraft:the_end positioned ~-512 ~ ~ run function kbt:fake_warp/candidate_at
