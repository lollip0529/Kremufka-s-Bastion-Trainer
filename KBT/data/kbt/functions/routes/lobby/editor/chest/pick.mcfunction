scoreboard players set #led_size kbt.settings 18
scoreboard players operation #led_skip kbt.settings = #led_page kbt.settings
scoreboard players remove #led_skip kbt.settings 1
scoreboard players operation #led_skip kbt.settings *= #led_size kbt.settings
scoreboard players operation #led_skip kbt.settings += #led_click kbt.settings
function kbt:routes/lobby/editor/pick
