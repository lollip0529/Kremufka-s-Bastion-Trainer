scoreboard players set #ph_6000 kbt.settings 6000
scoreboard players set #ph_100 kbt.settings 100
scoreboard players set #ph_10 kbt.settings 10
scoreboard players operation #ph_minutes kbt.settings = #ph_display_cs kbt.settings
scoreboard players operation #ph_minutes kbt.settings /= #ph_6000 kbt.settings
scoreboard players operation #ph_seconds kbt.settings = #ph_display_cs kbt.settings
scoreboard players operation #ph_seconds kbt.settings %= #ph_6000 kbt.settings
scoreboard players operation #ph_seconds kbt.settings /= #ph_100 kbt.settings
scoreboard players operation #ph_millis kbt.settings = #ph_display_cs kbt.settings
scoreboard players operation #ph_millis kbt.settings %= #ph_100 kbt.settings
scoreboard players operation #ph_millis kbt.settings *= #ph_10 kbt.settings
execute store result storage kbt:phase_stats formatted.minutes int 1 run scoreboard players get #ph_minutes kbt.settings
execute store result storage kbt:phase_stats formatted.seconds int 1 run scoreboard players get #ph_seconds kbt.settings
execute store result storage kbt:phase_stats formatted.millis int 1 run scoreboard players get #ph_millis kbt.settings
data modify storage kbt:phase_stats formatted.pad_min set value ""
data modify storage kbt:phase_stats formatted.pad_sec set value ""
data modify storage kbt:phase_stats formatted.pad_ms set value ""
execute if score #ph_minutes kbt.settings matches ..9 run data modify storage kbt:phase_stats formatted.pad_min set value "0"
execute if score #ph_seconds kbt.settings matches ..9 run data modify storage kbt:phase_stats formatted.pad_sec set value "0"
execute if score #ph_millis kbt.settings matches ..99 run data modify storage kbt:phase_stats formatted.pad_ms set value "0"
execute if score #ph_millis kbt.settings matches ..9 run data modify storage kbt:phase_stats formatted.pad_ms set value "00"
