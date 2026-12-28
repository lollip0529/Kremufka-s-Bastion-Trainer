function kbt:settings/click
scoreboard players add #actionbar_timer kbt.settings 1
execute if score #actionbar_timer kbt.settings matches 2.. run scoreboard players set #actionbar_timer kbt.settings 0
function kbt:settings/refresh
execute as @a[distance=..8] run clear @s #kbt:menu_tokens{kbt_menu:1b}
