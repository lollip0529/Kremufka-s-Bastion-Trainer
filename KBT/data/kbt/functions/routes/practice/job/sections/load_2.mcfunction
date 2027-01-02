scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~0 ~32 ~15 ~15 ~47 936 128 968 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~0 ~1 ~32 minecraft:air if block 936 129 968 minecraft:air positioned 936 128 968 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~0 ~1 ~32 ~15 ~15 ~47 936 129 968 all store success score #rp_section_same kbt.settings run clone ~0 ~ ~32 ~15 ~1 ~47 936 128 968 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~0 ~32 ~15 ~15 ~47 936 128 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~16 ~32 ~15 ~31 ~47 936 144 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~16 ~32 ~15 ~31 ~47 936 144 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~32 ~32 ~15 ~47 ~47 936 160 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~32 ~32 ~15 ~47 ~47 936 160 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~48 ~32 ~15 ~63 ~47 936 176 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~48 ~32 ~15 ~63 ~47 936 176 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~64 ~32 ~15 ~79 ~47 936 192 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~64 ~32 ~15 ~79 ~47 936 192 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~80 ~32 ~15 ~95 ~47 936 208 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~80 ~32 ~15 ~95 ~47 936 208 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~96 ~32 ~15 ~111 ~47 936 224 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~96 ~32 ~15 ~111 ~47 936 224 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~112 ~32 ~15 ~127 ~47 936 240 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~112 ~32 ~15 ~127 ~47 936 240 968 replace force
