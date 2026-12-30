execute unless entity @a[distance=..8] run scoreboard players set #led_dirty kbt.settings 1
execute if entity @a[distance=..8] run function kbt:routes/lobby/editor/active
