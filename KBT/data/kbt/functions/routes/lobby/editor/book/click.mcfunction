execute unless score #led_dirty kbt.settings matches 0 run title @s actionbar {"text":"Routes are loading, try again","color":"yellow"}
execute if score #led_dirty kbt.settings matches 0 run function kbt:routes/lobby/editor/book/click_ready
