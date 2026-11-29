execute if score #rp_job kbt.settings matches 1.. run tellraw @s {"text":"Wait for layout copying to finish before checking the layout","color":"yellow"}
execute if score #rc_generating kbt.settings matches 1 run tellraw @s {"text":"Wait for bastion generation to finish","color":"yellow"}
execute if score @s kbt.creator matches 1 unless score #rp_job kbt.settings matches 1.. unless score #rc_generating kbt.settings matches 1 if entity @s[predicate=kbt:in_nether,scores={kbt.hp=1..}] in minecraft:the_nether run function kbt:routes/creator/layout_check/start
