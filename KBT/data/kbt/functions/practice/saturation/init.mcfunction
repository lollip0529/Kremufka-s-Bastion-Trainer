scoreboard objectives add kbt.sat_id dummy
execute unless score #sat_next_id kbt.settings matches 0.. run scoreboard players set #sat_next_id kbt.settings 0
effect clear @a[tag=kbt.sat_pending] minecraft:hunger
gamemode survival @a[tag=kbt.sat_pending,gamemode=adventure,scores={kbt.run=1}]
tag @a remove kbt.sat_pending
tag @a remove kbt.sat_current
execute in minecraft:the_nether run kill @e[type=minecraft:armor_stand,tag=kbt.sat_anchor]
