execute if data storage kbt:share payload{v:1,kind:"movement_playlist"} run function kbt:movement/playlists/import/request
execute unless data storage kbt:share payload{v:1,kind:"movement_playlist"} run function kbt:share/import/check_route
