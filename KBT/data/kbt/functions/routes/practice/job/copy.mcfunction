scoreboard players operation #rp_dispatch kbt.settings = #rp_tile kbt.settings
execute if score #rp_dispatch kbt.settings matches 0 run scoreboard players set #rp_indexed_tiles kbt.settings 0
execute if score #rp_dispatch kbt.settings matches 0 run scoreboard players set #rp_v1_scan kbt.settings 0
execute if score #rp_dispatch kbt.settings matches 0 if score #rp_job kbt.settings matches 2 if score #rp_v1_row kbt.settings matches 1 if data storage kbt:routes {v1_chests:1b} if data storage kbt:route_practice job_record{source:0,promoted:1b,layout:{mode:"snapshot",schema:1,bank:0,snapshot_z:201536.0d}} run scoreboard players set #rp_v1_scan kbt.settings 1
scoreboard players set #rp_copy kbt.settings 0
scoreboard players set #rp_tile_cost kbt.settings 32768
scoreboard players set #rp_same kbt.settings 0
execute if score #rp_job kbt.settings matches 1 run function kbt:routes/practice/job/save_dispatch
execute if score #rp_job kbt.settings matches 2 unless data storage kbt:route_practice job_record.layout{mode:"builtin"} run function kbt:routes/practice/job/load_dispatch
execute if score #rp_job kbt.settings matches 2 if data storage kbt:route_practice job_record.layout{mode:"builtin"} run function kbt:routes/builtin/load_tile
execute if score #rp_v1_scan kbt.settings matches 1 if score #rp_copy kbt.settings matches 1 if score #rp_indexed_tiles kbt.settings = #rp_dispatch kbt.settings unless entity @a[gamemode=!spectator] run scoreboard players add #rp_indexed_tiles kbt.settings 1
execute if score #rp_copy kbt.settings matches 1 run scoreboard players add #rp_tile kbt.settings 1
execute if score #rp_copy kbt.settings matches 1 run scoreboard players set #rp_retry kbt.settings 0
execute unless score #rp_copy kbt.settings matches 1 run scoreboard players add #rp_retry kbt.settings 1
execute if score #rp_retry kbt.settings matches 100.. run function kbt:routes/practice/job/abort
execute if score #rp_job kbt.settings matches 1.. if score #rp_tile kbt.settings matches 64 as @a[tag=kbt.rp_owner,limit=1] at @s run function kbt:routes/practice/job/finish_copy
