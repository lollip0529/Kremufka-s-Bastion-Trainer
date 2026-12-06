scoreboard players set #setting_delta kbt.settings 1
execute if data block ~ ~ ~ Items[{Count:1b,tag:{kbt_menu:1b,kbt_action:"housing_center"}}] run scoreboard players set #setting_delta kbt.settings -1
function kbt:settings/click
scoreboard players operation #housing_center kbt.settings += #setting_delta kbt.settings
execute if score #housing_center kbt.settings matches 4.. run scoreboard players set #housing_center kbt.settings 0
execute if score #housing_center kbt.settings matches ..-1 run scoreboard players set #housing_center kbt.settings 3
function kbt:settings/render
execute as @a[distance=..8] run clear @s #kbt:menu_tokens{kbt_menu:1b}
