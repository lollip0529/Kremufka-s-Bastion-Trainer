data modify storage kbt:route_book mark set value {id:0,name:"",bullet:'{"text":"- ","color":"dark_gray"}'}
data modify storage kbt:route_book mark.id set from storage kbt:route_book queue[0].id
data modify storage kbt:route_book mark.name set from storage kbt:route_book queue[0].name
data modify storage kbt:route_book mark.difficulty set from storage kbt:route_book queue[0].difficulty
execute if data storage kbt:route_book mark{difficulty:1} run data modify storage kbt:route_book mark.bullet set value '{"text":"- ","color":"dark_green"}'
execute if data storage kbt:route_book mark{difficulty:2} run data modify storage kbt:route_book mark.bullet set value '{"text":"- ","color":"gold"}'
execute if data storage kbt:route_book mark{difficulty:3} run data modify storage kbt:route_book mark.bullet set value '{"text":"- ","color":"dark_red"}'
execute store result score #rb_id kbt.settings run data get storage kbt:route_book mark.id
execute if score #rb_id kbt.settings = #rb_selected_id kbt.settings run data modify storage kbt:route_book mark.bullet set value '{"text":"> ","color":"dark_aqua","bold":true}'
data modify storage kbt:route_book choices append from storage kbt:route_book mark
data remove storage kbt:route_book queue[0]
scoreboard players remove #rb_book_budget kbt.settings 1
execute if score #rb_book_budget kbt.settings matches 1.. if data storage kbt:route_book queue[0] run function kbt:route_browser/catalog/book/mark
