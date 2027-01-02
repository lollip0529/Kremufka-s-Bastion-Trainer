summon minecraft:area_effect_cloud ~ ~ ~ {Duration:2,Radius:0f,Tags:["kbt.rp_position"]}
data modify storage kbt:route_mobs captured set value []
execute as @e[type=minecraft:piglin,tag=bastion_mob,dx=127,dy=127,dz=127] at @s run function kbt:routes/practice/job/capture_entity
execute as @e[type=minecraft:hoglin,tag=bastion_mob,dx=127,dy=127,dz=127] at @s run function kbt:routes/practice/job/capture_entity
execute as @e[type=minecraft:magma_cube,dx=127,dy=127,dz=127] at @s run function kbt:routes/practice/job/capture_entity
execute unless score #rp_items_captured kbt.settings matches 1 run data modify storage kbt:route_items captured set value []
execute unless score #rp_items_captured kbt.settings matches 1 as @e[type=minecraft:item,dx=127,dy=127,dz=127,nbt=!{Item:{tag:{kbtRouteWand:1b}}},nbt=!{Item:{tag:{kbtRouteControl:1}}},nbt=!{Item:{tag:{kbtRouteControl:2}}},nbt=!{Item:{tag:{kbtRouteControl:3}}}] at @s run function kbt:routes/practice/job/capture_entity
kill @e[type=minecraft:area_effect_cloud,tag=kbt.rp_position,limit=1]
