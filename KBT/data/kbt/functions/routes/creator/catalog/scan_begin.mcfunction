data remove storage kbt:route_runtime found
scoreboard players set #rc_protected kbt.settings 0
scoreboard players set #rc_scan_size kbt.settings -1
execute if score #rc_catalog_op kbt.settings matches 0 store result score #rc_scan_size kbt.settings run execute if data storage kbt:routes records[]
execute if score #rc_scan_size kbt.settings matches 1..128 run function kbt:routes/creator/catalog/read
execute unless score #rc_scan_size kbt.settings matches 0..128 run function kbt:routes/creator/catalog/scan_all
