function kbt:settings/click
scoreboard players operation #saturation kbt.settings += #sat_direction kbt.settings
execute if score #saturation kbt.settings matches 21.. run scoreboard players set #saturation kbt.settings 0
execute if score #saturation kbt.settings matches ..-1 run scoreboard players set #saturation kbt.settings 20
function kbt:settings/refresh
