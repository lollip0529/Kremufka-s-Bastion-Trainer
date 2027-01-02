execute as @a[scores={kbt.creator=1,kbt.rc_stageui=1..32}] run function kbt:routes/creator/menu/stages_list/input
execute as @a[scores={kbt.creator=1,kbt.rc_edit=1..}] run function kbt:routes/creator/edit/input
execute as @a[scores={kbt.creator=1,kbt.rc_menu=164..165}] at @s run function kbt:routes/creator/checkpoint/action
execute as @a[scores={kbt.creator=1,kbt.rc_menu=166}] run function kbt:routes/creator/stages/delete
execute as @a[scores={kbt.creator=1,kbt.rc_move=1..}] at @s run function kbt:routes/creator/move/input
execute if entity @a[scores={kbt.creator=1,kbt.rc_menu=1..}] run function kbt:routes/creator/menu/setup_input
execute as @a[scores={kbt.creator=1,kbt.rc_chest=1..}] at @s run function kbt:routes/creator/aggro/container
execute as @a[scores={kbt.creator=1,kbt.rc_barrel=1..}] at @s run function kbt:routes/creator/aggro/container
execute as @a[scores={kbt.creator=1,kbt.rc_trapped=1..}] at @s run function kbt:routes/creator/aggro/container
execute as @a[scores={kbt.creator=1,kbt.rc_shulker=1..}] at @s run function kbt:routes/creator/aggro/container
execute as @a[scores={kbt.creator=1,kbt.rc_rank=1..}] run function kbt:routes/creator/ranks/input
execute as @a[scores={kbt.creator=1,kbt.rc_time=0..}] run function kbt:routes/creator/ranks/time
execute as @a[scores={kbt.creator=1,kbt.rc_menu=143}] at @s run function kbt:routes/creator/chunkborders/start
execute as @a[scores={kbt.creator=1,kbt.rc_menu=134}] run function kbt:routes/creator/phase_copy/start
execute as @a[scores={kbt.creator=1,kbt.rc_menu=139..140}] run function kbt:routes/creator/phases/request
execute as @a[scores={kbt.creator=1,kbt.rc_gen=1..}] at @s run function kbt:routes/creator/generation/actions
execute as @a[scores={kbt.creator=1,kbt.hp=0}] run function kbt:routes/creator/exit_active
execute as @a[scores={kbt.creator=1,kbt.hp=1..},predicate=kbt:in_nether] at @s run function kbt:routes/creator/preview/tick
execute as @a[scores={kbt.creator=1,kbt.hp=1..},predicate=kbt:in_nether] at @s run function kbt:routes/creator/text/tick
scoreboard players remove @a[scores={kbt.creator=1,kbt.rc_cd=1..}] kbt.rc_cd 1
execute if entity @a[scores={kbt.creator=1,kbt.rc_menu=1..}] run function kbt:routes/creator/menu/tool_input
execute as @a[scores={kbt.creator=1,kbt.rc_head=1..10}] run function kbt:routes/creator/head/tilt
execute if entity @a[scores={kbt.creator=1,kbt.rc_menu=1..}] run function kbt:routes/creator/menu/actions
execute as @a[scores={kbt.creator=1,kbt.rc_open=1..}] run function kbt:routes/creator/manage/open
execute as @a[scores={kbt.creator=1,kbt.rc_delete=1..}] run function kbt:routes/creator/manage/delete
execute if entity @a[scores={kbt.creator=1,kbt.rc_menu=1..}] run function kbt:routes/creator/menu/draft_input
execute as @a[scores={kbt.creator=1,kbt.rc_name=1},nbt={SelectedItem:{id:"minecraft:written_book"}}] run function kbt:routes/creator/naming/apply
execute as @a[scores={kbt.creator=1,kbt.rc_use=1..,kbt.rc_cd=0},nbt={SelectedItem:{id:"minecraft:warped_fungus_on_a_stick",tag:{kbtRouteWand:1b}}}] run function kbt:routes/creator/use_held
execute as @a[scores={kbt.creator=1,kbt.rc_carrot=1..,kbt.rc_cd=0},nbt={SelectedItem:{id:"minecraft:carrot_on_a_stick",tag:{kbtRouteWand:1b}}}] run function kbt:routes/creator/use_held
execute as @a[scores={kbt.creator=1,kbt.rc_info=1}] run function kbt:routes/creator/info/open
execute as @a[scores={kbt.creator=1,kbt.rc_info=2}] run function kbt:routes/creator/info/apply
execute as @a[scores={kbt.creator=1,kbt.rc_info=3}] run function kbt:routes/creator/showcase/open
execute as @a[scores={kbt.creator=1,kbt.rc_info=4}] run function kbt:routes/creator/showcase/apply
scoreboard players set @a kbt.rc_info 0
scoreboard players enable @a[scores={kbt.creator=1}] kbt.rc_info
