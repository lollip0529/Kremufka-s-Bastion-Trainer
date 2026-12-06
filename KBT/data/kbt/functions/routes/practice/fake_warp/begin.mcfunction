function kbt:fake_warp/cancel
scoreboard players operation #fw_mode kbt.settings = #rp_run_warp kbt.settings
scoreboard players set #fw_context kbt.settings 1
scoreboard players set #rp_warp_wait kbt.settings 1
scoreboard players set #rp_active kbt.settings 0
execute store result storage kbt:route_warp resume int 1 run scoreboard players get #rw_resume kbt.settings
scoreboard players set @s kbt.fw_mode 0
execute if entity @s[gamemode=creative] run scoreboard players set @s kbt.fw_mode 1
execute if entity @s[gamemode=adventure] run scoreboard players set @s kbt.fw_mode 2
execute if entity @s[gamemode=spectator] run scoreboard players set @s kbt.fw_mode 3
tag @s add kbt.fw_owner
tag @s remove kbt.rp_runner
scoreboard players set @s kbt.run 0
gamemode spectator @s
execute in minecraft:the_nether run function kbt:fake_warp/start_ready
