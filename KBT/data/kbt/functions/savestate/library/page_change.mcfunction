function kbt:savestate/library/page_count
execute if score @s kbt.ss_menu matches 64 if score @s kbt.ss_page matches 1.. run scoreboard players remove @s kbt.ss_page 1
execute if score @s kbt.ss_menu matches 65 if score @s kbt.ss_page < #ss_last kbt.settings run scoreboard players add @s kbt.ss_page 1
function kbt:savestate/library/show
