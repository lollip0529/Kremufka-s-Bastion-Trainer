tp @e[type=#kbt:fake_warp/mobs,tag=kbt.fw_current,limit=1] ~ ~ ~
scoreboard players set #fw_fails kbt.settings 0
scoreboard players operation #fw_walk_ticks kbt.settings = @s kbt.fw_cum_t
execute if score #fw_was_truncated kbt.settings matches 1 run function kbt:fake_warp/finish_walk_end
execute if score #fw_was_truncated kbt.settings matches 0 run function kbt:fake_warp/finish_walk_cont
