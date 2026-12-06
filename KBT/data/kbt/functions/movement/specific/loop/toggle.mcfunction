execute if score #rp_active kbt.settings matches 1 unless score #rp_job kbt.settings matches 1.. if entity @s[tag=kbt.sj_practice,tag=kbt.rp_runner] run function kbt:movement/specific/loop/change
execute unless entity @s[tag=kbt.sj_practice,tag=kbt.rp_runner] run tellraw @s {"text":"Start a jump in Specific Jump Practice to use Loop","color":"gray"}
scoreboard players enable @s kbt.rp_action
