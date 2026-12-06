scoreboard players set #ki_reset_hidden kbt.settings 0
execute if score #ki_phase kbt.settings matches 1 if data storage kbt:progress_reset hidden_keys[0] run function kbt:imports/reset_filter
execute if score #ki_phase kbt.settings matches 1 run data modify storage kbt:imports entry.kind set value "playlist"
execute if score #ki_phase kbt.settings matches 1 unless score #ki_reset_hidden kbt.settings matches 1 run data modify storage kbt:imports runtime.raw append from storage kbt:imports entry
execute if score #ki_phase kbt.settings matches 1 run scoreboard players set #ki_slot_ok kbt.settings 1
