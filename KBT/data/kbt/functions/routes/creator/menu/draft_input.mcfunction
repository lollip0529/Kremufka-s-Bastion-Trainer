execute as @a[scores={kbt.creator=1,kbt.rc_menu=30}] run function kbt:routes/creator/manage/confirm
execute as @a[scores={kbt.creator=1,kbt.rc_menu=31}] run function kbt:routes/creator/manage/cancel_pending
execute as @a[scores={kbt.creator=1,kbt.rc_menu=32}] run function kbt:routes/creator/naming/book
execute as @a[scores={kbt.creator=1,kbt.rc_menu=33}] run function kbt:routes/creator/naming/apply
execute as @a[scores={kbt.creator=1,kbt.rc_menu=34}] run function kbt:routes/creator/naming/cancel
execute as @a[scores={kbt.creator=1,kbt.rc_menu=35}] run function kbt:routes/creator/text/select
execute as @a[scores={kbt.creator=1,kbt.rc_menu=38}] if data storage kbt:routes draft{mode:"movement"} run function kbt:movement/creator/play
execute as @a[scores={kbt.creator=1,kbt.rc_menu=50}] run function kbt:routes/creator/text/book
execute as @a[scores={kbt.creator=1,kbt.rc_menu=51}] run function kbt:routes/creator/text/apply
execute as @a[scores={kbt.creator=1,kbt.rc_menu=52..57}] run function kbt:routes/creator/text/style
execute as @a[scores={kbt.creator=1,kbt.rc_menu=58}] run function kbt:routes/creator/text/save
execute as @a[scores={kbt.creator=1,kbt.rc_menu=59}] run function kbt:routes/creator/text/cancel
execute as @a[scores={kbt.creator=1,kbt.rc_menu=60}] run function kbt:routes/creator/text/book_json
execute as @a[scores={kbt.creator=1,kbt.rc_menu=61}] run function kbt:routes/creator/text/menu
execute as @a[scores={kbt.creator=1,kbt.rc_menu=70..85}] run function kbt:routes/creator/text/style
