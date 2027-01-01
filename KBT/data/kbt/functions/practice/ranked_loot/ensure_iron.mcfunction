scoreboard players set #rank_goal kbt.settings 1
scoreboard players set #rank_resume kbt.settings 0
scoreboard players set #rank_used kbt.settings 0
execute if data storage kbt:ranked_loot replay[0] run function kbt:practice/ranked_loot/read_roll
execute if score #rank_resume kbt.settings matches 1 as @e[type=minecraft:area_effect_cloud,tag=kbt.ranked_chest,tag=!kbt.rl_stable,tag=!kbt.rl_locked,tag=bastion_chest] if score @s kbt.settings = #rank_chest kbt.settings at @s positioned ~ ~1 ~ run function kbt:practice/ranked_loot/start_iron
execute if score #rank_used kbt.settings matches 0 run scoreboard players set #rank_resume kbt.settings 0
execute if score #rank_used kbt.settings matches 0 as @e[type=minecraft:area_effect_cloud,tag=kbt.ranked_chest,tag=!kbt.rl_stable,tag=!kbt.rl_locked,sort=random,limit=1] at @s positioned ~ ~1 ~ run function kbt:practice/ranked_loot/start_iron
execute if score total_iron kbt.settings matches ..26 if entity @e[type=minecraft:area_effect_cloud,tag=kbt.ranked_chest,tag=!kbt.rl_stable,tag=!kbt.rl_locked] run function kbt:practice/ranked_loot/ensure_iron
