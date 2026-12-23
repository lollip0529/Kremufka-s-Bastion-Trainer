data modify storage kbt:route_chest compare set from storage kbt:route_chest scan[0].key
execute store success score #rb_different kbt.settings run data modify storage kbt:route_chest compare set from storage kbt:route_favorites key
execute if score #rb_different kbt.settings matches 0 store result score #rb_tag kbt.settings run data get storage kbt:route_chest scan[0].tag
execute if score #rb_edit_tag kbt.settings matches 1 if score #rb_different kbt.settings matches 1 run data modify storage kbt:route_chest kept append from storage kbt:route_chest scan[0]
data remove storage kbt:route_chest scan[0]
execute if score #rb_edit_tag kbt.settings matches 1 if data storage kbt:route_chest scan[0] run function kbt:route_browser/catalog/chest/scan
execute unless score #rb_edit_tag kbt.settings matches 1 if score #rb_tag kbt.settings matches 0 if data storage kbt:route_chest scan[0] run function kbt:route_browser/catalog/chest/scan
