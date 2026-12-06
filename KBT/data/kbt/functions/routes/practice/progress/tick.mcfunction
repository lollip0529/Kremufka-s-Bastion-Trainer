execute unless entity @a[tag=kbt.rp_runner,predicate=kbt:in_nether,scores={kbt.hp=1..}] run function kbt:routes/practice/stop
execute if score #rp_active kbt.settings matches 1 as @a[tag=kbt.rp_runner,tag=!kbt.sat_pending,gamemode=!survival,predicate=kbt:in_nether,scores={kbt.hp=1..}] run function kbt:routes/practice/gamemode_unrank
execute if entity @a[tag=kbt.rp_runner,scores={kbt.deaths=1..}] run function kbt:routes/practice/stop
execute if entity @a[tag=kbt.rp_runner,scores={kbt.leaves=1..}] run function kbt:routes/practice/stop
execute if score #rp_active kbt.settings matches 1 run function kbt:routes/timer/tick
execute if score #rp_active kbt.settings matches 1 as @a[tag=kbt.rp_runner,tag=!kbt.sat_pending,scores={kbt.run=1}] at @s run function kbt:practice/movement/check
execute if score #rp_active kbt.settings matches 1 unless entity @a[tag=kbt.rp_runner,tag=kbt.sat_pending] run function kbt:routes/practice/progress/active
