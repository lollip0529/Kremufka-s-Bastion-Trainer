# The prepared world has a netherrack exterior in slots 7..12. Every slot can store any save.
scoreboard players set #ss_free_min kbt.settings 1
scoreboard players set #ss_free_max kbt.settings 6
execute if score #run_floor kbt.settings matches 2 run scoreboard players set #ss_free_min kbt.settings 7
execute if score #run_floor kbt.settings matches 2 run scoreboard players set #ss_free_max kbt.settings 12
function kbt:savestate/library/search
