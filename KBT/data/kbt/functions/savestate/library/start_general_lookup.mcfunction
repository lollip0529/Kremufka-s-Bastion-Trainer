scoreboard players operation #ss_slot kbt.settings = @s kbt.ss_select
function kbt:savestate/library/lookup
execute if data storage kbt:savestate_library record.slot run scoreboard players set #ss_start_handled kbt.settings 1
execute if score #ss_start_handled kbt.settings matches 1 run function kbt:savestate/library/play
