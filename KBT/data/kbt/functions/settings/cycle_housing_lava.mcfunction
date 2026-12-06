function kbt:settings/click
scoreboard players add #housing_lava kbt.settings 1
execute if score #housing_lava kbt.settings matches 3.. run scoreboard players set #housing_lava kbt.settings 0
function kbt:settings/render
