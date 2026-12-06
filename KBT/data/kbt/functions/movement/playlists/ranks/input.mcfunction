scoreboard players operation #rc_rank_action kbt.settings = @s kbt.mpl_rank
scoreboard players set @s kbt.mpl_rank 0
execute if score #rc_rank_action kbt.settings matches 1 run function kbt:movement/playlists/ranks/toggle
execute if score #rc_rank_action kbt.settings matches 2..7 run function kbt:movement/playlists/ranks/select
execute if score #rc_rank_action kbt.settings matches 8 run scoreboard players set @s kbt.mpl_tier 0
execute if score #rc_rank_action kbt.settings matches 8 run function kbt:movement/playlists/ui/render
execute if score #rc_rank_action kbt.settings matches 10..13 if score @s kbt.mpl_tier matches 1..6 run function kbt:movement/playlists/ranks/adjust
