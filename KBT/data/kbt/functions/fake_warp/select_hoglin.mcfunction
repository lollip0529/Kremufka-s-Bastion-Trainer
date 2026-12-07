data modify storage kbt:fake_warp current.hog set value 1b
scoreboard players set #fw_mob_kind kbt.settings 2
scoreboard players set #fw_step_card kbt.settings 34
scoreboard players set #fw_step_diag kbt.settings 48
scoreboard players set #fw_charge kbt.settings 380
scoreboard players set #fw_age kbt.settings 0
execute store result score #fw_age kbt.settings run data get entity @s Age
execute if score #fw_age kbt.settings matches ..-1 run scoreboard players set #fw_mob_kind kbt.settings 1
execute if score #fw_age kbt.settings matches ..-1 run scoreboard players set #fw_step_card kbt.settings 16
execute if score #fw_age kbt.settings matches ..-1 run scoreboard players set #fw_step_diag kbt.settings 22
execute if score #fw_age kbt.settings matches ..-1 run scoreboard players set #fw_charge kbt.settings 300
