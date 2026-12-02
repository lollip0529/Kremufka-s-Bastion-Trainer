scoreboard players set #ss_start_handled kbt.settings 0
function kbt:savestate/library/context
execute if score #ss_menu_ok kbt.settings matches 1 if score #ss_lib_ready kbt.settings matches 1 if score @s kbt.ss_select matches 1.. run function kbt:savestate/library/start_route_lookup
