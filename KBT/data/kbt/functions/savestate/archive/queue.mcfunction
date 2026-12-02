execute store result score #ss_archive_slot kbt.settings run data get storage kbt:savestate_library pending.slot
tag @a remove kbt.ss_archive_user
tag @s add kbt.ss_archive_user
scoreboard players set #ss_archive_ticks kbt.settings 0
scoreboard players set #ss_archive_step kbt.settings 1
function kbt:savestate/archive/at_slot
