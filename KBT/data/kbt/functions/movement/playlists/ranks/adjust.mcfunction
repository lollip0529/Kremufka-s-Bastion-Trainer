function kbt:movement/playlists/ranks/read_selected
execute if score #rc_rank_action kbt.settings matches 10 run scoreboard players remove #rc_rank_time kbt.settings 100
execute if score #rc_rank_action kbt.settings matches 11 run scoreboard players remove #rc_rank_time kbt.settings 5
execute if score #rc_rank_action kbt.settings matches 12 run scoreboard players add #rc_rank_time kbt.settings 5
execute if score #rc_rank_action kbt.settings matches 13 run scoreboard players add #rc_rank_time kbt.settings 100
execute if score #rc_rank_time kbt.settings matches ..0 run scoreboard players set #rc_rank_time kbt.settings 0
scoreboard players operation @s kbt.mpl_time = #rc_rank_time kbt.settings
function kbt:movement/playlists/ranks/time
