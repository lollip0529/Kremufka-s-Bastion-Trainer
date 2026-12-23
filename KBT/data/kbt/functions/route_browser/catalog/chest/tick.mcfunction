execute if block ~ ~ ~ minecraft:air run scoreboard players set #rb_redraw kbt.settings 1
execute if block ~ ~ ~ minecraft:air run setblock ~ ~ ~ minecraft:chest[facing=east]{CustomName:'{"text":"Practice Routes"}'} keep
execute if block ~ ~ ~ minecraft:chest[type=single] if block -1004 254 1003 minecraft:air if block -1004 255 1003 minecraft:air if data block ~ ~ ~ {CustomName:'{"text":"Practice Routes"}'} if score #rb_building kbt.settings matches 0 if score #rb_dirty kbt.settings matches 0 unless score #rp_job kbt.settings matches 1.. run function kbt:route_browser/catalog/chest/check
