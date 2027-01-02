# v1.0 lists 50 slots. Only use the 12 that this archive can address.
scoreboard players set #ss_free_min kbt.settings 1
scoreboard players set #ss_free_max kbt.settings 12
execute if data storage kbt:savestate_library {split_terrain:1b} run function kbt:savestate/library/prefer
execute store result score #ss_free_slot kbt.settings run data get storage kbt:savestate_library free[0]
execute if score #ss_free_slot kbt.settings matches 13..50 run function kbt:savestate/library/search
