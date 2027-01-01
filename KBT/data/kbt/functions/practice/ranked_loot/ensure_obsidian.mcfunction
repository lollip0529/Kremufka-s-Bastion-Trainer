scoreboard players set #rank_goal kbt.settings 0
scoreboard players set #rank_resume kbt.settings 0
scoreboard players set #rank_used kbt.settings 0
execute if data storage kbt:ranked_loot replay[0] run function kbt:practice/ranked_loot/read_roll
execute if score #rank_resume kbt.settings matches 1 as @e[type=minecraft:area_effect_cloud,tag=kbt.rl_other,tag=!kbt.rl_locked,tag=bastion_chest] if score @s kbt.settings = #rank_chest kbt.settings at @s positioned ~ ~1 ~ run function kbt:practice/ranked_loot/start_obsidian
execute if score #rank_used kbt.settings matches 0 run scoreboard players set #rank_resume kbt.settings 0
execute if score #rank_used kbt.settings matches 0 as @e[type=minecraft:area_effect_cloud,tag=kbt.rl_other,tag=!kbt.rl_locked,sort=random,limit=1] at @s positioned ~ ~1 ~ run function kbt:practice/ranked_loot/start_obsidian
execute if score total_obsidian kbt.settings matches ..4 if entity @e[type=minecraft:area_effect_cloud,tag=kbt.rl_other,tag=!kbt.rl_locked] run function kbt:practice/ranked_loot/ensure_obsidian
