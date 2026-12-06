scoreboard players set #setting_delta kbt.settings 1
execute if data block ~ ~ ~ Items[{Count:1b,tag:{kbt_menu:1b,kbt_action:"spawn"}}] run scoreboard players set #setting_delta kbt.settings -1
function kbt:settings/click
execute if score #gp_bastion kbt.settings matches 0 run scoreboard players operation #bridge_spawn kbt.settings += #setting_delta kbt.settings
execute if score #bridge_spawn kbt.settings matches 11.. run scoreboard players set #bridge_spawn kbt.settings 0
execute if score #bridge_spawn kbt.settings matches ..-1 run scoreboard players set #bridge_spawn kbt.settings 10
execute if score #gp_bastion kbt.settings matches 1 run scoreboard players operation #treasure_spawn kbt.settings += #setting_delta kbt.settings
execute if score #treasure_spawn kbt.settings matches 8.. run scoreboard players set #treasure_spawn kbt.settings 0
execute if score #treasure_spawn kbt.settings matches ..-1 run scoreboard players set #treasure_spawn kbt.settings 7
execute if score #gp_bastion kbt.settings matches 2 run scoreboard players operation #housing_spawn kbt.settings += #setting_delta kbt.settings
execute if score #housing_spawn kbt.settings matches 8.. run scoreboard players set #housing_spawn kbt.settings 0
execute if score #housing_spawn kbt.settings matches ..-1 run scoreboard players set #housing_spawn kbt.settings 7
execute if score #gp_bastion kbt.settings matches 3 run scoreboard players operation #stables_spawn kbt.settings += #setting_delta kbt.settings
execute if score #stables_spawn kbt.settings matches 9.. run scoreboard players set #stables_spawn kbt.settings 0
execute if score #stables_spawn kbt.settings matches ..-1 run scoreboard players set #stables_spawn kbt.settings 8
function kbt:settings/render
execute as @a[distance=..8] run clear @s #kbt:menu_tokens{kbt_menu:1b}
