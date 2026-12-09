scoreboard players add #settings_open_steps kbt.settings 1
execute if block ~ ~ ~ #kbt:routes/loot_chests run function kbt:settings/open/target
execute unless score #settings_open_hit kbt.settings matches 1 if score #settings_open_steps kbt.settings matches ..24 if block ~ ~ ~ #kbt:routes/ray_passable positioned ^ ^ ^0.25 run function kbt:settings/open/ray
