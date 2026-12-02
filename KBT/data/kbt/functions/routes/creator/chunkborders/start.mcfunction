scoreboard players set @s kbt.rc_menu 0
scoreboard players set #rc_gen_ok kbt.settings 0
execute if entity @s[predicate=kbt:in_nether,scores={kbt.hp=1..}] if score #arena_ready kbt.settings matches 1 unless score #ki_busy kbt.settings matches 1 unless score #rp_job kbt.settings matches 1.. unless score #rc_generating kbt.settings matches 1 unless score #lava_wait kbt.settings matches 1.. unless data storage kbt:route_text pending if data storage kbt:routes draft{source:1} if data storage kbt:routes draft.layout{mode:"snapshot",schema:1} unless data storage kbt:routes draft.import_key run function kbt:routes/creator/generation/check
execute unless score #rc_gen_ok kbt.settings matches 1 run tellraw @s {"text":"Open a saved Custom route or trial with its layout loaded, then finish any pending edits before fixing chunk borders.","color":"yellow"}
execute if score #rc_gen_ok kbt.settings matches 1 run function kbt:routes/creator/chunkborders/select_offset
scoreboard players enable @s kbt.rc_menu
