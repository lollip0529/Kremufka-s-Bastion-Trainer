data modify storage kbt:fake_warp current.pos set from entity @s Pos
data modify storage kbt:fake_warp results append from storage kbt:fake_warp current
function kbt:fake_warp/save_anchor
tag @s remove kbt.fw_current
scoreboard players add #fw_done kbt.settings 1
scoreboard players set #fw_state kbt.settings 0
