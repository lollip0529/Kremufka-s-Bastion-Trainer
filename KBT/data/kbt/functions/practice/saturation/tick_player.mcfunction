execute unless entity @s[gamemode=adventure,predicate=kbt:in_nether,scores={kbt.hp=1..,kbt.run=1}] run function kbt:practice/saturation/cancel
execute if entity @s[tag=kbt.sat_pending] unless data entity @s ActiveEffects[{Id:23b}] run function kbt:practice/saturation/wait
