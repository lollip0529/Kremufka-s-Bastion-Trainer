scoreboard players set #ss_total kbt.settings 0
scoreboard players set #ss_slot kbt.settings 1
function kbt:savestate/library/page_count_next
scoreboard players set #ss_page_size kbt.settings 10
scoreboard players set #ss_last kbt.settings 0
execute if score #ss_total kbt.settings matches 1.. run scoreboard players operation #ss_last kbt.settings = #ss_total kbt.settings
execute if score #ss_total kbt.settings matches 1.. run scoreboard players remove #ss_last kbt.settings 1
scoreboard players operation #ss_last kbt.settings /= #ss_page_size kbt.settings
execute unless score @s kbt.ss_page matches 0.. run scoreboard players set @s kbt.ss_page 0
execute if score @s kbt.ss_page > #ss_last kbt.settings run scoreboard players operation @s kbt.ss_page = #ss_last kbt.settings
