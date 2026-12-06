data modify storage kbt:progress_reset current set from storage kbt:progress_reset queue[0]
data remove storage kbt:progress_reset queue[0]
scoreboard players set #reset_hide kbt.settings 0
execute if data storage kbt:progress_reset current{kind:"route"} run scoreboard players set #reset_hide kbt.settings 1
execute if data storage kbt:progress_reset current{kind:"playlist"} run scoreboard players set #reset_hide kbt.settings 1
execute if score #reset_hide kbt.settings matches 1 if data storage kbt:progress_reset current.key run data modify storage kbt:progress_reset hide_key set from storage kbt:progress_reset current.key
execute if score #reset_hide kbt.settings matches 1 if data storage kbt:progress_reset current.key run function kbt:maintenance/reset_progress/hide_key
execute if data storage kbt:progress_reset queue[0] run function kbt:maintenance/reset_progress/imports
