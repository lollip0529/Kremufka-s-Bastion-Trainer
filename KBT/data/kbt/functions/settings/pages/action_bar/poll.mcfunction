execute unless data block ~ ~ ~ Items[{Slot:4b,tag:{kbt_menu:1b,kbt_action:"actionbar_title"}}] run function kbt:settings/render
execute unless score @s kbt.gdisplay = #gold_display kbt.settings run function kbt:settings/render
function kbt:settings/action_bar/poll_timer
execute unless data block ~ ~ ~ Items[{Slot:14b,Count:2b,id:"minecraft:gold_ingot",tag:{kbt_menu:1b,kbt_action:"gold_display"}}] run function kbt:settings/cycle_gold_display
execute unless data block ~ ~ ~ Items[{Slot:9b,tag:{kbt_menu:1b,kbt_action:"previous"}}] run function kbt:settings/pages/previous
execute if score @s kbt.page matches 6 unless data block ~ ~ ~ Items[{Slot:17b,tag:{kbt_menu:1b,kbt_action:"next"}}] run function kbt:settings/pages/next
