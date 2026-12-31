data modify storage kbt:route_showcase input set from storage kbt:route_browser selected
function kbt:route_browser/catalog/showcase/component
execute unless data storage kbt:route_showcase input.showcase_json unless data storage kbt:route_showcase input.showcase run data remove storage kbt:route_showcase row
