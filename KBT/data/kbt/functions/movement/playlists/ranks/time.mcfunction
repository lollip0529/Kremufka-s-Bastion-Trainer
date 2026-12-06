scoreboard players operation #rc_rank_time kbt.settings = @s kbt.mpl_time
scoreboard players set @s kbt.mpl_time -1
scoreboard players set #rc_rank_valid kbt.settings 1
execute unless score @s kbt.mpl_tier matches 1..6 run scoreboard players set #rc_rank_valid kbt.settings 0
execute unless score #rc_rank_time kbt.settings matches 0..8640000 run scoreboard players set #rc_rank_valid kbt.settings 0
data modify storage kbt:rank_editor proposed set value {}
execute if data storage kbt:movement_playlists draft.rank_thresholds run data modify storage kbt:rank_editor proposed set from storage kbt:movement_playlists draft.rank_thresholds
execute if score @s kbt.mpl_tier matches 1 store result storage kbt:rank_editor proposed.iron int 1 run scoreboard players get #rc_rank_time kbt.settings
execute if score @s kbt.mpl_tier matches 2 store result storage kbt:rank_editor proposed.gold int 1 run scoreboard players get #rc_rank_time kbt.settings
execute if score @s kbt.mpl_tier matches 3 store result storage kbt:rank_editor proposed.emerald int 1 run scoreboard players get #rc_rank_time kbt.settings
execute if score @s kbt.mpl_tier matches 4 store result storage kbt:rank_editor proposed.diamond int 1 run scoreboard players get #rc_rank_time kbt.settings
execute if score @s kbt.mpl_tier matches 5 store result storage kbt:rank_editor proposed.netherite int 1 run scoreboard players get #rc_rank_time kbt.settings
execute if score @s kbt.mpl_tier matches 6 store result storage kbt:rank_editor proposed.tas int 1 run scoreboard players get #rc_rank_time kbt.settings
function kbt:movement/playlists/ranks/validate
execute if score #rc_rank_valid kbt.settings matches 1 run function kbt:movement/playlists/ranks/commit
execute unless score #rc_rank_valid kbt.settings matches 1 run tellraw @s {"text":"Choose a tier and enter 0 to clear or 1-8640000 hundredths. Each higher tier must have a strictly faster time than the lower configured tiers.","color":"red"}
function kbt:movement/playlists/ranks/menu
