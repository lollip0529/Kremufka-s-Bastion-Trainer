function kbt:settings/click
scoreboard players add #t_wall kbt.settings 1
execute if score #t_wall kbt.settings matches 4.. run scoreboard players set #t_wall kbt.settings 0
function kbt:settings/render