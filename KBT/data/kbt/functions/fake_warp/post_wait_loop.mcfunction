scoreboard players set #fw_range kbt.settings 31
function kbt:fake_warp/random
scoreboard players add #fw_wait kbt.settings 30
scoreboard players operation #fw_wait kbt.settings += #fw_random kbt.settings
execute if score #fw_wait kbt.settings < #fw_walk_ticks kbt.settings run function kbt:fake_warp/post_wait_loop
