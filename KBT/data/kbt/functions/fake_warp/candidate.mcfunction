scoreboard players set #fw_candidate kbt.settings 1
execute if entity @e[tag=kbt.fw_node,distance=..0.05,limit=1] as @e[tag=kbt.fw_open,distance=..0.05,limit=1] if score @s kbt.fw_g > #fw_cost kbt.settings run function kbt:fake_warp/improve
execute unless entity @e[tag=kbt.fw_node,distance=..0.05,limit=1] positioned ~ ~ ~ if entity @e[tag=kbt.fw_goal,x=936,y=129,z=936,dx=127,dy=124,dz=127,limit=1] run function kbt:fake_warp/candidate_bounds
