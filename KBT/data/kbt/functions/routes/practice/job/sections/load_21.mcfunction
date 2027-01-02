scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~0 ~80 ~47 ~15 ~95 968 128 1016 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~32 ~1 ~80 minecraft:air if block 968 129 1016 minecraft:air positioned 968 128 1016 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~32 ~1 ~80 ~47 ~15 ~95 968 129 1016 all store success score #rp_section_same kbt.settings run clone ~32 ~ ~80 ~47 ~1 ~95 968 128 1016 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~0 ~80 ~47 ~15 ~95 968 128 1016 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~16 ~80 ~47 ~31 ~95 968 144 1016 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~16 ~80 ~47 ~31 ~95 968 144 1016 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~32 ~80 ~47 ~47 ~95 968 160 1016 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~32 ~80 ~47 ~47 ~95 968 160 1016 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~48 ~80 ~47 ~63 ~95 968 176 1016 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~48 ~80 ~47 ~63 ~95 968 176 1016 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~64 ~80 ~47 ~79 ~95 968 192 1016 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~64 ~80 ~47 ~79 ~95 968 192 1016 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~80 ~80 ~47 ~95 ~95 968 208 1016 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~80 ~80 ~47 ~95 ~95 968 208 1016 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~96 ~80 ~47 ~111 ~95 968 224 1016 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~96 ~80 ~47 ~111 ~95 968 224 1016 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~112 ~80 ~47 ~127 ~95 968 240 1016 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~112 ~80 ~47 ~127 ~95 968 240 1016 replace force
