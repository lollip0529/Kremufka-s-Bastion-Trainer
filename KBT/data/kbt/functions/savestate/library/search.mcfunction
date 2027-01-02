execute store result score #ss_free_count kbt.settings run data get storage kbt:savestate_library free
execute if score #ss_free_count kbt.settings matches 1..50 run function kbt:savestate/library/rotate_free
