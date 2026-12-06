scoreboard players set #setting_delta kbt.settings 1
execute if data block ~ ~ ~ Items[{Count:1b,tag:{kbt_menu:1b,kbt_action:"gold_display"}}] run scoreboard players set #setting_delta kbt.settings -1
function kbt:settings/click
scoreboard players operation #gold_display kbt.settings += #setting_delta kbt.settings
execute if score #gold_display kbt.settings matches 2.. run scoreboard players set #gold_display kbt.settings 0
execute if score #gold_display kbt.settings matches ..-1 run scoreboard players set #gold_display kbt.settings 1
function kbt:debug/gold/update
function kbt:settings/info/render
execute as @a[distance=..8] run clear @s #kbt:menu_tokens{kbt_menu:1b}
