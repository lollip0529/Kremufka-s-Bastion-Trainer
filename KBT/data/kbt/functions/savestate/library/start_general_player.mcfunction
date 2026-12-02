function kbt:savestate/library/context
execute if score #ss_menu_ok kbt.settings matches 1 if score #ss_lib_ready kbt.settings matches 1 run function kbt:savestate/library/start_general_lookup
