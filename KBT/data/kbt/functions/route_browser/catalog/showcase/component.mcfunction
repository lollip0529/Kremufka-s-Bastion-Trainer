data modify storage kbt:route_showcase row set value '{"text":" [Showcase]","color":"yellow"}'
execute if data storage kbt:route_showcase input.showcase_json run data modify storage kbt:route_showcase row set from storage kbt:route_showcase input.showcase_json
function kbt:route_browser/catalog/showcase/legacy
