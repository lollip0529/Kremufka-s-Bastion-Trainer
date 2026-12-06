data modify storage kbt:progress_reset current set from storage kbt:progress_reset queue[0]
data remove storage kbt:progress_reset queue[0]
scoreboard players set #reset_remove kbt.settings 0
execute if data storage kbt:progress_reset current{source:1} run scoreboard players set #reset_remove kbt.settings 1
execute if data storage kbt:progress_reset current.import_key run scoreboard players set #reset_remove kbt.settings 1
execute if data storage kbt:progress_reset current.layout{imported:1b} run scoreboard players set #reset_remove kbt.settings 1
execute if data storage kbt:progress_reset current{mode:"movement"} run scoreboard players set #reset_remove kbt.settings 0
execute if score #reset_remove kbt.settings matches 0 run data modify storage kbt:progress_reset kept append from storage kbt:progress_reset current
execute if score #reset_remove kbt.settings matches 1 if data storage kbt:progress_reset current.import_key run data modify storage kbt:progress_reset hide_key set from storage kbt:progress_reset current.import_key
execute if score #reset_remove kbt.settings matches 1 if data storage kbt:progress_reset current.import_key run function kbt:maintenance/reset_progress/hide_key
execute if data storage kbt:progress_reset queue[0] run function kbt:maintenance/reset_progress/routes
