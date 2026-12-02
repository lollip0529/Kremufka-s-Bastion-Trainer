function kbt:savestate/library/play_check
execute if score #ss_can_play kbt.settings matches 1 in minecraft:the_nether run function kbt:savestate/library/play_ready
