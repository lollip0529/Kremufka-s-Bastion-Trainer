execute unless score @s kbt.ab_timer = #actionbar_timer kbt.settings run function kbt:settings/refresh
execute unless data block ~ ~ ~ Items[{Slot:12b,Count:2b,id:"minecraft:clock",tag:{kbt_menu:1b,kbt_action:"actionbar_timer"}}] run function kbt:settings/cycle_actionbar_timer
