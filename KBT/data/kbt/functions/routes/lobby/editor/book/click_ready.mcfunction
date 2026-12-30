playsound minecraft:item.book.page_turn master @s ~ ~ ~ 0.5 1
execute if score @s kbt.led_book matches 5 run scoreboard players set #led_tab kbt.settings 0
execute if score @s kbt.led_book matches 6 run scoreboard players set #led_tab kbt.settings 1
execute if score @s kbt.led_book matches 7 run scoreboard players set #led_tab kbt.settings 2
execute if score @s kbt.led_book matches 5..7 run function kbt:routes/lobby/editor/tab
execute if score @s kbt.led_book matches 101..200 run scoreboard players operation #led_skip kbt.settings = @s kbt.led_book
execute if score @s kbt.led_book matches 101..200 run scoreboard players remove #led_skip kbt.settings 101
execute if score @s kbt.led_book matches 101..200 run function kbt:routes/lobby/editor/pick
execute if score @s kbt.led_book matches 1..4 run scoreboard players operation #led_act kbt.settings = @s kbt.led_book
execute if score @s kbt.led_book matches 1..4 run function kbt:routes/lobby/editor/act
