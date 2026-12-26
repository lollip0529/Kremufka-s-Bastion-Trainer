scoreboard players set #mv_playlist kbt.settings 0
scoreboard players set #mv_clock_started kbt.settings 0
scoreboard players set #mpl_loop kbt.settings 0
data modify storage kbt:movement_playlist session.active set value 0b
tag @a remove kbt.mv_playlist
