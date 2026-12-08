execute unless score @s kbt.rp_hint matches 0..4 run function kbt:routes/practice/preview/highlights/assign
execute if score @s kbt.rp_hint < #rp_highlights kbt.settings run scoreboard players set #rp_hint_visible kbt.settings 0
