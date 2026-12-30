scoreboard players set #led_click kbt.settings -1
execute if data storage kbt:lobby_editor items[{Slot:0b}] unless data storage kbt:lobby_editor observed[{Slot:0b}] run scoreboard players set #led_click kbt.settings 0
execute if data storage kbt:lobby_editor items[{Slot:1b}] unless data storage kbt:lobby_editor observed[{Slot:1b}] run scoreboard players set #led_click kbt.settings 1
execute if data storage kbt:lobby_editor items[{Slot:2b}] unless data storage kbt:lobby_editor observed[{Slot:2b}] run scoreboard players set #led_click kbt.settings 2
execute if data storage kbt:lobby_editor items[{Slot:3b}] unless data storage kbt:lobby_editor observed[{Slot:3b}] run scoreboard players set #led_click kbt.settings 3
execute if data storage kbt:lobby_editor items[{Slot:4b}] unless data storage kbt:lobby_editor observed[{Slot:4b}] run scoreboard players set #led_click kbt.settings 4
execute if data storage kbt:lobby_editor items[{Slot:5b}] unless data storage kbt:lobby_editor observed[{Slot:5b}] run scoreboard players set #led_click kbt.settings 5
execute if data storage kbt:lobby_editor items[{Slot:6b}] unless data storage kbt:lobby_editor observed[{Slot:6b}] run scoreboard players set #led_click kbt.settings 6
execute if data storage kbt:lobby_editor items[{Slot:7b}] unless data storage kbt:lobby_editor observed[{Slot:7b}] run scoreboard players set #led_click kbt.settings 7
execute if data storage kbt:lobby_editor items[{Slot:8b}] unless data storage kbt:lobby_editor observed[{Slot:8b}] run scoreboard players set #led_click kbt.settings 8
execute if data storage kbt:lobby_editor items[{Slot:9b}] unless data storage kbt:lobby_editor observed[{Slot:9b}] run scoreboard players set #led_click kbt.settings 9
execute if data storage kbt:lobby_editor items[{Slot:10b}] unless data storage kbt:lobby_editor observed[{Slot:10b}] run scoreboard players set #led_click kbt.settings 10
execute if data storage kbt:lobby_editor items[{Slot:11b}] unless data storage kbt:lobby_editor observed[{Slot:11b}] run scoreboard players set #led_click kbt.settings 11
execute if data storage kbt:lobby_editor items[{Slot:12b}] unless data storage kbt:lobby_editor observed[{Slot:12b}] run scoreboard players set #led_click kbt.settings 12
execute if data storage kbt:lobby_editor items[{Slot:13b}] unless data storage kbt:lobby_editor observed[{Slot:13b}] run scoreboard players set #led_click kbt.settings 13
execute if data storage kbt:lobby_editor items[{Slot:14b}] unless data storage kbt:lobby_editor observed[{Slot:14b}] run scoreboard players set #led_click kbt.settings 14
execute if data storage kbt:lobby_editor items[{Slot:15b}] unless data storage kbt:lobby_editor observed[{Slot:15b}] run scoreboard players set #led_click kbt.settings 15
execute if data storage kbt:lobby_editor items[{Slot:16b}] unless data storage kbt:lobby_editor observed[{Slot:16b}] run scoreboard players set #led_click kbt.settings 16
execute if data storage kbt:lobby_editor items[{Slot:17b}] unless data storage kbt:lobby_editor observed[{Slot:17b}] run scoreboard players set #led_click kbt.settings 17
execute if data storage kbt:lobby_editor items[{Slot:18b}] unless data storage kbt:lobby_editor observed[{Slot:18b}] run scoreboard players set #led_click kbt.settings 18
execute if data storage kbt:lobby_editor items[{Slot:19b}] unless data storage kbt:lobby_editor observed[{Slot:19b}] run scoreboard players set #led_click kbt.settings 19
execute if data storage kbt:lobby_editor items[{Slot:20b}] unless data storage kbt:lobby_editor observed[{Slot:20b}] run scoreboard players set #led_click kbt.settings 20
execute if data storage kbt:lobby_editor items[{Slot:21b}] unless data storage kbt:lobby_editor observed[{Slot:21b}] run scoreboard players set #led_click kbt.settings 21
execute if data storage kbt:lobby_editor items[{Slot:22b}] unless data storage kbt:lobby_editor observed[{Slot:22b}] run scoreboard players set #led_click kbt.settings 22
execute if data storage kbt:lobby_editor items[{Slot:23b}] unless data storage kbt:lobby_editor observed[{Slot:23b}] run scoreboard players set #led_click kbt.settings 23
execute if data storage kbt:lobby_editor items[{Slot:24b}] unless data storage kbt:lobby_editor observed[{Slot:24b}] run scoreboard players set #led_click kbt.settings 24
execute if data storage kbt:lobby_editor items[{Slot:25b}] unless data storage kbt:lobby_editor observed[{Slot:25b}] run scoreboard players set #led_click kbt.settings 25
execute if data storage kbt:lobby_editor items[{Slot:26b}] unless data storage kbt:lobby_editor observed[{Slot:26b}] run scoreboard players set #led_click kbt.settings 26
execute if score #led_click kbt.settings matches 0..17 run function kbt:routes/lobby/editor/chest/pick
execute if score #led_click kbt.settings matches 18 run scoreboard players remove #led_page kbt.settings 1
execute if score #led_click kbt.settings matches 19 run scoreboard players set #led_tab kbt.settings 0
execute if score #led_click kbt.settings matches 20 run scoreboard players set #led_tab kbt.settings 1
execute if score #led_click kbt.settings matches 21 run scoreboard players set #led_tab kbt.settings 2
execute if score #led_click kbt.settings matches 19..21 run function kbt:routes/lobby/editor/tab
execute if score #led_click kbt.settings matches 22 run scoreboard players set #led_act kbt.settings 4
execute if score #led_click kbt.settings matches 23 run scoreboard players set #led_act kbt.settings 1
execute if score #led_click kbt.settings matches 24 run scoreboard players set #led_act kbt.settings 2
execute if score #led_click kbt.settings matches 25 run scoreboard players set #led_act kbt.settings 3
execute if score #led_click kbt.settings matches 26 run scoreboard players add #led_page kbt.settings 1
execute if score #led_click kbt.settings matches 0.. run playsound minecraft:block.wooden_button.click_on master @s ~ ~ ~ 0.3 1
