# The prepared world has a netherrack exterior in slots 7..12. Both groups can store any save.
execute if score #run_floor kbt.settings matches 2 run scoreboard players set #ss_free_min kbt.settings 7
execute unless score #run_floor kbt.settings matches 2 run scoreboard players set #ss_free_max kbt.settings 6
function kbt:savestate/library/search
scoreboard players set #ss_free_min kbt.settings 1
scoreboard players set #ss_free_max kbt.settings 12
