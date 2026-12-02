function kbt:savestate/library/context
execute if score #ss_menu_ok kbt.settings matches 1 if score #ss_lib_ready kbt.settings matches 1 run function kbt:savestate/library/show
execute if score #ss_menu_ok kbt.settings matches 1 unless score #ss_lib_ready kbt.settings matches 1 run tellraw @s {"text":"Savestates are still loading.","color":"yellow"}
