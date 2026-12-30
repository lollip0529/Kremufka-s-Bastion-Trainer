execute unless block ~ ~ ~ minecraft:lectern[has_book=true] run scoreboard players set #rb_book_redraw kbt.settings 1
scoreboard players enable @a[distance=..8] kbt.rb_book
execute as @a[distance=..8,scores={kbt.rb_book=1..}] at @s run function kbt:route_browser/catalog/book/click
scoreboard players set @a[scores={kbt.rb_book=1..}] kbt.rb_book 0
execute if score #rb_book_redraw kbt.settings matches 1 if score #rb_building kbt.settings matches 0 if score #rb_dirty kbt.settings matches 0 unless score #rp_job kbt.settings matches 1.. if block -1004 254 1003 minecraft:air if block -1004 255 1003 minecraft:air run function kbt:route_browser/catalog/book/check
