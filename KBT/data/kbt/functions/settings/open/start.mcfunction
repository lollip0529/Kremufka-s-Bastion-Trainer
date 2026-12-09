scoreboard players set #settings_open_steps kbt.settings 0
scoreboard players set #settings_open_hit kbt.settings 0
scoreboard players set #settings_open_ray kbt.settings 1
execute anchored eyes positioned ^ ^ ^ anchored feet run function kbt:settings/open/ray
scoreboard players set #settings_open_ray kbt.settings 0
execute unless score #settings_open_hit kbt.settings matches 1 run function kbt:settings/open/nearest
