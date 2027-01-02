function kbt:savestate/buried/check
execute if score #ss_rock kbt.settings matches 1 run data modify storage kbt:savestate draft.compact_buried set value 1b
execute if score #ss_rock kbt.settings matches 1 run scoreboard players set #ss_fast kbt.settings 2
