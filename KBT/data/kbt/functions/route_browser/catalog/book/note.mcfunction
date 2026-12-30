data modify block -1004 255 1003 Text1 set value '{"nbt":"notes[0]","storage":"kbt:route_book"}'
data modify storage kbt:route_book pages append from block -1004 255 1003 Text1
data remove storage kbt:route_book notes[0]
execute if data storage kbt:route_book notes[0] run function kbt:route_browser/catalog/book/note
