tag @s remove kbt.fw_pending
tag @s add kbt.fw_current
scoreboard players operation #fw_remaining kbt.settings = #fw_duration kbt.settings
data modify storage kbt:fake_warp current set value {origin:[],pos:[]}
data modify storage kbt:fake_warp current.origin set from entity @s Pos
scoreboard players set #fw_state kbt.settings 1
