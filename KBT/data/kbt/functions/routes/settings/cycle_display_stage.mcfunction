scoreboard players set #setting_delta kbt.settings 1
execute if data block ~ ~ ~ Items[{Count:1b,tag:{kbt_menu:1b,kbt_action:"rp_display_stage"}}] run scoreboard players set #setting_delta kbt.settings -1
function kbt:settings/click
scoreboard players operation #rp_display_stage kbt.settings += #setting_delta kbt.settings
execute if score #rp_display_stage kbt.settings matches 2.. run scoreboard players set #rp_display_stage kbt.settings 0
execute if score #rp_display_stage kbt.settings matches ..-1 run scoreboard players set #rp_display_stage kbt.settings 1
function kbt:debug/info/display
function kbt:routes/settings/render
execute as @a[distance=..8] run clear @s #kbt:menu_tokens{kbt_menu:1b}
