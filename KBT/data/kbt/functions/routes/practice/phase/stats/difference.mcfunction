scoreboard players operation #ph_delta kbt.settings = #ph_display_cs kbt.settings
scoreboard players operation #ph_delta kbt.settings -= #ph_average_cs kbt.settings
scoreboard players operation #ph_display_cs kbt.settings = #ph_delta kbt.settings
scoreboard players set #ph_negative kbt.settings -1
execute if score #ph_delta kbt.settings matches ..-1 run scoreboard players operation #ph_display_cs kbt.settings *= #ph_negative kbt.settings
function kbt:routes/practice/phase/stats/format
