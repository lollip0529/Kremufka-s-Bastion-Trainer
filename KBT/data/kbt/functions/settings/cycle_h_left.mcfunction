scoreboard players set #setting_delta kbt.settings 1
execute if data block ~ ~ ~ Items[{Count:1b,tag:{kbt_menu:1b,kbt_action:"h_left"}}] run scoreboard players set #setting_delta kbt.settings -1
function kbt:settings/click
execute if score #gp_bastion kbt.settings matches 2 run scoreboard players operation #h_left kbt.settings += #setting_delta kbt.settings
execute if score #h_left kbt.settings matches 4.. run scoreboard players set #h_left kbt.settings 0
execute if score #h_left kbt.settings matches ..-1 run scoreboard players set #h_left kbt.settings 3
function kbt:settings/render
execute as @a[distance=..8] run clear @s #kbt:menu_tokens{kbt_menu:1b}
