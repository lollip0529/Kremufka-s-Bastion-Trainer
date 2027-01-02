function kbt:practice/loading/resume
data remove storage kbt:general_practice loading
scoreboard players set #gp_loading kbt.settings 2
scoreboard players set #gp_generation kbt.settings 1
execute if score #piglins kbt.settings matches 1 run scoreboard players set #gp_piglins_off kbt.settings 1
scoreboard players operation current bastion.rng = #gp_next_rng kbt.settings
scoreboard players set #gp_slice kbt.settings 2
execute unless score #arena_pad kbt.settings matches 1..2 positioned 1000 0 1000 run function kbt:arena/generate/place
execute if score #arena_pad kbt.settings matches 1 positioned 2024 0 1000 run function kbt:arena/generate/place
execute if score #arena_pad kbt.settings matches 2 positioned 1512 0 1000 run function kbt:arena/generate/place
function kbt:arena/clear_ground_items
function kbt:practice/loading/generated
