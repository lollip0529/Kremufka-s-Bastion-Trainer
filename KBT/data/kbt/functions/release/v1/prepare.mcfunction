data modify storage kbt:release v1_backup.records set from storage kbt:routes records
data modify storage kbt:release v1_backup.favorites set from storage kbt:route_favorites records
data modify storage kbt:routes records[{name:"Wagyu",source:1,share:[I;1476968716,-758692068,-1395682429,-799683045]}].share set value [I;1105900142,1627740561,-1521586649,-1505957395]
data modify storage kbt:routes records[{name:"L gap",source:1,share:[I;1476968716,-758692068,-1395682429,-799683045]}].share set value [I;1483557885,829051784,-1663120184,534960527]
function kbt:share/batch/plan_key
data modify storage kbt:route_batch state set value {cursor:24,phase:0,result:-1,done:0b,active:1b}
data modify storage kbt:release v1_pending set value 1b
