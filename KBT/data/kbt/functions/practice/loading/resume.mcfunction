function kbt:practice/scenario/capture_settings
data modify storage kbt:general_practice menu set from storage kbt:general_practice settings
data modify storage kbt:general_practice settings set from storage kbt:general_practice loading.settings
function kbt:practice/scenario/apply_settings
execute store result score #run_type kbt.settings run data get storage kbt:general_practice loading.bastion
execute store result score #run_floor kbt.settings run data get storage kbt:general_practice loading.floor
execute store result score #gp_replay kbt.settings run data get storage kbt:general_practice loading.replay
