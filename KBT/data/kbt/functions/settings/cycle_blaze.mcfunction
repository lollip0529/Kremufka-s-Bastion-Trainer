scoreboard players set #setting_delta kbt.settings 1
execute if data block ~ ~ ~ Items[{Count:1b,tag:{kbt_menu:1b,kbt_action:"blaze"}}] run scoreboard players set #setting_delta kbt.settings -1
function kbt:settings/click
scoreboard players operation #blaze kbt.settings += #setting_delta kbt.settings
execute if score #blaze kbt.settings matches 6.. run scoreboard players set #blaze kbt.settings 0
execute if score #blaze kbt.settings matches ..-1 run scoreboard players set #blaze kbt.settings 5
function kbt:settings/render
execute as @a[distance=..8] run clear @s #kbt:menu_tokens{kbt_menu:1b}
