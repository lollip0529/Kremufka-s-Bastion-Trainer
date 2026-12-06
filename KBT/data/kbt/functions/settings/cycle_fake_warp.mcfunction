scoreboard players set #setting_delta kbt.settings 1
execute if data block ~ ~ ~ Items[{Count:1b,tag:{kbt_menu:1b,kbt_action:"fake_warp"}}] run scoreboard players set #setting_delta kbt.settings -1
function kbt:settings/click
scoreboard players operation #fake_warp kbt.settings += #setting_delta kbt.settings
execute if score #fake_warp kbt.settings matches 4.. run scoreboard players set #fake_warp kbt.settings 0
execute if score #fake_warp kbt.settings matches ..-1 run scoreboard players set #fake_warp kbt.settings 3
scoreboard players set #rb_pb_dirty kbt.settings 1
function kbt:settings/refresh
execute as @a[distance=..8] run clear @s #kbt:menu_tokens{kbt_menu:1b}
