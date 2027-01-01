# Only replay a bounded roll for the same RNG state, goal and eligible chest.
execute store success score #rank_valid kbt.settings store result score #rank_before kbt.settings run data get storage kbt:ranked_loot replay[0].before 1
execute if score #rank_valid kbt.settings matches 1 store success score #rank_valid kbt.settings store result score #rank_phase kbt.settings run data get storage kbt:ranked_loot replay[0].goal 1
execute if score #rank_valid kbt.settings matches 1 store success score #rank_valid kbt.settings store result score #rank_tries kbt.settings run data get storage kbt:ranked_loot replay[0].tries 1
execute if score #rank_valid kbt.settings matches 1 store success score #rank_valid kbt.settings store result score #rank_chest kbt.settings run data get storage kbt:ranked_loot replay[0].chest 1
execute if score #rank_valid kbt.settings matches 1 if score #rank_tries kbt.settings matches 1..64 if score #rank_before kbt.settings = current bastion.rng if score #rank_phase kbt.settings = #rank_goal kbt.settings run scoreboard players set #rank_resume kbt.settings 1
data remove storage kbt:ranked_loot replay[0]
