scoreboard players operation #rb_skip kbt.settings = @s kbt.rb_book
scoreboard players remove #rb_skip kbt.settings 101
data modify storage kbt:route_book queue set from storage kbt:route_book choices
execute if score #rb_skip kbt.settings matches 1.. if data storage kbt:route_book queue[0] run function kbt:route_browser/catalog/book/skip
execute if data storage kbt:route_book queue[0] store result score #rb_pick kbt.settings run data get storage kbt:route_book queue[0].id
execute if data storage kbt:route_book queue[0] run function kbt:route_browser/catalog/rows/pick
execute if data storage kbt:route_book queue[0] run scoreboard players set #rb_book_page kbt.settings 0
