scoreboard players set #rc_rank_time kbt.settings 0
execute if score @s kbt.mpl_tier matches 1 store result score #rc_rank_time kbt.settings run data get storage kbt:movement_playlists draft.rank_thresholds.iron
execute if score @s kbt.mpl_tier matches 2 store result score #rc_rank_time kbt.settings run data get storage kbt:movement_playlists draft.rank_thresholds.gold
execute if score @s kbt.mpl_tier matches 3 store result score #rc_rank_time kbt.settings run data get storage kbt:movement_playlists draft.rank_thresholds.emerald
execute if score @s kbt.mpl_tier matches 4 store result score #rc_rank_time kbt.settings run data get storage kbt:movement_playlists draft.rank_thresholds.diamond
execute if score @s kbt.mpl_tier matches 5 store result score #rc_rank_time kbt.settings run data get storage kbt:movement_playlists draft.rank_thresholds.netherite
execute if score @s kbt.mpl_tier matches 6 store result score #rc_rank_time kbt.settings run data get storage kbt:movement_playlists draft.rank_thresholds.tas
