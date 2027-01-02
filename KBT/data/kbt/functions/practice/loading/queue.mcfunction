scoreboard players set #gp_loading kbt.settings 1
scoreboard players set #gp_pad_ready kbt.settings 0
scoreboard players set #gp_pad_asked kbt.settings 0
scoreboard players set #gp_pad_forced kbt.settings 0
scoreboard players set #gp_lava_ready kbt.settings 0
scoreboard players set #gp_lava_asked kbt.settings 0
scoreboard players set #gp_lava_forced kbt.settings 0
execute if score #rp_warp_wait kbt.settings matches 1 run function kbt:fake_warp/cancel
scoreboard players set #gp_load_ticks kbt.settings 0
scoreboard players set #gp_load_clock kbt.settings 3
scoreboard players set #gp_load_seen kbt.settings -1
tag @a[tag=kbt.start_player] add kbt.gp_loading
execute as @a[tag=kbt.gp_loading,gamemode=survival] run scoreboard players set @s kbt.gp_loadmode 0
execute as @a[tag=kbt.gp_loading,gamemode=creative] run scoreboard players set @s kbt.gp_loadmode 1
execute as @a[tag=kbt.gp_loading,gamemode=adventure] run scoreboard players set @s kbt.gp_loadmode 2
execute as @a[tag=kbt.gp_loading,gamemode=spectator] run scoreboard players set @s kbt.gp_loadmode 3
execute as @a[tag=kbt.gp_loading] run function kbt:practice/timer/abort
gamemode spectator @a[tag=kbt.gp_loading]
# Only wait a tick when a chunk is still loading.
function kbt:practice/generate
