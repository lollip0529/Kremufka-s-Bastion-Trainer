scoreboard players set #setting_delta kbt.settings 1
execute if data block ~ ~ ~ Items[{Count:1b,tag:{kbt_menu:1b,kbt_action:"housing_lava"}}] run scoreboard players set #setting_delta kbt.settings -1
function kbt:settings/click
scoreboard players operation #housing_lava kbt.settings += #setting_delta kbt.settings
execute if score #housing_lava kbt.settings matches 3.. run scoreboard players set #housing_lava kbt.settings 0
execute if score #housing_lava kbt.settings matches ..-1 run scoreboard players set #housing_lava kbt.settings 2
function kbt:settings/render
execute as @a[distance=..8] run clear @s #kbt:menu_tokens{kbt_menu:1b}
