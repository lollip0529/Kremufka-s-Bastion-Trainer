scoreboard players set #fw_mode kbt.settings 0
execute unless data storage kbt:general_practice loading.settings run scoreboard players operation #fw_mode kbt.settings = #fake_warp kbt.settings
execute if data storage kbt:general_practice loading.settings.fake_warp store result score #fw_mode kbt.settings run data get storage kbt:general_practice loading.settings.fake_warp
execute if score #gp_replay kbt.settings matches 1 if data storage kbt:general_practice scenario.fake_warp in minecraft:the_nether run function kbt:fake_warp/replay
scoreboard players set #fw_requested kbt.settings 0
execute unless score #gp_replay kbt.settings matches 1 if score #fw_mode kbt.settings matches 1..3 run scoreboard players set #fw_requested kbt.settings 1
execute if score #fw_requested kbt.settings matches 1 in minecraft:the_nether run function kbt:fake_warp/begin
execute unless score #fw_requested kbt.settings matches 1 run function kbt:practice/loading/finish_ready
