scoreboard players set #setting_delta kbt.settings 1
execute if data block ~ ~ ~ Items[{Count:1b,tag:{kbt_menu:1b,kbt_action:"right_rampart"}}] run scoreboard players set #setting_delta kbt.settings -1
function kbt:settings/click
execute if score #gp_bastion kbt.settings matches 0 run scoreboard players operation #bridge_right kbt.settings += #setting_delta kbt.settings
execute if score #bridge_right kbt.settings matches 3.. run scoreboard players set #bridge_right kbt.settings 0
execute if score #bridge_right kbt.settings matches ..-1 run scoreboard players set #bridge_right kbt.settings 2
function kbt:settings/render
execute as @a[distance=..8] run clear @s #kbt:menu_tokens{kbt_menu:1b}
