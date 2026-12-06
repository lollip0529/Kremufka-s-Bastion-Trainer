execute as @e[type=minecraft:area_effect_cloud,tag=kbt.rl_other,tag=!kbt.rl_locked,sort=random,limit=1] at @s positioned ~ ~1 ~ run function kbt:practice/ranked_loot/start_obsidian
execute if score total_obsidian kbt.settings matches ..4 if entity @e[type=minecraft:area_effect_cloud,tag=kbt.rl_other,tag=!kbt.rl_locked] run function kbt:practice/ranked_loot/ensure_obsidian
