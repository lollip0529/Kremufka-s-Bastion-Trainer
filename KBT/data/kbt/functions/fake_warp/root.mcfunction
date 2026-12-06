execute store result score #fw_gx kbt.settings run data get entity @e[tag=kbt.fw_goal,limit=1] Pos[0]
execute store result score #fw_gy kbt.settings run data get entity @e[tag=kbt.fw_goal,limit=1] Pos[1]
execute store result score #fw_gz kbt.settings run data get entity @e[tag=kbt.fw_goal,limit=1] Pos[2]
scoreboard players set #fw_serial kbt.settings 0
scoreboard players set #fw_parent kbt.settings -1
scoreboard players set #fw_cost kbt.settings 0
function kbt:fake_warp/new_node
scoreboard players set #fw_expanded kbt.settings 0
scoreboard players set #fw_state kbt.settings 2
