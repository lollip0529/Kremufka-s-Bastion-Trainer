data modify storage kbt:movement_playlist session.active set value 1b
data modify storage kbt:movement_playlist session.completed set value 0
data modify storage kbt:movement_playlist session.remaining set value []
scoreboard players set #mv_playlist kbt.settings 1
scoreboard players set #mpl_loop kbt.settings 1
scoreboard players set #mv_total kbt.settings 0
scoreboard players set #mv_clock_started kbt.settings 0
scoreboard players set #mv_pb_eligible kbt.settings 1
tag @s add kbt.mv_playlist
tag @s add kbt.mv_context
tag @s add kbt.rp_context
