scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~0 ~0 ~47 ~15 ~15 968 128 936 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~32 ~1 ~0 minecraft:air if block 968 129 936 minecraft:air positioned 968 128 936 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~32 ~1 ~0 ~47 ~15 ~15 968 129 936 all store success score #rp_section_same kbt.settings run clone ~32 ~ ~0 ~47 ~1 ~15 968 128 936 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~0 ~0 ~47 ~15 ~15 968 128 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~16 ~0 ~47 ~31 ~15 968 144 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~16 ~0 ~47 ~31 ~15 968 144 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~32 ~0 ~47 ~47 ~15 968 160 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~32 ~0 ~47 ~47 ~15 968 160 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~48 ~0 ~47 ~63 ~15 968 176 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~48 ~0 ~47 ~63 ~15 968 176 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~64 ~0 ~47 ~79 ~15 968 192 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~64 ~0 ~47 ~79 ~15 968 192 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~80 ~0 ~47 ~95 ~15 968 208 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~80 ~0 ~47 ~95 ~15 968 208 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~96 ~0 ~47 ~111 ~15 968 224 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~96 ~0 ~47 ~111 ~15 968 224 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~112 ~0 ~47 ~127 ~15 968 240 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~112 ~0 ~47 ~127 ~15 968 240 936 replace force
