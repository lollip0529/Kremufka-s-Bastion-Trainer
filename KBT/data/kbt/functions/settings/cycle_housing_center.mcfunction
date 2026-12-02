function kbt:settings/click
scoreboard players add #housing_center kbt.settings 1
execute if score #housing_center kbt.settings matches 4.. run scoreboard players set #housing_center kbt.settings 0
function kbt:settings/render
