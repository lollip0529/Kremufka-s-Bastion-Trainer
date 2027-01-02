scoreboard players remove @a[scores={kbt.el_prompt=1..}] kbt.el_prompt 1
execute as @a[scores={kbt.loadout=1..}] run function kbt:loadout/dispatch
execute if score #kbt_tick20 kbt.settings matches 0 run scoreboard players enable @a kbt.loadout
execute if score #kbt_tick20 kbt.settings matches 0 in minecraft:the_nether positioned 20.2 130 32.65 if entity @a[distance=..32] run function kbt:loadout/button/maintain
execute if score #kbt_tick20 kbt.settings matches 0 in minecraft:the_nether positioned -999.5 129.5 1004.65 if entity @a[distance=..32] run function kbt:loadout/button/maintain
execute if score #kbt_tick20 kbt.settings matches 0 in minecraft:the_nether positioned 1000.5 129.5 -996.35 if entity @a[distance=..32] run function kbt:loadout/button/maintain
execute as @a[scores={kbt.el_edit=1,kbt.el_menu=1..2}] run function kbt:loadout/editor/dispatch
execute if score #kbt_tick20 kbt.settings matches 0 run scoreboard players enable @a[scores={kbt.el_edit=1}] kbt.el_menu
