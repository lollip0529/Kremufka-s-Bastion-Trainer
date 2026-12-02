scoreboard players add #ss_archive_ticks kbt.settings 1
scoreboard players set #ss_archive_step kbt.settings 2
function kbt:savestate/archive/at_slot
execute if score #ss_archive_job kbt.settings matches 1.. if score #ss_archive_ticks kbt.settings matches 201.. run function kbt:savestate/archive/failed
