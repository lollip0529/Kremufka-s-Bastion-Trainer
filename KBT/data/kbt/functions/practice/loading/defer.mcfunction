function kbt:practice/scenario/capture_settings
data modify storage kbt:general_practice loading set value {}
data modify storage kbt:general_practice loading.settings set from storage kbt:general_practice settings
execute store result storage kbt:general_practice loading.bastion int 1 run scoreboard players get #run_type kbt.settings
execute store result storage kbt:general_practice loading.floor int 1 run scoreboard players get #run_floor kbt.settings
execute store result storage kbt:general_practice loading.replay int 1 run scoreboard players get #gp_replay kbt.settings
data modify storage kbt:general_practice settings set from storage kbt:general_practice menu
function kbt:practice/scenario/apply_settings
data remove storage kbt:general_practice menu
data remove storage kbt:general_practice settings
