scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~0 ~32 ~79 ~15 ~47 1000 128 968 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~64 ~1 ~32 minecraft:air if block 1000 129 968 minecraft:air positioned 1000 128 968 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~64 ~1 ~32 ~79 ~15 ~47 1000 129 968 all store success score #rp_section_same kbt.settings run clone ~64 ~ ~32 ~79 ~1 ~47 1000 128 968 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~0 ~32 ~79 ~15 ~47 1000 128 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~16 ~32 ~79 ~31 ~47 1000 144 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~16 ~32 ~79 ~31 ~47 1000 144 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~32 ~32 ~79 ~47 ~47 1000 160 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~32 ~32 ~79 ~47 ~47 1000 160 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~48 ~32 ~79 ~63 ~47 1000 176 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~48 ~32 ~79 ~63 ~47 1000 176 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~64 ~32 ~79 ~79 ~47 1000 192 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~64 ~32 ~79 ~79 ~47 1000 192 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~80 ~32 ~79 ~95 ~47 1000 208 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~80 ~32 ~79 ~95 ~47 1000 208 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~96 ~32 ~79 ~111 ~47 1000 224 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~96 ~32 ~79 ~111 ~47 1000 224 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~112 ~32 ~79 ~127 ~47 1000 240 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~112 ~32 ~79 ~127 ~47 1000 240 968 replace force
