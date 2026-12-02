scoreboard players operation #ss_slot kbt.settings = @s kbt.ss_select
function kbt:savestate/library/lookup
scoreboard players set #ss_saved_route kbt.settings 0
execute if data storage kbt:savestate_library record{mode:1} store result score #ss_saved_route kbt.settings run data get storage kbt:savestate_library record.route_id
execute if score #ss_saved_route kbt.settings matches 1.. if score #ss_saved_route kbt.settings = #rc_target kbt.settings run scoreboard players set #ss_start_handled kbt.settings 1
execute if score #ss_start_handled kbt.settings matches 1 run function kbt:savestate/library/play
