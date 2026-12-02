data modify storage kbt:savestate_library archive_owner set from storage kbt:savestate_library pending.owner
execute store success score #ss_archive_owner_diff kbt.settings run data modify storage kbt:savestate_library archive_owner set from entity @s UUID
function kbt:savestate/library/context
execute if score #ss_archive_owner_diff kbt.settings matches 0 if score #ss_menu_ok kbt.settings matches 1 run function kbt:savestate/library/play_check
execute if score #ss_archive_owner_diff kbt.settings matches 0 if score #ss_menu_ok kbt.settings matches 1 if score #ss_can_play kbt.settings matches 1 in minecraft:the_nether run function kbt:savestate/library/enter
