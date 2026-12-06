tellraw @s {"text":"Ranks: Coal > Iron > Gold > Emerald > Diamond > Netherite > TAS. Your rank uses the last 10 completed final-phase times (all available if fewer), including practice of that phase alone. Each threshold is a maximum average time. Coal is the fallback.","color":"gray"}
execute unless data storage kbt:route_browser selected.rank_thresholds{enabled:1b} run tellraw @s {"text":"Ranked is OFF for this route or trial. Enable it in the editor's Rank Thresholds and save to display ranks.","color":"red"}
execute if data storage kbt:route_browser selected.stages[0] run function kbt:route_browser/catalog/rank/show
playsound minecraft:block.wooden_button.click_on master @s ~ ~ ~ 0.5 1
