function kbt:settings/click
scoreboard players add #ranked_loot kbt.settings 1
execute if score #ranked_loot kbt.settings matches 2.. run scoreboard players set #ranked_loot kbt.settings 0
function kbt:settings/refresh
