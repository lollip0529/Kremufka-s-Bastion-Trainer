scoreboard objectives add kbt.led_book trigger
execute unless score #led_tab kbt.settings matches 0..2 run scoreboard players set #led_tab kbt.settings 0
scoreboard players set #led_sel_id kbt.settings -1
scoreboard players set #led_sel_slot kbt.settings -1
scoreboard players set #led_page kbt.settings 1
scoreboard players set #led_book_page kbt.settings 0
scoreboard players set #led_act kbt.settings 0
scoreboard players set #led_dirty kbt.settings 1
