scoreboard players set #setting_delta kbt.settings 1
execute if data block ~ ~ ~ Items[{Count:1b,tag:{kbt_menu:1b,kbt_action:"ranked_loot"}}] run scoreboard players set #setting_delta kbt.settings -1
function kbt:settings/click
scoreboard players operation #ranked_loot kbt.settings += #setting_delta kbt.settings
execute if score #ranked_loot kbt.settings matches 2.. run scoreboard players set #ranked_loot kbt.settings 0
execute if score #ranked_loot kbt.settings matches ..-1 run scoreboard players set #ranked_loot kbt.settings 1
function kbt:settings/refresh
execute as @a[distance=..8] run clear @s #kbt:menu_tokens{kbt_menu:1b}
