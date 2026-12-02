execute if score @s kbt.ss_menu matches 1..12 run scoreboard players operation #ss_slot kbt.settings = @s kbt.ss_menu
execute if score @s kbt.ss_menu matches 21..32 run scoreboard players operation #ss_slot kbt.settings = @s kbt.ss_menu
execute if score @s kbt.ss_menu matches 21..32 run scoreboard players remove #ss_slot kbt.settings 20
execute if score @s kbt.ss_menu matches 41..52 run scoreboard players operation #ss_slot kbt.settings = @s kbt.ss_menu
execute if score @s kbt.ss_menu matches 41..52 run scoreboard players remove #ss_slot kbt.settings 40
execute if score @s kbt.ss_menu matches 1..52 run function kbt:savestate/library/lookup
execute if score @s kbt.ss_menu matches 1..12 if data storage kbt:savestate_library record.slot run function kbt:savestate/library/toggle
execute if score @s kbt.ss_menu matches 21..32 if data storage kbt:savestate_library record.slot run function kbt:savestate/library/rename_start
execute if score @s kbt.ss_menu matches 41..52 if data storage kbt:savestate_library record.slot run function kbt:savestate/library/delete
execute if score @s kbt.ss_menu matches 61 run function kbt:savestate/library/rename_apply
execute if score @s kbt.ss_menu matches 62 run function kbt:savestate/library/rename_clear
execute if score @s kbt.ss_menu matches 1..12 run function kbt:savestate/library/show
execute if score @s kbt.ss_menu matches 41..52 run function kbt:savestate/library/show
execute if score @s kbt.ss_menu matches 64..65 run function kbt:savestate/library/page_change
