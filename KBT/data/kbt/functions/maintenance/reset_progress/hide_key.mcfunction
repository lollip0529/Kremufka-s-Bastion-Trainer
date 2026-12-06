data modify storage kbt:imports runtime.lookup_key set from storage kbt:progress_reset hide_key
data modify storage kbt:imports runtime.lookup_source set from storage kbt:progress_reset hidden_keys
function kbt:imports/lookup
data modify storage kbt:progress_reset hidden_entry set value {key:""}
data modify storage kbt:progress_reset hidden_entry.key set from storage kbt:progress_reset hide_key
execute unless data storage kbt:imports runtime.found.key run data modify storage kbt:progress_reset hidden_keys append from storage kbt:progress_reset hidden_entry
