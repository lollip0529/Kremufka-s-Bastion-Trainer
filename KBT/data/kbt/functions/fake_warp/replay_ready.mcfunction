execute if data storage kbt:fake_warp replay[0] unless score #arena_pad kbt.settings matches 1..2 as @e[type=#kbt:fake_warp/mobs,tag=bastion_mob,x=936,y=128,z=936,dx=127,dy=127,dz=127] run function kbt:fake_warp/replay_position
execute if data storage kbt:fake_warp replay[0] if score #arena_pad kbt.settings matches 1 as @e[type=#kbt:fake_warp/mobs,tag=bastion_mob,x=1960,y=128,z=936,dx=127,dy=127,dz=127] run function kbt:fake_warp/replay_position
execute if data storage kbt:fake_warp replay[0] if score #arena_pad kbt.settings matches 2 as @e[type=#kbt:fake_warp/mobs,tag=bastion_mob,x=1448,y=128,z=936,dx=127,dy=127,dz=127] run function kbt:fake_warp/replay_position
execute if data storage kbt:fake_warp replay[0] run function kbt:fake_warp/replay_next
tag @e[tag=kbt.fw_replay] remove kbt.fw_replay
data remove storage kbt:fake_warp pos
data remove storage kbt:fake_warp patch
data remove storage kbt:fake_warp replay
