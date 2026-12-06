data modify storage kbt:imports runtime.lookup_key set from storage kbt:imports entry.key
data modify storage kbt:imports runtime.lookup_source set from storage kbt:progress_reset hidden_keys
function kbt:imports/lookup
execute if data storage kbt:imports runtime.found.key run scoreboard players set #ki_reset_hidden kbt.settings 1
