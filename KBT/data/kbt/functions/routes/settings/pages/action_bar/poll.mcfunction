execute unless data block ~ ~ ~ Items[{Slot:4b,tag:{kbt_menu:1b,kbt_action:"rp_actionbar_title",kbt_layout:2b}}] run function kbt:routes/settings/render
function kbt:settings/action_bar/poll_timer
execute unless score @s kbt.rp_locator = #rp_locator kbt.settings run function kbt:routes/settings/render
execute unless score @s kbt.rp_steps = #rp_steps_left kbt.settings run function kbt:routes/settings/render
execute unless data block ~ ~ ~ Items[{Slot:14b,Count:2b,id:"minecraft:paper",tag:{kbt_menu:1b,kbt_action:"rp_steps_left"}}] run function kbt:routes/settings/cycle_steps_left
execute unless data block ~ ~ ~ Items[{Slot:11b,Count:2b,id:"minecraft:compass",tag:{kbt_menu:1b,kbt_action:"rp_locator"}}] run function kbt:routes/settings/cycle_locator
execute unless score @s kbt.gdisplay = #gold_display kbt.settings run function kbt:settings/info/render
execute unless data block ~ ~ ~ Items[{Slot:15b,Count:2b,id:"minecraft:gold_ingot",tag:{kbt_menu:1b,kbt_action:"gold_display"}}] run function kbt:settings/cycle_gold_display
function kbt:routes/settings/pages/poll_navigation
