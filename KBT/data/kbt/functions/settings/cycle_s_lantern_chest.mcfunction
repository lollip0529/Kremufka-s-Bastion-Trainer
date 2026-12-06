scoreboard players set #setting_delta kbt.settings 1
execute if data block ~ ~ ~ Items[{Count:1b,tag:{kbt_menu:1b,kbt_action:"s_lantern_chest"}}] run scoreboard players set #setting_delta kbt.settings -1
execute if score #gp_bastion kbt.settings matches 3 run scoreboard players operation #s_lantern_chest kbt.settings += #setting_delta kbt.settings
execute if score #s_lantern_chest kbt.settings matches 2.. run scoreboard players set #s_lantern_chest kbt.settings 0
execute if score #s_lantern_chest kbt.settings matches ..-1 run scoreboard players set #s_lantern_chest kbt.settings 1
function kbt:settings/click
function kbt:settings/render
execute as @a[distance=..8] run clear @s #kbt:menu_tokens{kbt_menu:1b}
