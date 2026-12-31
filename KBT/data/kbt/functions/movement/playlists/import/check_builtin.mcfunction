scoreboard players operation #rc_target kbt.settings = #mpl_import_id kbt.settings
scoreboard players set #rc_catalog_op kbt.settings 0
function kbt:routes/creator/catalog/scan_begin
execute if score #mpl_import_id kbt.settings matches 1000001..1999999 if data storage kbt:route_runtime found{source:0,mode:"movement",ready:1b} if data storage kbt:route_runtime found.layout{mode:"builtin",schema:1} run scoreboard players set #mpl_import_record kbt.settings 1
execute if score #mpl_import_id kbt.settings matches 1..90000 if data storage kbt:route_runtime found{source:0,promoted:1b,mode:"movement",ready:1b} if data storage kbt:route_runtime found.layout{mode:"builtin",schema:1} run scoreboard players set #mpl_import_record kbt.settings 1
execute if score #mpl_import_id kbt.settings matches 1..90000 if data storage kbt:route_runtime found{source:0,promoted:1b,mode:"movement",ready:1b} if data storage kbt:route_runtime found.layout{mode:"snapshot",schema:1,bank:0} run scoreboard players set #mpl_import_record kbt.settings 1
execute if score #mpl_import_id kbt.settings matches 1..90000 if data storage kbt:route_runtime found{source:0,promoted:1b,mode:"movement",ready:1b} if data storage kbt:route_runtime found.layout{mode:"snapshot",schema:1,bank:1} run scoreboard players set #mpl_import_record kbt.settings 1
execute if score #mpl_import_record kbt.settings matches 1 run data modify storage kbt:playlist_import current set from storage kbt:route_runtime found
