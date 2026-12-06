function kbt:routes/creator/history/push
data modify storage kbt:routes draft.rank_thresholds set from storage kbt:rank_editor proposed
data modify storage kbt:routes draft.ready set value 0b
