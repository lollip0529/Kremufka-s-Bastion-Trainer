execute unless entity @a[distance=..8] run scoreboard players set #led_dirty kbt.settings 1
# The v1.0 lobby has pillars in the original menu slots.
execute if entity @a[distance=..8] if block -996 129 999 minecraft:polished_basalt positioned -997.5 129 1001.5 run function kbt:routes/lobby/editor/active
execute if entity @a[distance=..8] unless block -996 129 999 minecraft:polished_basalt run function kbt:routes/lobby/editor/active
