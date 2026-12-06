scoreboard players set #setting_delta kbt.settings 1
execute if data block ~ ~ ~ Items[{Count:1b,tag:{kbt_menu:1b,kbt_action:"hoglins"}}] run scoreboard players set #setting_delta kbt.settings -1
function kbt:settings/click
scoreboard players operation #hoglins kbt.settings += #setting_delta kbt.settings
execute if score #hoglins kbt.settings matches 2.. run scoreboard players set #hoglins kbt.settings 0
execute if score #hoglins kbt.settings matches ..-1 run scoreboard players set #hoglins kbt.settings 1
function kbt:settings/render
execute as @a[distance=..8] run clear @s #kbt:menu_tokens{kbt_menu:1b}
