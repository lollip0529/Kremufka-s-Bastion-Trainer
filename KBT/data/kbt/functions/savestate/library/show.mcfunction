scoreboard players enable @s kbt.ss_menu
tellraw @s {"text":"--- Save Start ---","color":"aqua","bold":true}
function kbt:savestate/library/page_count
scoreboard players operation #ss_first kbt.settings = @s kbt.ss_page
scoreboard players operation #ss_first kbt.settings *= #ss_page_size kbt.settings
scoreboard players operation #ss_limit kbt.settings = #ss_first kbt.settings
scoreboard players add #ss_limit kbt.settings 10
scoreboard players set #ss_shown kbt.settings 0
scoreboard players set #ss_slot kbt.settings 1
function kbt:savestate/library/show_next
execute if score #ss_shown kbt.settings matches 0 run tellraw @s {"text":"Drop your selected savestate tool during General or Route Practice to create a savestate.","color":"gray"}
execute if score #ss_shown kbt.settings matches 1.. run tellraw @s {"text":"Click a name to select or deselect it. Use General Practice Start to resume the selected savestate.","color":"gray"}
execute if score #ss_total kbt.settings matches 1.. run function kbt:savestate/library/page_controls
execute if score @s kbt.ss_rename matches 1.. run function kbt:savestate/library/rename_controls
