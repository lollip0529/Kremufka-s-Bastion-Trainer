schedule clear kbt:imports/step
execute if score #gp_loading kbt.settings matches 1.. run function kbt:practice/loading/cancel
function kbt:fake_warp/cancel
scoreboard players set #ki_busy kbt.settings 0
scoreboard players set #ki_work kbt.settings 0
scoreboard players set #ki_phase kbt.settings 0
scoreboard players set #ki_pending kbt.settings 0
function kbt:share/import/cancel
function kbt:routes/setup/cancel_generation
execute if score #lv_active kbt.settings matches 1 run function kbt:routes/creator/layout_check/cancel
function kbt:routes/practice/stop
function kbt:movement/playlist/cancel
execute as @a[tag=kbt.mpl_browser] run function kbt:movement/playlists/ui/close
execute as @a[tag=kbt.sj_browser] run function kbt:movement/specific/close
execute as @a[tag=kbt.share_user] run function kbt:share/booth/close
execute as @a[scores={kbt.creator=1}] run function kbt:routes/creator/naming/clear
execute as @a[scores={kbt.creator=1,kbt.rc_mode=0}] run gamemode survival @s
execute as @a[scores={kbt.creator=1,kbt.rc_mode=1}] run gamemode creative @s
execute as @a[scores={kbt.creator=1,kbt.rc_mode=2}] run gamemode adventure @s
execute as @a[scores={kbt.creator=1,kbt.rc_mode=3}] run gamemode spectator @s
function kbt:routes/creator/text/clear
scoreboard players set @a kbt.creator 0
scoreboard players set @a kbt.rc_menu 0
scoreboard players set @a kbt.run 0
scoreboard players set #rt_state kbt.settings 0
scoreboard players set #rt_eligible kbt.settings 0
scoreboard players set #ph_enabled kbt.settings 0
scoreboard players set #ph_valid kbt.settings 0
scoreboard players set #ph_loop kbt.settings 0
scoreboard players set #mv_pb_eligible kbt.settings 0
clear @a minecraft:warped_fungus_on_a_stick{kbtRouteWand:1b}
clear @a minecraft:carrot_on_a_stick{kbtRouteWand:1b}
clear @a minecraft:snowball{kbtRouteControl:1}
clear @a minecraft:egg{kbtRouteControl:2}
clear @a minecraft:splash_potion{kbtRouteControl:3}
execute in minecraft:the_nether run kill @e[type=minecraft:armor_stand,tag=kbt.rc_preview]
execute in minecraft:the_nether run kill @e[type=minecraft:armor_stand,tag=kbt.rc_preview_origin]
execute in minecraft:the_nether run kill @e[type=minecraft:armor_stand,tag=kbt.rc_ray]
