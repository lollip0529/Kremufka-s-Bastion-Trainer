execute unless score @s kbt.rp_locator = #rp_locator kbt.settings run function kbt:routes/settings/render
execute unless score @s kbt.rp_piglins = #rp_piglins kbt.settings run function kbt:routes/settings/render
execute unless score @s kbt.rp_hoglins = #rp_hoglins kbt.settings run function kbt:routes/settings/render
execute unless score @s kbt.rp_steps = #rp_steps_left kbt.settings run function kbt:routes/settings/render
execute unless score @s kbt.rp_ptimes = #rp_phase_times kbt.settings run function kbt:routes/settings/render
execute unless score @s kbt.ranked = #ranked_loot kbt.settings run function kbt:routes/settings/render
execute unless score @s kbt.saturation = #saturation kbt.settings run function kbt:routes/settings/render
execute unless score @s kbt.warp = #fake_warp kbt.settings run function kbt:routes/settings/render
execute if score @s kbt.rp_page matches 0 unless data block ~ ~ ~ Items[{Slot:22b,Count:2b,id:"minecraft:clock",tag:{kbt_menu:1b,kbt_action:"fake_warp"}}] run function kbt:settings/cycle_fake_warp
execute unless data block ~ ~ ~ Items[{Slot:10b,Count:2b,id:"minecraft:piglin_spawn_egg",tag:{kbt_menu:1b,kbt_action:"rp_piglins"}}] run function kbt:routes/settings/cycle_piglins
execute unless data block ~ ~ ~ Items[{Slot:11b,Count:2b,id:"minecraft:hoglin_spawn_egg",tag:{kbt_menu:1b,kbt_action:"rp_hoglins"}}] run function kbt:routes/settings/cycle_hoglins
execute unless data block ~ ~ ~ Items[{Slot:13b,Count:2b,id:"minecraft:paper",tag:{kbt_menu:1b,kbt_action:"rp_steps_left"}}] run function kbt:routes/settings/cycle_steps_left
execute unless data block ~ ~ ~ Items[{Slot:14b,Count:2b,id:"minecraft:clock",tag:{kbt_menu:1b,kbt_action:"rp_phase_times"}}] run function kbt:routes/settings/cycle_phase_times
execute unless data block ~ ~ ~ Items[{Slot:4b,tag:{kbt_menu:1b,kbt_action:"rp_title"}}] run function kbt:routes/settings/render
execute unless data block ~ ~ ~ Items[{Slot:12b,Count:2b,id:"minecraft:compass",tag:{kbt_menu:1b,kbt_action:"rp_locator"}}] run function kbt:routes/settings/cycle_locator
function kbt:routes/settings/pages/poll_navigation
execute if score @s kbt.rp_page matches 0 unless data block ~ ~ ~ Items[{Slot:15b,Count:2b,tag:{kbt_menu:1b,kbt_action:"ranked_loot"}}] run function kbt:settings/cycle_ranked_loot
execute if score @s kbt.rp_page matches 0 run function kbt:settings/saturation/poll
