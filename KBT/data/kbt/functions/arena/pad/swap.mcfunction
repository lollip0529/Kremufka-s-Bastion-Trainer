function kbt:arena/mutation/begin
function kbt:fortpie/clear
execute if score #arena_built_floor kbt.settings matches 2 run function kbt:arena/buried/watch_players
execute if entity @a[predicate=kbt:mined_since_arm] unless score #arena_built_floor kbt.settings matches 2 run scoreboard players set #arena_blocks_dirty kbt.settings 1
execute if entity @a[predicate=kbt:mined_since_arm] if score #arena_built_floor kbt.settings matches 2 run scoreboard players set #buried_refill kbt.settings 1
execute if entity @a[scores={kbt.mine436=1..}] run scoreboard players set #arena_floor_dirty kbt.settings 1
execute unless score #arena_pad kbt.settings matches 1 if entity @a[gamemode=creative,x=928,y=120,z=928,dx=143,dy=143,dz=143] run function kbt:arena/mark_creative_dirty
execute if score #arena_pad kbt.settings matches 1 if entity @a[gamemode=creative,x=1952,y=120,z=928,dx=143,dy=143,dz=143] run function kbt:arena/mark_creative_dirty
execute if entity @a[scores={kbt.use_bucket=1..}] run scoreboard players set #arena_blocks_dirty kbt.settings 1
execute if entity @a[scores={kbt.use_lava_bkt=1..}] run function kbt:arena/mark_creative_dirty
execute if entity @a[scores={kbt.use_fcharge=1..}] run scoreboard players set #arena_fire_dirty kbt.settings 1
execute if entity @a[scores={kbt.use_flint=1..}] run scoreboard players set #arena_fire_dirty kbt.settings 1
scoreboard players set @a kbt.use_bucket 0
scoreboard players set @a kbt.use_lava_bkt 0
scoreboard players set @a kbt.use_fcharge 0
scoreboard players set @a kbt.use_flint 0
execute as @a[predicate=kbt:mined_since_arm] run function kbt:practice/movement/mining/reset
execute unless score #arena_pad kbt.settings matches 1 run kill @e[x=936,y=128,z=936,dx=127,dy=127,dz=127,type=!player]
execute if score #arena_pad kbt.settings matches 1 run kill @e[x=1960,y=128,z=936,dx=127,dy=127,dz=127,type=!player]
# Each arena owns its last layout, edit flags and the RNG inputs used to undo its overlays.
scoreboard players operation #arena_built_type kbt.settings >< #arena_built_type kbt.parked
scoreboard players operation #open_dirty_type kbt.settings >< #open_dirty_type kbt.parked
scoreboard players operation #open_kit_only kbt.settings >< #open_kit_only kbt.parked
scoreboard players operation #arena_built_floor kbt.settings >< #arena_built_floor kbt.parked
scoreboard players operation #arena_built_shift kbt.settings >< #arena_built_shift kbt.parked
scoreboard players operation #arena_housing_lava kbt.settings >< #arena_housing_lava kbt.parked
scoreboard players operation #arena_blocks_dirty kbt.settings >< #arena_blocks_dirty kbt.parked
scoreboard players operation #arena_fire_dirty kbt.settings >< #arena_fire_dirty kbt.parked
scoreboard players operation #arena_outer_dirty kbt.settings >< #arena_outer_dirty kbt.parked
scoreboard players operation #arena_high_dirty kbt.settings >< #arena_high_dirty kbt.parked
scoreboard players operation #arena_buried_dirty kbt.settings >< #arena_buried_dirty kbt.parked
scoreboard players operation #arena_floor_dirty kbt.settings >< #arena_floor_dirty kbt.parked
scoreboard players operation #buried_refill kbt.settings >< #buried_refill kbt.parked
scoreboard players operation #buried_outside kbt.settings >< #buried_outside kbt.parked
scoreboard players operation #buried_min_x kbt.settings >< #buried_min_x kbt.parked
scoreboard players operation #buried_min_y kbt.settings >< #buried_min_y kbt.parked
scoreboard players operation #buried_min_z kbt.settings >< #buried_min_z kbt.parked
scoreboard players operation #buried_max_x kbt.settings >< #buried_max_x kbt.parked
scoreboard players operation #buried_max_y kbt.settings >< #buried_max_y kbt.parked
scoreboard players operation #buried_max_z kbt.settings >< #buried_max_z kbt.parked
scoreboard players operation #last_b_l0 kbt.settings >< #last_b_l0 kbt.parked
scoreboard players operation #last_b_l1 kbt.settings >< #last_b_l1 kbt.parked
scoreboard players operation #last_b_lr kbt.settings >< #last_b_lr kbt.parked
scoreboard players operation #last_b_rr kbt.settings >< #last_b_rr kbt.parked
scoreboard players operation #last_hs_0 kbt.settings >< #last_hs_0 kbt.parked
scoreboard players operation #last_hs_1 kbt.settings >< #last_hs_1 kbt.parked
scoreboard players operation #last_hs_10 kbt.settings >< #last_hs_10 kbt.parked
scoreboard players operation #last_hs_11 kbt.settings >< #last_hs_11 kbt.parked
scoreboard players operation #last_hs_12 kbt.settings >< #last_hs_12 kbt.parked
scoreboard players operation #last_hs_13 kbt.settings >< #last_hs_13 kbt.parked
scoreboard players operation #last_hs_14 kbt.settings >< #last_hs_14 kbt.parked
scoreboard players operation #last_hs_15 kbt.settings >< #last_hs_15 kbt.parked
scoreboard players operation #last_hs_16 kbt.settings >< #last_hs_16 kbt.parked
scoreboard players operation #last_hs_17 kbt.settings >< #last_hs_17 kbt.parked
scoreboard players operation #last_hs_18 kbt.settings >< #last_hs_18 kbt.parked
scoreboard players operation #last_hs_19 kbt.settings >< #last_hs_19 kbt.parked
scoreboard players operation #last_hs_2 kbt.settings >< #last_hs_2 kbt.parked
scoreboard players operation #last_hs_22 kbt.settings >< #last_hs_22 kbt.parked
scoreboard players operation #last_hs_23 kbt.settings >< #last_hs_23 kbt.parked
scoreboard players operation #last_hs_24 kbt.settings >< #last_hs_24 kbt.parked
scoreboard players operation #last_hs_25 kbt.settings >< #last_hs_25 kbt.parked
scoreboard players operation #last_hs_26 kbt.settings >< #last_hs_26 kbt.parked
scoreboard players operation #last_hs_27 kbt.settings >< #last_hs_27 kbt.parked
scoreboard players operation #last_hs_28 kbt.settings >< #last_hs_28 kbt.parked
scoreboard players operation #last_hs_29 kbt.settings >< #last_hs_29 kbt.parked
scoreboard players operation #last_hs_3 kbt.settings >< #last_hs_3 kbt.parked
scoreboard players operation #last_hs_30 kbt.settings >< #last_hs_30 kbt.parked
scoreboard players operation #last_hs_31 kbt.settings >< #last_hs_31 kbt.parked
scoreboard players operation #last_hs_32 kbt.settings >< #last_hs_32 kbt.parked
scoreboard players operation #last_hs_33 kbt.settings >< #last_hs_33 kbt.parked
scoreboard players operation #last_hs_34 kbt.settings >< #last_hs_34 kbt.parked
scoreboard players operation #last_hs_35 kbt.settings >< #last_hs_35 kbt.parked
scoreboard players operation #last_hs_36 kbt.settings >< #last_hs_36 kbt.parked
scoreboard players operation #last_hs_37 kbt.settings >< #last_hs_37 kbt.parked
scoreboard players operation #last_hs_38 kbt.settings >< #last_hs_38 kbt.parked
scoreboard players operation #last_hs_39 kbt.settings >< #last_hs_39 kbt.parked
scoreboard players operation #last_hs_4 kbt.settings >< #last_hs_4 kbt.parked
scoreboard players operation #last_hs_40 kbt.settings >< #last_hs_40 kbt.parked
scoreboard players operation #last_hs_41 kbt.settings >< #last_hs_41 kbt.parked
scoreboard players operation #last_hs_5 kbt.settings >< #last_hs_5 kbt.parked
scoreboard players operation #last_hs_6 kbt.settings >< #last_hs_6 kbt.parked
scoreboard players operation #last_hs_7 kbt.settings >< #last_hs_7 kbt.parked
scoreboard players operation #last_hs_8 kbt.settings >< #last_hs_8 kbt.parked
scoreboard players operation #last_hs_9 kbt.settings >< #last_hs_9 kbt.parked
scoreboard players operation #last_s_lo kbt.settings >< #last_s_lo kbt.parked
scoreboard players operation #last_s_lr kbt.settings >< #last_s_lr kbt.parked
scoreboard players operation #last_s_lw kbt.settings >< #last_s_lw kbt.parked
scoreboard players operation #last_s_mr kbt.settings >< #last_s_mr kbt.parked
scoreboard players operation #last_s_rr kbt.settings >< #last_s_rr kbt.parked
scoreboard players operation #last_s_rw kbt.settings >< #last_s_rw kbt.parked
scoreboard players operation #last_t_ctr kbt.settings >< #last_t_ctr kbt.parked
scoreboard players operation #last_t_lo kbt.settings >< #last_t_lo kbt.parked
scoreboard players operation #last_tr_0 kbt.settings >< #last_tr_0 kbt.parked
scoreboard players operation #last_tr_1 kbt.settings >< #last_tr_1 kbt.parked
scoreboard players operation #last_tr_10 kbt.settings >< #last_tr_10 kbt.parked
scoreboard players operation #last_tr_11 kbt.settings >< #last_tr_11 kbt.parked
scoreboard players operation #last_tr_12 kbt.settings >< #last_tr_12 kbt.parked
scoreboard players operation #last_tr_13 kbt.settings >< #last_tr_13 kbt.parked
scoreboard players operation #last_tr_14 kbt.settings >< #last_tr_14 kbt.parked
scoreboard players operation #last_tr_15 kbt.settings >< #last_tr_15 kbt.parked
scoreboard players operation #last_tr_16 kbt.settings >< #last_tr_16 kbt.parked
scoreboard players operation #last_tr_17 kbt.settings >< #last_tr_17 kbt.parked
scoreboard players operation #last_tr_18 kbt.settings >< #last_tr_18 kbt.parked
scoreboard players operation #last_tr_19 kbt.settings >< #last_tr_19 kbt.parked
scoreboard players operation #last_tr_2 kbt.settings >< #last_tr_2 kbt.parked
scoreboard players operation #last_tr_20 kbt.settings >< #last_tr_20 kbt.parked
scoreboard players operation #last_tr_21 kbt.settings >< #last_tr_21 kbt.parked
scoreboard players operation #last_tr_22 kbt.settings >< #last_tr_22 kbt.parked
scoreboard players operation #last_tr_3 kbt.settings >< #last_tr_3 kbt.parked
scoreboard players operation #last_tr_4 kbt.settings >< #last_tr_4 kbt.parked
scoreboard players operation #last_tr_5 kbt.settings >< #last_tr_5 kbt.parked
scoreboard players operation #last_tr_6 kbt.settings >< #last_tr_6 kbt.parked
scoreboard players operation #last_tr_7 kbt.settings >< #last_tr_7 kbt.parked
scoreboard players operation #last_tr_8 kbt.settings >< #last_tr_8 kbt.parked
scoreboard players operation #last_tr_9 kbt.settings >< #last_tr_9 kbt.parked
scoreboard players operation #last_u_lo kbt.settings >< #last_u_lo kbt.parked
scoreboard players operation #last_u_lr kbt.settings >< #last_u_lr kbt.parked
scoreboard players operation #bb_b_l0 bastion.temp >< #bb_b_l0 kbt.parked
scoreboard players operation #bb_b_l1 bastion.temp >< #bb_b_l1 kbt.parked
scoreboard players operation #bb_s_lr bastion.temp >< #bb_s_lr kbt.parked
scoreboard players operation #bb_s_mr bastion.temp >< #bb_s_mr kbt.parked
scoreboard players operation #bb_s_rr bastion.temp >< #bb_s_rr kbt.parked
scoreboard players operation #bb_u_lr bastion.temp >< #bb_u_lr kbt.parked
scoreboard players operation #bb_b_lr bastion.temp >< #bb_b_lr kbt.parked
scoreboard players operation #bb_b_rr bastion.temp >< #bb_b_rr kbt.parked
scoreboard players operation #bb_s_lw bastion.temp >< #bb_s_lw kbt.parked
scoreboard players operation #bb_s_rw bastion.temp >< #bb_s_rw kbt.parked
scoreboard players operation #bb_br_bridge_0 bastion.temp >< #bb_br_bridge_0 kbt.parked
scoreboard players operation #bb_br_bridge_start bastion.temp >< #bb_br_bridge_start kbt.parked
scoreboard players operation #bb_br_lo_0 bastion.temp >< #bb_br_lo_0 kbt.parked
scoreboard players operation #bb_br_lo_1 bastion.temp >< #bb_br_lo_1 kbt.parked
scoreboard players operation #bb_br_lo_mask bastion.temp >< #bb_br_lo_mask kbt.parked
scoreboard players operation #bb_br_lo_start bastion.temp >< #bb_br_lo_start kbt.parked
scoreboard players operation #bb_br_hi_start bastion.temp >< #bb_br_hi_start kbt.parked
scoreboard players operation #bb_br_hi_0 bastion.temp >< #bb_br_hi_0 kbt.parked
scoreboard players operation #bb_br_hi_end bastion.temp >< #bb_br_hi_end kbt.parked
scoreboard players operation #bb_br_wall_0 bastion.temp >< #bb_br_wall_0 kbt.parked
scoreboard players operation #bb_br_wall_1 bastion.temp >< #bb_br_wall_1 kbt.parked
scoreboard players operation #bb_br_wall_start bastion.temp >< #bb_br_wall_start kbt.parked
scoreboard players operation #bb_hs_lower_end bastion.temp >< #bb_hs_lower_end kbt.parked
scoreboard players operation #bb_hs_lower_start bastion.temp >< #bb_hs_lower_start kbt.parked
scoreboard players operation #bb_hs_wall_0 bastion.temp >< #bb_hs_wall_0 kbt.parked
scoreboard players operation #bb_hs_wall_1 bastion.temp >< #bb_hs_wall_1 kbt.parked
scoreboard players operation #bb_hs_wall_start bastion.temp >< #bb_hs_wall_start kbt.parked
scoreboard players operation #bb_tr_ext_end bastion.temp >< #bb_tr_ext_end kbt.parked
scoreboard players operation #bb_tr_ext_start bastion.temp >< #bb_tr_ext_start kbt.parked
scoreboard players operation #bb_tr_hi_end bastion.temp >< #bb_tr_hi_end kbt.parked
scoreboard players operation #bb_tr_hi_mask bastion.temp >< #bb_tr_hi_mask kbt.parked
scoreboard players operation #bb_tr_hi_start bastion.temp >< #bb_tr_hi_start kbt.parked
scoreboard players operation #bb_tr_low_0 bastion.temp >< #bb_tr_low_0 kbt.parked
scoreboard players operation #bb_tr_low_start bastion.temp >< #bb_tr_low_start kbt.parked
scoreboard players operation #bb_tr_shell_0 bastion.temp >< #bb_tr_shell_0 kbt.parked
scoreboard players operation #bb_tr_shell_1 bastion.temp >< #bb_tr_shell_1 kbt.parked
scoreboard players operation #bb_tr_shell_2 bastion.temp >< #bb_tr_shell_2 kbt.parked
scoreboard players operation #bb_tr_shell_start bastion.temp >< #bb_tr_shell_start kbt.parked
scoreboard players operation #bb_un_lower_start bastion.temp >< #bb_un_lower_start kbt.parked
scoreboard players operation #bb_un_lower_end bastion.temp >< #bb_un_lower_end kbt.parked
scoreboard players operation #bb_un_right_0 bastion.temp >< #bb_un_right_0 kbt.parked
scoreboard players operation #bb_un_right_1 bastion.temp >< #bb_un_right_1 kbt.parked
scoreboard players operation #bb_un_right_start bastion.temp >< #bb_un_right_start kbt.parked
scoreboard players operation #bb_un_walls_0 bastion.temp >< #bb_un_walls_0 kbt.parked
scoreboard players operation #bb_un_walls_1 bastion.temp >< #bb_un_walls_1 kbt.parked
scoreboard players operation #bb_un_walls_start bastion.temp >< #bb_un_walls_start kbt.parked
scoreboard players set #buried_grace kbt.settings 0
scoreboard players operation #arena_pad kbt.settings = #pad_wanted kbt.settings
function kbt:arena/mutation/end
