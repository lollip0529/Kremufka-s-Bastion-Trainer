function kbt:routes/creator/history/push
scoreboard players set #rc_rank_enabled kbt.settings 1
execute if data storage kbt:routes draft.rank_thresholds{enabled:1b} run scoreboard players set #rc_rank_enabled kbt.settings 0
execute store result storage kbt:routes draft.rank_thresholds.enabled byte 1 run scoreboard players get #rc_rank_enabled kbt.settings
data modify storage kbt:routes draft.ready set value 0b
function kbt:routes/creator/ranks/menu
