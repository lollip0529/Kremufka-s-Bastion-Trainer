execute as @a[scores={kbt.creator=1,kbt.rc_menu=97}] run function kbt:routes/creator/region/add_point
execute as @a[scores={kbt.creator=1,kbt.rc_menu=97}] run function kbt:routes/creator/hoglin_region/add_point
execute as @a[scores={kbt.creator=1,kbt.rc_menu=98}] run function kbt:routes/creator/region/remove_point
execute as @a[scores={kbt.creator=1,kbt.rc_menu=98}] run function kbt:routes/creator/hoglin_region/remove_point
execute as @a[scores={kbt.creator=1,kbt.rc_menu=99}] if data storage kbt:route_text pending.element{type:15} run function kbt:routes/creator/text/save_check
execute as @a[scores={kbt.creator=1,kbt.rc_menu=99}] if data storage kbt:route_text pending.element{type:17} run function kbt:routes/creator/text/save_check
execute as @a[scores={kbt.creator=1,kbt.rc_menu=100..101}] run function kbt:routes/creator/region/action
execute as @a[scores={kbt.creator=1,kbt.rc_menu=100..101}] run function kbt:routes/creator/hoglin_region/action
execute as @a[scores={kbt.creator=1,kbt.rc_menu=42}] run function kbt:routes/creator/message/select
execute as @a[scores={kbt.creator=1,kbt.rc_menu=62}] run function kbt:routes/creator/message/add_point
execute as @a[scores={kbt.creator=1,kbt.rc_menu=63}] run function kbt:routes/creator/message/remove_point
execute as @a[scores={kbt.creator=1,kbt.rc_menu=138}] run function kbt:routes/creator/message/toggle_activation
execute as @a[scores={kbt.creator=1,kbt.rc_menu=8}] run function kbt:routes/creator/menu
execute as @a[scores={kbt.creator=1,kbt.rc_menu=120}] unless data storage kbt:routes draft{mode:"movement"} run function kbt:routes/creator/menu/settings
execute as @a[scores={kbt.creator=1,kbt.rc_menu=121}] run function kbt:routes/creator/menu/stages
execute as @a[scores={kbt.creator=1,kbt.rc_menu=122}] run function kbt:routes/creator/menu/advanced
execute as @a[scores={kbt.creator=1,kbt.rc_menu=10}] run function kbt:routes/creator/give_wand
execute as @a[scores={kbt.creator=1,kbt.rc_menu=9}] if data storage kbt:routes draft{mode:"movement"} run function kbt:routes/creator/controls/exit_to_lobby
execute as @a[scores={kbt.creator=1,kbt.rc_menu=9}] unless data storage kbt:routes draft{mode:"movement"} run function kbt:routes/creator/exit
execute as @a[scores={kbt.creator=1,kbt.rc_menu=11}] run function kbt:routes/creator/history/undo
execute as @a[scores={kbt.creator=1,kbt.rc_menu=12}] run function kbt:routes/creator/stages/remove_last
execute as @a[scores={kbt.creator=1,kbt.rc_menu=13}] run function kbt:routes/creator/stages/previous
execute as @a[scores={kbt.creator=1,kbt.rc_menu=14}] run function kbt:routes/creator/stages/next
execute as @a[scores={kbt.creator=1,kbt.rc_menu=15}] run function kbt:routes/creator/save
execute as @a[scores={kbt.creator=1,kbt.rc_menu=16}] run function kbt:routes/creator/difficulty
execute as @a[scores={kbt.creator=1,kbt.rc_menu=17}] run function kbt:routes/creator/catalog/list
execute as @a[scores={kbt.creator=1,kbt.rc_menu=18}] run function kbt:routes/creator/manage/new
execute as @a[scores={kbt.creator=1,kbt.rc_menu=19}] run function kbt:routes/creator/catalog/list_next
execute as @a[scores={kbt.creator=1,kbt.rc_menu=36}] run function kbt:routes/creator/catalog/list_previous
execute as @a[scores={kbt.creator=1,kbt.rc_menu=20}] run function kbt:routes/creator/preview/all
execute as @a[scores={kbt.creator=1,kbt.rc_menu=21}] run function kbt:routes/creator/preview/current
execute as @a[scores={kbt.creator=1,kbt.rc_menu=22}] run function kbt:routes/creator/points/remove_start
execute as @a[scores={kbt.creator=1,kbt.rc_menu=23}] run function kbt:routes/creator/points/remove_finish
execute as @a[scores={kbt.creator=1,kbt.rc_menu=24}] run function kbt:routes/creator/manage/cancel_editing
execute as @a[scores={kbt.creator=1,kbt.rc_menu=25}] run function kbt:routes/creator/stages/merge_next
execute as @a[scores={kbt.creator=1,kbt.rc_menu=26}] run function kbt:routes/practice/bind
execute as @a[scores={kbt.creator=1,kbt.rc_menu=27}] run function kbt:routes/practice/start
execute as @a[scores={kbt.creator=1,kbt.rc_menu=28}] run function kbt:routes/practice/restart
execute as @a[scores={kbt.creator=1,kbt.rc_menu=29}] run function kbt:routes/creator/history/redo
