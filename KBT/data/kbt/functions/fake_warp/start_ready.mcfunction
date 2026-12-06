scoreboard players set #fw_active kbt.settings 1
scoreboard players set #fw_state kbt.settings 0
scoreboard players set #fw_clock kbt.settings 0
scoreboard players set #fw_done kbt.settings 0
scoreboard players set #fw_total kbt.settings 0
scoreboard players set #fw_duration kbt.settings 600
execute if score #fw_mode kbt.settings matches 2 run scoreboard players set #fw_duration kbt.settings 1200
execute if score #fw_mode kbt.settings matches 3 run scoreboard players set #fw_duration kbt.settings 2400
scoreboard players set #fw_rng kbt.settings 1
execute if data storage kbt:general_practice scenario.seed store result score #fw_rng kbt.settings run data get storage kbt:general_practice scenario.seed
execute if score #fw_context kbt.settings matches 1 store result score #fw_rng kbt.settings run data get storage kbt:route_warp key.route_id
execute if score #fw_context kbt.settings matches 1 if data storage kbt:route_practice route.recipe.seed store result score #fw_rng kbt.settings run data get storage kbt:route_practice route.recipe.seed
scoreboard players set #fw_mod kbt.settings 65536
scoreboard players set #fw_mul kbt.settings 25173
scoreboard players set #fw_add kbt.settings 13849
scoreboard players set #fw_neg kbt.settings -1
scoreboard players set #fw_ten kbt.settings 10
scoreboard players operation #fw_rng kbt.settings %= #fw_mod kbt.settings
execute if score #fw_rng kbt.settings matches ..-1 run scoreboard players operation #fw_rng kbt.settings += #fw_mod kbt.settings
data modify storage kbt:fake_warp results set value []
execute as @e[type=minecraft:piglin,tag=bastion_mob,x=936,y=128,z=936,dx=127,dy=127,dz=127] run function kbt:fake_warp/freeze
summon minecraft:armor_stand 1000 200 1000 {Tags:["kbt.fw_helper","kbt.fw_goal"],Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b}
summon minecraft:armor_stand 1000 200 1000 {Tags:["kbt.fw_helper","kbt.fw_cursor"],Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b}
execute if score #fw_total kbt.settings matches 0 run function kbt:fake_warp/finish
execute if score #fw_active kbt.settings matches 1 run schedule function kbt:fake_warp/tick 1t replace
