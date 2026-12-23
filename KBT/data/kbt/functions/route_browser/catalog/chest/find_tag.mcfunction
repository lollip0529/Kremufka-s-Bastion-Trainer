scoreboard players set #rb_tag kbt.settings 0
data modify storage kbt:route_chest scan set from storage kbt:route_chest tags
execute if data storage kbt:route_chest scan[0] run function kbt:route_browser/catalog/chest/scan
