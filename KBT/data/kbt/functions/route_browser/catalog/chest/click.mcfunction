scoreboard players set #rb_slot kbt.settings -1
execute if data storage kbt:route_chest items[{Slot:0b}] unless data storage kbt:route_chest observed[{Slot:0b}] run scoreboard players set #rb_slot kbt.settings 0
execute if data storage kbt:route_chest items[{Slot:1b}] unless data storage kbt:route_chest observed[{Slot:1b}] run scoreboard players set #rb_slot kbt.settings 1
execute if data storage kbt:route_chest items[{Slot:2b}] unless data storage kbt:route_chest observed[{Slot:2b}] run scoreboard players set #rb_slot kbt.settings 2
execute if data storage kbt:route_chest items[{Slot:3b}] unless data storage kbt:route_chest observed[{Slot:3b}] run scoreboard players set #rb_slot kbt.settings 3
execute if data storage kbt:route_chest items[{Slot:4b}] unless data storage kbt:route_chest observed[{Slot:4b}] run scoreboard players set #rb_slot kbt.settings 4
execute if data storage kbt:route_chest items[{Slot:5b}] unless data storage kbt:route_chest observed[{Slot:5b}] run scoreboard players set #rb_slot kbt.settings 5
execute if data storage kbt:route_chest items[{Slot:6b}] unless data storage kbt:route_chest observed[{Slot:6b}] run scoreboard players set #rb_slot kbt.settings 6
execute if data storage kbt:route_chest items[{Slot:7b}] unless data storage kbt:route_chest observed[{Slot:7b}] run scoreboard players set #rb_slot kbt.settings 7
execute if data storage kbt:route_chest items[{Slot:8b}] unless data storage kbt:route_chest observed[{Slot:8b}] run scoreboard players set #rb_slot kbt.settings 8
execute if data storage kbt:route_chest items[{Slot:9b}] unless data storage kbt:route_chest observed[{Slot:9b}] run scoreboard players set #rb_slot kbt.settings 9
execute if data storage kbt:route_chest items[{Slot:10b}] unless data storage kbt:route_chest observed[{Slot:10b}] run scoreboard players set #rb_slot kbt.settings 10
execute if data storage kbt:route_chest items[{Slot:11b}] unless data storage kbt:route_chest observed[{Slot:11b}] run scoreboard players set #rb_slot kbt.settings 11
execute if data storage kbt:route_chest items[{Slot:12b}] unless data storage kbt:route_chest observed[{Slot:12b}] run scoreboard players set #rb_slot kbt.settings 12
execute if data storage kbt:route_chest items[{Slot:13b}] unless data storage kbt:route_chest observed[{Slot:13b}] run scoreboard players set #rb_slot kbt.settings 13
execute if data storage kbt:route_chest items[{Slot:14b}] unless data storage kbt:route_chest observed[{Slot:14b}] run scoreboard players set #rb_slot kbt.settings 14
execute if data storage kbt:route_chest items[{Slot:15b}] unless data storage kbt:route_chest observed[{Slot:15b}] run scoreboard players set #rb_slot kbt.settings 15
execute if data storage kbt:route_chest items[{Slot:16b}] unless data storage kbt:route_chest observed[{Slot:16b}] run scoreboard players set #rb_slot kbt.settings 16
execute if data storage kbt:route_chest items[{Slot:17b}] unless data storage kbt:route_chest observed[{Slot:17b}] run scoreboard players set #rb_slot kbt.settings 17
execute if data storage kbt:route_chest items[{Slot:18b}] unless data storage kbt:route_chest observed[{Slot:18b}] run scoreboard players set #rb_slot kbt.settings 18
execute if data storage kbt:route_chest items[{Slot:19b}] unless data storage kbt:route_chest observed[{Slot:19b}] run scoreboard players set #rb_slot kbt.settings 19
execute if data storage kbt:route_chest items[{Slot:20b}] unless data storage kbt:route_chest observed[{Slot:20b}] run scoreboard players set #rb_slot kbt.settings 20
execute if data storage kbt:route_chest items[{Slot:21b}] unless data storage kbt:route_chest observed[{Slot:21b}] run scoreboard players set #rb_slot kbt.settings 21
execute if data storage kbt:route_chest items[{Slot:22b}] unless data storage kbt:route_chest observed[{Slot:22b}] run scoreboard players set #rb_slot kbt.settings 22
execute if data storage kbt:route_chest items[{Slot:23b}] unless data storage kbt:route_chest observed[{Slot:23b}] run scoreboard players set #rb_slot kbt.settings 23
execute if data storage kbt:route_chest items[{Slot:24b}] unless data storage kbt:route_chest observed[{Slot:24b}] run scoreboard players set #rb_slot kbt.settings 24
execute if data storage kbt:route_chest items[{Slot:25b}] unless data storage kbt:route_chest observed[{Slot:25b}] run scoreboard players set #rb_slot kbt.settings 25
execute if data storage kbt:route_chest items[{Slot:26b}] unless data storage kbt:route_chest observed[{Slot:26b}] run scoreboard players set #rb_slot kbt.settings 26
execute if score #rb_slot kbt.settings matches 0 store result score #rb_pick kbt.settings run data get storage kbt:route_chest choices[0].id
execute if score #rb_slot kbt.settings matches 9 run data modify storage kbt:route_favorites input set from storage kbt:route_chest choices[0]
execute if score #rb_slot kbt.settings matches 1 store result score #rb_pick kbt.settings run data get storage kbt:route_chest choices[1].id
execute if score #rb_slot kbt.settings matches 10 run data modify storage kbt:route_favorites input set from storage kbt:route_chest choices[1]
execute if score #rb_slot kbt.settings matches 2 store result score #rb_pick kbt.settings run data get storage kbt:route_chest choices[2].id
execute if score #rb_slot kbt.settings matches 11 run data modify storage kbt:route_favorites input set from storage kbt:route_chest choices[2]
execute if score #rb_slot kbt.settings matches 3 store result score #rb_pick kbt.settings run data get storage kbt:route_chest choices[3].id
execute if score #rb_slot kbt.settings matches 12 run data modify storage kbt:route_favorites input set from storage kbt:route_chest choices[3]
execute if score #rb_slot kbt.settings matches 4 store result score #rb_pick kbt.settings run data get storage kbt:route_chest choices[4].id
execute if score #rb_slot kbt.settings matches 13 run data modify storage kbt:route_favorites input set from storage kbt:route_chest choices[4]
execute if score #rb_slot kbt.settings matches 5 store result score #rb_pick kbt.settings run data get storage kbt:route_chest choices[5].id
execute if score #rb_slot kbt.settings matches 14 run data modify storage kbt:route_favorites input set from storage kbt:route_chest choices[5]
execute if score #rb_slot kbt.settings matches 6 store result score #rb_pick kbt.settings run data get storage kbt:route_chest choices[6].id
execute if score #rb_slot kbt.settings matches 15 run data modify storage kbt:route_favorites input set from storage kbt:route_chest choices[6]
execute if score #rb_slot kbt.settings matches 7 store result score #rb_pick kbt.settings run data get storage kbt:route_chest choices[7].id
execute if score #rb_slot kbt.settings matches 16 run data modify storage kbt:route_favorites input set from storage kbt:route_chest choices[7]
execute if score #rb_slot kbt.settings matches 8 store result score #rb_pick kbt.settings run data get storage kbt:route_chest choices[8].id
execute if score #rb_slot kbt.settings matches 17 run data modify storage kbt:route_favorites input set from storage kbt:route_chest choices[8]
execute if score #rb_slot kbt.settings matches 0..8 if data storage kbt:route_chest choices[0] run function kbt:route_browser/catalog/rows/pick
execute if score #rb_slot kbt.settings matches 0..8 if data storage kbt:route_chest choices[0] run scoreboard players set #rb_book_page kbt.settings 0
execute if score #rb_slot kbt.settings matches 9..17 run function kbt:route_browser/catalog/favorites/toggle_valid
execute if score #rb_slot kbt.settings matches 18 run scoreboard players remove #rb_page kbt.settings 1
execute if score #rb_slot kbt.settings matches 19 run scoreboard players set #rb_source kbt.settings 0
execute if score #rb_slot kbt.settings matches 20 run scoreboard players set #rb_source kbt.settings 1
execute if score #rb_slot kbt.settings matches 21 run scoreboard players add #rb_fav_filter kbt.settings 1
execute if score #rb_fav_filter kbt.settings matches 2 run scoreboard players set #rb_fav_filter kbt.settings 0
execute if score #rb_slot kbt.settings matches 19..21 run scoreboard players set #rb_dirty kbt.settings 1
execute if score #rb_slot kbt.settings matches 23 if data storage kbt:route_browser selected run function kbt:route_browser/catalog/chest/tag
execute if score #rb_slot kbt.settings matches 24 if data storage kbt:route_browser selected run data modify storage kbt:route_info view.record set from storage kbt:route_browser selected
execute if score #rb_slot kbt.settings matches 24 if data storage kbt:route_browser selected run function kbt:route_browser/catalog/info/show
execute if score #rb_slot kbt.settings matches 25 run function kbt:route_browser/catalog/more_routes/message
execute if score #rb_slot kbt.settings matches 26 run scoreboard players add #rb_page kbt.settings 1
execute if score #rb_slot kbt.settings matches 0.. run playsound minecraft:block.wooden_button.click_on master @s ~ ~ ~ 0.3 1
