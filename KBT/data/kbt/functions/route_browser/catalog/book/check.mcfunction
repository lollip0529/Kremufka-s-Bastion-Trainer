execute if block ~ ~ ~ minecraft:air run setblock ~ ~ ~ minecraft:lectern[facing=east,has_book=true]
execute if block ~ ~ ~ minecraft:lectern[has_book=false] run setblock ~ ~ ~ minecraft:lectern[facing=east,has_book=true]
execute if block ~ ~ ~ minecraft:lectern run function kbt:route_browser/catalog/book/render
