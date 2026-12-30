scoreboard players set #led_run kbt.settings 0
scoreboard players operation #led_run kbt.settings = #led_act kbt.settings
scoreboard players set #led_act kbt.settings 0
scoreboard players set #led_dirty kbt.settings 1
execute if score #led_run kbt.settings matches 4 run function kbt:routes/lobby/buttons/open_creator
execute if score #led_run kbt.settings matches 2..3 if data storage kbt:lobby_editor selected.import_key run scoreboard players set #led_run kbt.settings 0
execute if score #led_run kbt.settings matches 1..3 if data storage kbt:lobby_editor selected run function kbt:routes/lobby/buttons/check
execute if score #led_run kbt.settings matches 1..3 if data storage kbt:lobby_editor selected if score #rl_menu_ok kbt.settings matches 1 run function kbt:routes/lobby/editor/act_ready
