summon minecraft:area_effect_cloud ~ 96 1000 {Tags:["kbt.repair"],Duration:1,Radius:0.0f}
execute as @e[type=minecraft:area_effect_cloud,tag=kbt.repair,limit=1] run function kbt:arena/repair_at
