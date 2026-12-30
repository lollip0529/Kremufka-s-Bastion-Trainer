data remove storage kbt:lobby_editor queue[0]
scoreboard players remove #led_skip kbt.settings 1
execute if score #led_skip kbt.settings matches 1.. if data storage kbt:lobby_editor queue[0] run function kbt:routes/lobby/editor/skip
