
scoreboard players set #rc_rank_enabled kbt.settings 1
execute if data storage kbt:movement_playlists draft.rank_thresholds{enabled:1b} run scoreboard players set #rc_rank_enabled kbt.settings 0
execute store result storage kbt:movement_playlists draft.rank_thresholds.enabled byte 1 run scoreboard players get #rc_rank_enabled kbt.settings

function kbt:movement/playlists/ranks/menu
