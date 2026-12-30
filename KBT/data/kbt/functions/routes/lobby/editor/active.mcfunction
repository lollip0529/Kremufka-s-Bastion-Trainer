execute store result score #led_rev kbt.settings run data get storage kbt:routes meta.revision
execute unless score #led_seen_rev kbt.settings = #led_rev kbt.settings run scoreboard players set #led_dirty kbt.settings 1
execute unless block -996 129 999 minecraft:chest run scoreboard players set #led_dirty kbt.settings 1
execute unless block -996 129 1003 minecraft:lectern[has_book=true] run scoreboard players set #led_dirty kbt.settings 1
scoreboard players enable @a[distance=..8] kbt.led_book
execute as @a[distance=..8,scores={kbt.led_book=1..}] at @s run function kbt:routes/lobby/editor/book/click
scoreboard players set @a[scores={kbt.led_book=1..}] kbt.led_book 0
execute if score #led_dirty kbt.settings matches 0 as @p[distance=..8] run function kbt:routes/lobby/editor/chest/check
execute if score #led_dirty kbt.settings matches 1 unless score #rp_job kbt.settings matches 1.. unless score #ki_busy kbt.settings matches 1 if block -1004 254 1003 minecraft:air if block -1004 255 1003 minecraft:air run function kbt:routes/lobby/editor/prepare
