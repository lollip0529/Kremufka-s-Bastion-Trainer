execute as @a[tag=kbt.cs_creator,scores={kbt.hp=0}] run tag @s add kbt.cs_abort
execute as @a[tag=kbt.cs_creator,scores={kbt.hp=1..}] unless score #cs_job kbt.settings matches 1..2 run function kbt:practice/spawn/custom/create/exit
execute as @a[tag=kbt.cs_creator,tag=kbt.cs_abort,scores={kbt.hp=1..}] run function kbt:practice/spawn/custom/create/exit
execute as @a[tag=kbt.cs_creator,predicate=!kbt:in_nether,scores={kbt.hp=1..}] run function kbt:practice/spawn/custom/create/exit
execute as @a[tag=kbt.cs_creator,scores={kbt.cs_edit=1..4,kbt.hp=1..}] at @s run function kbt:practice/spawn/custom/create/input
scoreboard players set @a kbt.cs_edit 0
scoreboard players enable @a[tag=kbt.cs_creator] kbt.cs_edit
