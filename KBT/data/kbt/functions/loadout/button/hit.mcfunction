advancement revoke @s only kbt:loadout/button_hit
execute if entity @s[predicate=kbt:in_nether] at @s run function kbt:loadout/button/dispatch
scoreboard players set #ui_cd_active kbt.settings 12
