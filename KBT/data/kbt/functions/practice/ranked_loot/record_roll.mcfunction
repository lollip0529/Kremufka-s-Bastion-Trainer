scoreboard players set #rank_used kbt.settings 1
data modify storage kbt:share arena.rerolls append value {}
execute store result storage kbt:share arena.rerolls[-1].before int 1 run scoreboard players get current bastion.rng
execute store result storage kbt:share arena.rerolls[-1].chest int 1 run scoreboard players get @s kbt.settings
execute store result storage kbt:share arena.rerolls[-1].goal int 1 run scoreboard players get #rank_goal kbt.settings
# Roll the final seed normally so the loot table and minimum checks still apply.
execute if score #rank_resume kbt.settings matches 1 run scoreboard players operation reroll_tries kbt.settings = #rank_tries kbt.settings
execute if score #rank_resume kbt.settings matches 1 run scoreboard players remove reroll_tries kbt.settings 1
execute if score #rank_resume kbt.settings matches 1 run scoreboard players operation current bastion.rng += reroll_tries kbt.settings
