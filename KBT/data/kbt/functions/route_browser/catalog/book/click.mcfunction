scoreboard players set #rb_book_ok kbt.settings 0
execute if score #rb_building kbt.settings matches 0 if score #rb_dirty kbt.settings matches 0 unless score #rp_job kbt.settings matches 1.. run scoreboard players set #rb_book_ok kbt.settings 1
execute if score #rb_book_ok kbt.settings matches 0 run title @s actionbar {"text":"Routes are loading, try again","color":"yellow"}
execute if score #rb_book_ok kbt.settings matches 1 run function kbt:route_browser/catalog/book/click_ready
