tag @s remove kbt.fw_pending
tag @s add kbt.fw_current
scoreboard players operation #fw_remaining kbt.settings = #fw_duration kbt.settings
scoreboard players set #fw_fails kbt.settings 0
scoreboard players set #fw_mob_kind kbt.settings 0
scoreboard players set #fw_step_card kbt.settings 12
scoreboard players set #fw_step_diag kbt.settings 16
scoreboard players set #fw_charge kbt.settings 300
data modify storage kbt:fake_warp current set value {origin:[],pos:[]}
data modify storage kbt:fake_warp current.origin set from entity @s Pos
execute if entity @s[type=minecraft:hoglin] run function kbt:fake_warp/select_hoglin
scoreboard players set #fw_state kbt.settings 1
