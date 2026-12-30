execute if score @s kbt.rb_book matches 1 run function kbt:routes/practice/start_selected_player
execute if score @s kbt.rb_book matches 2 if data storage kbt:route_browser selected run data modify storage kbt:route_favorites input set from storage kbt:route_browser selected
execute if score @s kbt.rb_book matches 2 if data storage kbt:route_browser selected run function kbt:route_browser/catalog/favorites/toggle_valid
execute if score @s kbt.rb_book matches 3 if data storage kbt:route_browser selected run function kbt:route_browser/catalog/chest/tag
execute if score @s kbt.rb_book matches 3 run scoreboard players set #rb_redraw kbt.settings 1
execute if score @s kbt.rb_book matches 4 store success score #rb_source kbt.settings if score #rb_source kbt.settings matches 0
execute if score @s kbt.rb_book matches 5 store success score #rb_fav_filter kbt.settings if score #rb_fav_filter kbt.settings matches 0
execute if score @s kbt.rb_book matches 4..5 run scoreboard players set #rb_dirty kbt.settings 1
execute if score @s kbt.rb_book matches 4..5 run scoreboard players set #rb_book_page kbt.settings 1
execute if score @s kbt.rb_book matches 101..200 run function kbt:route_browser/catalog/book/pick
playsound minecraft:item.book.page_turn master @s ~ ~ ~ 0.5 1
