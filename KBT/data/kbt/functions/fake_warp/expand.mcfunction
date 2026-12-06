tag @s remove kbt.fw_open
tag @s add kbt.fw_closed
scoreboard players add #fw_expanded kbt.settings 1
scoreboard players operation #fw_parent kbt.settings = @s kbt.fw_id
scoreboard players operation #fw_cost kbt.settings = @s kbt.fw_g
scoreboard players add #fw_cost kbt.settings 10
execute store result score #fw_node_x kbt.settings run data get entity @s Pos[0]
execute store result score #fw_node_y kbt.settings run data get entity @s Pos[1]
execute store result score #fw_node_z kbt.settings run data get entity @s Pos[2]
execute if score #fw_node_x kbt.settings = #fw_gx kbt.settings if score #fw_node_y kbt.settings = #fw_gy kbt.settings if score #fw_node_z kbt.settings = #fw_gz kbt.settings run function kbt:fake_warp/solve
scoreboard players set #fw_can_up kbt.settings 0
execute if block ~ ~2 ~ #kbt:fake_warp/passable run scoreboard players set #fw_can_up kbt.settings 1
execute if score #fw_state kbt.settings matches 2 positioned ~1 ~ ~ run function kbt:fake_warp/neighbor
execute if score #fw_state kbt.settings matches 2 positioned ~-1 ~ ~ run function kbt:fake_warp/neighbor
execute if score #fw_state kbt.settings matches 2 positioned ~ ~ ~1 run function kbt:fake_warp/neighbor
execute if score #fw_state kbt.settings matches 2 positioned ~ ~ ~-1 run function kbt:fake_warp/neighbor
