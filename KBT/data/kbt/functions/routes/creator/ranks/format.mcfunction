scoreboard players set #rc_rank_100 kbt.settings 100
scoreboard players operation #rc_rank_sec kbt.settings = #rc_rank_time kbt.settings
scoreboard players operation #rc_rank_sec kbt.settings /= #rc_rank_100 kbt.settings
scoreboard players operation #rc_rank_cs kbt.settings = #rc_rank_time kbt.settings
scoreboard players operation #rc_rank_cs kbt.settings %= #rc_rank_100 kbt.settings
data modify storage kbt:rank_editor formatted set value {seconds:0,centis:0,pad:""}
execute store result storage kbt:rank_editor formatted.seconds int 1 run scoreboard players get #rc_rank_sec kbt.settings
execute store result storage kbt:rank_editor formatted.centis int 1 run scoreboard players get #rc_rank_cs kbt.settings
execute if score #rc_rank_cs kbt.settings matches ..9 run data modify storage kbt:rank_editor formatted.pad set value "0"
