import RhombDagTablesR067
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace RhombDag
open RhombCertificate RhombIntegrated

def s0_n1095 : Tree Nat := .leaf (60)
def s0_n1096 : Tree Nat := .node 0 bn0 s0_n1095
def s0_n1097 : Tree Nat := .leaf (120)
def s0_n1098 : Tree Nat := .node 0 s0_n1095 s0_n1097
def s0_n1099 : Tree Nat := .node 1 s0_n1096 s0_n1098
def s0_n1100 : Tree Nat := .leaf (180)
def s0_n1101 : Tree Nat := .node 0 s0_n1097 s0_n1100
def s0_n1102 : Tree Nat := .node 1 s0_n1098 s0_n1101
def s0_n1103 : Tree Nat := .node 2 s0_n1099 s0_n1102
theorem s0_p0 (x : Nat → Bool) : add (s0_n1103.eval x) (bn0.eval x) = (s0_n1103.eval x) := Int.add_zero _
theorem s0_p1 (x : Nat → Bool) : add (bn0.eval x) (bn0.eval x) = (bn0.eval x) := rfl
def s0_n1104 : Tree Nat := .leaf (102)
theorem s0_p2 (x : Nat → Bool) : add (s0_n1095.eval x) (bn1.eval x) = (s0_n1104.eval x) := rfl
def s0_n1105 : Tree Nat := .node 0 bn0 s0_n1104
theorem s0_p3 (x : Nat → Bool) : add (s0_n1096.eval x) (bn2.eval x) = (s0_n1105.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn0.eval x) (bn1.eval x) (bn0.eval x) (s0_n1104.eval x) (s0_p1 x) (s0_p2 x)
def s0_n1106 : Tree Nat := .leaf (84)
theorem s0_p4 (x : Nat → Bool) : add (s0_n1095.eval x) (bn3.eval x) = (s0_n1106.eval x) := rfl
def s0_n1107 : Tree Nat := .leaf (144)
theorem s0_p5 (x : Nat → Bool) : add (s0_n1097.eval x) (bn3.eval x) = (s0_n1107.eval x) := rfl
def s0_n1108 : Tree Nat := .node 0 s0_n1106 s0_n1107
theorem s0_p6 (x : Nat → Bool) : add (s0_n1098.eval x) (bn3.eval x) = (s0_n1108.eval x) := merge add true false true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn3.eval x) (bn3.eval x) (s0_n1106.eval x) (s0_n1107.eval x) (s0_p4 x) (s0_p5 x)
def s0_n1109 : Tree Nat := .node 1 s0_n1105 s0_n1108
theorem s0_p7 (x : Nat → Bool) : add (s0_n1099.eval x) (bn4.eval x) = (s0_n1109.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn2.eval x) (bn3.eval x) (s0_n1105.eval x) (s0_n1108.eval x) (s0_p3 x) (s0_p6 x)
theorem s0_p8 (x : Nat → Bool) : add (s0_n1097.eval x) (bn0.eval x) = (s0_n1097.eval x) := rfl
def s0_n1110 : Tree Nat := .leaf (150)
theorem s0_p9 (x : Nat → Bool) : add (s0_n1100.eval x) (bn5.eval x) = (s0_n1110.eval x) := rfl
def s0_n1111 : Tree Nat := .node 0 s0_n1097 s0_n1110
theorem s0_p10 (x : Nat → Bool) : add (s0_n1101.eval x) (bn6.eval x) = (s0_n1111.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1100.eval x) (bn0.eval x) (bn5.eval x) (s0_n1097.eval x) (s0_n1110.eval x) (s0_p8 x) (s0_p9 x)
def s0_n1112 : Tree Nat := .node 1 s0_n1108 s0_n1111
theorem s0_p11 (x : Nat → Bool) : add (s0_n1102.eval x) (bn7.eval x) = (s0_n1112.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn3.eval x) (bn6.eval x) (s0_n1108.eval x) (s0_n1111.eval x) (s0_p6 x) (s0_p10 x)
def s0_n1113 : Tree Nat := .node 2 s0_n1109 s0_n1112
theorem s0_p12 (x : Nat → Bool) : add (s0_n1103.eval x) (bn8.eval x) = (s0_n1113.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn4.eval x) (bn7.eval x) (s0_n1109.eval x) (s0_n1112.eval x) (s0_p7 x) (s0_p11 x)
def s0_n1114 : Tree Nat := .leaf (96)
theorem s0_p13 (x : Nat → Bool) : add (s0_n1095.eval x) (bn9.eval x) = (s0_n1114.eval x) := rfl
def s0_n1115 : Tree Nat := .leaf (156)
theorem s0_p14 (x : Nat → Bool) : add (s0_n1097.eval x) (bn9.eval x) = (s0_n1115.eval x) := rfl
def s0_n1116 : Tree Nat := .node 0 s0_n1114 s0_n1115
theorem s0_p15 (x : Nat → Bool) : add (s0_n1098.eval x) (bn9.eval x) = (s0_n1116.eval x) := merge add true false true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn9.eval x) (bn9.eval x) (s0_n1114.eval x) (s0_n1115.eval x) (s0_p13 x) (s0_p14 x)
def s0_n1117 : Tree Nat := .node 1 s0_n1105 s0_n1116
theorem s0_p16 (x : Nat → Bool) : add (s0_n1099.eval x) (bn10.eval x) = (s0_n1117.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn2.eval x) (bn9.eval x) (s0_n1105.eval x) (s0_n1116.eval x) (s0_p3 x) (s0_p15 x)
theorem s0_p17 (x : Nat → Bool) : add (s0_n1097.eval x) (bn11.eval x) = (s0_n1110.eval x) := rfl
theorem s0_p18 (x : Nat → Bool) : add (s0_n1100.eval x) (bn0.eval x) = (s0_n1100.eval x) := rfl
def s0_n1118 : Tree Nat := .node 0 s0_n1110 s0_n1100
theorem s0_p19 (x : Nat → Bool) : add (s0_n1101.eval x) (bn12.eval x) = (s0_n1118.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1100.eval x) (bn11.eval x) (bn0.eval x) (s0_n1110.eval x) (s0_n1100.eval x) (s0_p17 x) (s0_p18 x)
def s0_n1119 : Tree Nat := .node 1 s0_n1116 s0_n1118
theorem s0_p20 (x : Nat → Bool) : add (s0_n1102.eval x) (bn13.eval x) = (s0_n1119.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn9.eval x) (bn12.eval x) (s0_n1116.eval x) (s0_n1118.eval x) (s0_p15 x) (s0_p19 x)
def s0_n1120 : Tree Nat := .node 2 s0_n1117 s0_n1119
theorem s0_p21 (x : Nat → Bool) : add (s0_n1103.eval x) (bn14.eval x) = (s0_n1120.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn10.eval x) (bn13.eval x) (s0_n1117.eval x) (s0_n1119.eval x) (s0_p16 x) (s0_p20 x)
def s0_n1121 : Tree Nat := .node 3 s0_n1113 s0_n1120
theorem s0_p22 (x : Nat → Bool) : add (s0_n1103.eval x) (bn15.eval x) = (s0_n1121.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn8.eval x) (bn14.eval x) (s0_n1113.eval x) (s0_n1120.eval x) (s0_p12 x) (s0_p21 x)
def s0_n1122 : Tree Nat := .node 4 s0_n1103 s0_n1121
theorem s0_p23 (x : Nat → Bool) : add (s0_n1103.eval x) (bn16.eval x) = (s0_n1122.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn0.eval x) (bn15.eval x) (s0_n1103.eval x) (s0_n1121.eval x) (s0_p0 x) (s0_p22 x)
def s0_n1123 : Tree Nat := .node 5 s0_n1103 s0_n1122
theorem s0_p24 (x : Nat → Bool) : add (s0_n1103.eval x) (bn17.eval x) = (s0_n1123.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn0.eval x) (bn16.eval x) (s0_n1103.eval x) (s0_n1122.eval x) (s0_p0 x) (s0_p23 x)
def s0_n1124 : Tree Nat := .leaf (78)
theorem s0_p25 (x : Nat → Bool) : add (s0_n1095.eval x) (bn18.eval x) = (s0_n1124.eval x) := rfl
def s0_n1125 : Tree Nat := .node 0 bn0 s0_n1124
theorem s0_p26 (x : Nat → Bool) : add (s0_n1096.eval x) (bn19.eval x) = (s0_n1125.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn0.eval x) (bn18.eval x) (bn0.eval x) (s0_n1124.eval x) (s0_p1 x) (s0_p25 x)
def s0_n1126 : Tree Nat := .leaf (66)
theorem s0_p27 (x : Nat → Bool) : add (s0_n1095.eval x) (bn20.eval x) = (s0_n1126.eval x) := rfl
def s0_n1127 : Tree Nat := .leaf (114)
theorem s0_p28 (x : Nat → Bool) : add (s0_n1097.eval x) (bn21.eval x) = (s0_n1127.eval x) := rfl
def s0_n1128 : Tree Nat := .node 0 s0_n1126 s0_n1127
theorem s0_p29 (x : Nat → Bool) : add (s0_n1098.eval x) (bn22.eval x) = (s0_n1128.eval x) := merge add true true true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn20.eval x) (bn21.eval x) (s0_n1126.eval x) (s0_n1127.eval x) (s0_p27 x) (s0_p28 x)
def s0_n1129 : Tree Nat := .node 1 s0_n1125 s0_n1128
theorem s0_p30 (x : Nat → Bool) : add (s0_n1099.eval x) (bn23.eval x) = (s0_n1129.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn19.eval x) (bn22.eval x) (s0_n1125.eval x) (s0_n1128.eval x) (s0_p26 x) (s0_p29 x)
theorem s0_p31 (x : Nat → Bool) : add (s0_n1097.eval x) (bn24.eval x) = (s0_n1114.eval x) := rfl
theorem s0_p32 (x : Nat → Bool) : add (s0_n1100.eval x) (bn25.eval x) = (s0_n1107.eval x) := rfl
def s0_n1130 : Tree Nat := .node 0 s0_n1114 s0_n1107
theorem s0_p33 (x : Nat → Bool) : add (s0_n1101.eval x) (bn26.eval x) = (s0_n1130.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1100.eval x) (bn24.eval x) (bn25.eval x) (s0_n1114.eval x) (s0_n1107.eval x) (s0_p31 x) (s0_p32 x)
def s0_n1131 : Tree Nat := .node 1 s0_n1128 s0_n1130
theorem s0_p34 (x : Nat → Bool) : add (s0_n1102.eval x) (bn27.eval x) = (s0_n1131.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn22.eval x) (bn26.eval x) (s0_n1128.eval x) (s0_n1130.eval x) (s0_p29 x) (s0_p33 x)
def s0_n1132 : Tree Nat := .node 2 s0_n1129 s0_n1131
theorem s0_p35 (x : Nat → Bool) : add (s0_n1103.eval x) (bn28.eval x) = (s0_n1132.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn23.eval x) (bn27.eval x) (s0_n1129.eval x) (s0_n1131.eval x) (s0_p30 x) (s0_p34 x)
def s0_n1133 : Tree Nat := .node 0 bn0 s0_n1106
theorem s0_p36 (x : Nat → Bool) : add (s0_n1096.eval x) (bn29.eval x) = (s0_n1133.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn0.eval x) (bn3.eval x) (bn0.eval x) (s0_n1106.eval x) (s0_p1 x) (s0_p4 x)
def s0_n1134 : Tree Nat := .node 0 s0_n1126 s0_n1097
theorem s0_p37 (x : Nat → Bool) : add (s0_n1098.eval x) (bn30.eval x) = (s0_n1134.eval x) := merge add true true true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn20.eval x) (bn0.eval x) (s0_n1126.eval x) (s0_n1097.eval x) (s0_p27 x) (s0_p8 x)
def s0_n1135 : Tree Nat := .node 1 s0_n1133 s0_n1134
theorem s0_p38 (x : Nat → Bool) : add (s0_n1099.eval x) (bn31.eval x) = (s0_n1135.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn29.eval x) (bn30.eval x) (s0_n1133.eval x) (s0_n1134.eval x) (s0_p36 x) (s0_p37 x)
def s0_n1136 : Tree Nat := .node 1 s0_n1134 s0_n1130
theorem s0_p39 (x : Nat → Bool) : add (s0_n1102.eval x) (bn32.eval x) = (s0_n1136.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn30.eval x) (bn26.eval x) (s0_n1134.eval x) (s0_n1130.eval x) (s0_p37 x) (s0_p33 x)
def s0_n1137 : Tree Nat := .node 2 s0_n1135 s0_n1136
theorem s0_p40 (x : Nat → Bool) : add (s0_n1103.eval x) (bn33.eval x) = (s0_n1137.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn31.eval x) (bn32.eval x) (s0_n1135.eval x) (s0_n1136.eval x) (s0_p38 x) (s0_p39 x)
def s0_n1138 : Tree Nat := .node 3 s0_n1132 s0_n1137
theorem s0_p41 (x : Nat → Bool) : add (s0_n1103.eval x) (bn34.eval x) = (s0_n1138.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn28.eval x) (bn33.eval x) (s0_n1132.eval x) (s0_n1137.eval x) (s0_p35 x) (s0_p40 x)
def s0_n1139 : Tree Nat := .node 4 s0_n1103 s0_n1138
theorem s0_p42 (x : Nat → Bool) : add (s0_n1103.eval x) (bn35.eval x) = (s0_n1139.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn0.eval x) (bn34.eval x) (s0_n1103.eval x) (s0_n1138.eval x) (s0_p0 x) (s0_p41 x)
def s0_n1140 : Tree Nat := .node 5 s0_n1139 s0_n1122
theorem s0_p43 (x : Nat → Bool) : add (s0_n1103.eval x) (bn36.eval x) = (s0_n1140.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn35.eval x) (bn16.eval x) (s0_n1139.eval x) (s0_n1122.eval x) (s0_p42 x) (s0_p23 x)
def s0_n1141 : Tree Nat := .node 6 s0_n1123 s0_n1140
theorem s0_p44 (x : Nat → Bool) : add (s0_n1103.eval x) (bn37.eval x) = (s0_n1141.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn17.eval x) (bn36.eval x) (s0_n1123.eval x) (s0_n1140.eval x) (s0_p24 x) (s0_p43 x)
theorem s0_p45 (x : Nat → Bool) : add (bn0.eval x) (bn1.eval x) = (bn1.eval x) := rfl
def s0_n1142 : Tree Nat := .node 0 bn1 s0_n1104
theorem s0_p46 (x : Nat → Bool) : add (s0_n1096.eval x) (bn1.eval x) = (s0_n1142.eval x) := merge add true false true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn1.eval x) (bn1.eval x) (bn1.eval x) (s0_n1104.eval x) (s0_p45 x) (s0_p2 x)
def s0_n1143 : Tree Nat := .node 1 s0_n1142 s0_n1108
theorem s0_p47 (x : Nat → Bool) : add (s0_n1099.eval x) (bn38.eval x) = (s0_n1143.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn1.eval x) (bn3.eval x) (s0_n1142.eval x) (s0_n1108.eval x) (s0_p46 x) (s0_p6 x)
def s0_n1144 : Tree Nat := .node 2 s0_n1143 s0_n1112
theorem s0_p48 (x : Nat → Bool) : add (s0_n1103.eval x) (bn39.eval x) = (s0_n1144.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn38.eval x) (bn7.eval x) (s0_n1143.eval x) (s0_n1112.eval x) (s0_p47 x) (s0_p11 x)
def s0_n1145 : Tree Nat := .node 1 s0_n1142 s0_n1116
theorem s0_p49 (x : Nat → Bool) : add (s0_n1099.eval x) (bn40.eval x) = (s0_n1145.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn1.eval x) (bn9.eval x) (s0_n1142.eval x) (s0_n1116.eval x) (s0_p46 x) (s0_p15 x)
def s0_n1146 : Tree Nat := .node 2 s0_n1145 s0_n1119
theorem s0_p50 (x : Nat → Bool) : add (s0_n1103.eval x) (bn41.eval x) = (s0_n1146.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn40.eval x) (bn13.eval x) (s0_n1145.eval x) (s0_n1119.eval x) (s0_p49 x) (s0_p20 x)
def s0_n1147 : Tree Nat := .node 3 s0_n1144 s0_n1146
theorem s0_p51 (x : Nat → Bool) : add (s0_n1103.eval x) (bn42.eval x) = (s0_n1147.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn39.eval x) (bn41.eval x) (s0_n1144.eval x) (s0_n1146.eval x) (s0_p48 x) (s0_p50 x)
def s0_n1148 : Tree Nat := .node 4 s0_n1138 s0_n1147
theorem s0_p52 (x : Nat → Bool) : add (s0_n1103.eval x) (bn43.eval x) = (s0_n1148.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn34.eval x) (bn42.eval x) (s0_n1138.eval x) (s0_n1147.eval x) (s0_p41 x) (s0_p51 x)
def s0_n1149 : Tree Nat := .node 5 s0_n1139 s0_n1148
theorem s0_p53 (x : Nat → Bool) : add (s0_n1103.eval x) (bn44.eval x) = (s0_n1149.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn35.eval x) (bn43.eval x) (s0_n1139.eval x) (s0_n1148.eval x) (s0_p42 x) (s0_p52 x)
theorem s0_p54 (x : Nat → Bool) : add (s0_n1096.eval x) (bn0.eval x) = (s0_n1096.eval x) := Int.add_zero _
def s0_n1150 : Tree Nat := .leaf (48)
theorem s0_p55 (x : Nat → Bool) : add (s0_n1095.eval x) (bn45.eval x) = (s0_n1150.eval x) := rfl
def s0_n1151 : Tree Nat := .node 0 s0_n1150 s0_n1114
theorem s0_p56 (x : Nat → Bool) : add (s0_n1098.eval x) (bn46.eval x) = (s0_n1151.eval x) := merge add true true true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn45.eval x) (bn24.eval x) (s0_n1150.eval x) (s0_n1114.eval x) (s0_p55 x) (s0_p31 x)
def s0_n1152 : Tree Nat := .node 1 s0_n1096 s0_n1151
theorem s0_p57 (x : Nat → Bool) : add (s0_n1099.eval x) (bn47.eval x) = (s0_n1152.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn0.eval x) (bn46.eval x) (s0_n1096.eval x) (s0_n1151.eval x) (s0_p54 x) (s0_p56 x)
def s0_n1153 : Tree Nat := .leaf (93)
theorem s0_p58 (x : Nat → Bool) : add (s0_n1097.eval x) (bn48.eval x) = (s0_n1153.eval x) := rfl
def s0_n1154 : Tree Nat := .node 0 s0_n1150 s0_n1153
theorem s0_p59 (x : Nat → Bool) : add (s0_n1098.eval x) (bn49.eval x) = (s0_n1154.eval x) := merge add true true true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn45.eval x) (bn48.eval x) (s0_n1150.eval x) (s0_n1153.eval x) (s0_p55 x) (s0_p58 x)
theorem s0_p60 (x : Nat → Bool) : add (s0_n1097.eval x) (bn50.eval x) = (s0_n1124.eval x) := rfl
def s0_n1155 : Tree Nat := .leaf (138)
theorem s0_p61 (x : Nat → Bool) : add (s0_n1100.eval x) (bn50.eval x) = (s0_n1155.eval x) := rfl
def s0_n1156 : Tree Nat := .node 0 s0_n1124 s0_n1155
theorem s0_p62 (x : Nat → Bool) : add (s0_n1101.eval x) (bn50.eval x) = (s0_n1156.eval x) := merge add true false true (x 0) (s0_n1097.eval x) (s0_n1100.eval x) (bn50.eval x) (bn50.eval x) (s0_n1124.eval x) (s0_n1155.eval x) (s0_p60 x) (s0_p61 x)
def s0_n1157 : Tree Nat := .node 1 s0_n1154 s0_n1156
theorem s0_p63 (x : Nat → Bool) : add (s0_n1102.eval x) (bn51.eval x) = (s0_n1157.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn49.eval x) (bn50.eval x) (s0_n1154.eval x) (s0_n1156.eval x) (s0_p59 x) (s0_p62 x)
def s0_n1158 : Tree Nat := .node 2 s0_n1152 s0_n1157
theorem s0_p64 (x : Nat → Bool) : add (s0_n1103.eval x) (bn52.eval x) = (s0_n1158.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn47.eval x) (bn51.eval x) (s0_n1152.eval x) (s0_n1157.eval x) (s0_p57 x) (s0_p63 x)
theorem s0_p65 (x : Nat → Bool) : add (s0_n1095.eval x) (bn53.eval x) = (bn1.eval x) := rfl
def s0_n1159 : Tree Nat := .node 0 bn1 s0_n1114
theorem s0_p66 (x : Nat → Bool) : add (s0_n1098.eval x) (bn54.eval x) = (s0_n1159.eval x) := merge add true true true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn53.eval x) (bn24.eval x) (bn1.eval x) (s0_n1114.eval x) (s0_p65 x) (s0_p31 x)
def s0_n1160 : Tree Nat := .node 1 s0_n1096 s0_n1159
theorem s0_p67 (x : Nat → Bool) : add (s0_n1099.eval x) (bn55.eval x) = (s0_n1160.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn0.eval x) (bn54.eval x) (s0_n1096.eval x) (s0_n1159.eval x) (s0_p54 x) (s0_p66 x)
def s0_n1161 : Tree Nat := .node 1 s0_n1159 s0_n1156
theorem s0_p68 (x : Nat → Bool) : add (s0_n1102.eval x) (bn56.eval x) = (s0_n1161.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn54.eval x) (bn50.eval x) (s0_n1159.eval x) (s0_n1156.eval x) (s0_p66 x) (s0_p62 x)
def s0_n1162 : Tree Nat := .node 2 s0_n1160 s0_n1161
theorem s0_p69 (x : Nat → Bool) : add (s0_n1103.eval x) (bn57.eval x) = (s0_n1162.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn55.eval x) (bn56.eval x) (s0_n1160.eval x) (s0_n1161.eval x) (s0_p67 x) (s0_p68 x)
def s0_n1163 : Tree Nat := .node 3 s0_n1158 s0_n1162
theorem s0_p70 (x : Nat → Bool) : add (s0_n1103.eval x) (bn58.eval x) = (s0_n1163.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn52.eval x) (bn57.eval x) (s0_n1158.eval x) (s0_n1162.eval x) (s0_p64 x) (s0_p69 x)
theorem s0_p71 (x : Nat → Bool) : add (bn0.eval x) (bn3.eval x) = (bn3.eval x) := rfl
def s0_n1164 : Tree Nat := .node 0 bn3 s0_n1124
theorem s0_p72 (x : Nat → Bool) : add (s0_n1096.eval x) (bn59.eval x) = (s0_n1164.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn3.eval x) (bn18.eval x) (bn3.eval x) (s0_n1124.eval x) (s0_p71 x) (s0_p25 x)
def s0_n1165 : Tree Nat := .node 1 s0_n1164 s0_n1128
theorem s0_p73 (x : Nat → Bool) : add (s0_n1099.eval x) (bn60.eval x) = (s0_n1165.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn59.eval x) (bn22.eval x) (s0_n1164.eval x) (s0_n1128.eval x) (s0_p72 x) (s0_p29 x)
def s0_n1166 : Tree Nat := .node 2 s0_n1165 s0_n1131
theorem s0_p74 (x : Nat → Bool) : add (s0_n1103.eval x) (bn61.eval x) = (s0_n1166.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn60.eval x) (bn27.eval x) (s0_n1165.eval x) (s0_n1131.eval x) (s0_p73 x) (s0_p34 x)
def s0_n1167 : Tree Nat := .node 0 bn3 s0_n1106
theorem s0_p75 (x : Nat → Bool) : add (s0_n1096.eval x) (bn3.eval x) = (s0_n1167.eval x) := merge add true false true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn3.eval x) (bn3.eval x) (bn3.eval x) (s0_n1106.eval x) (s0_p71 x) (s0_p4 x)
def s0_n1168 : Tree Nat := .node 1 s0_n1167 s0_n1134
theorem s0_p76 (x : Nat → Bool) : add (s0_n1099.eval x) (bn62.eval x) = (s0_n1168.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn3.eval x) (bn30.eval x) (s0_n1167.eval x) (s0_n1134.eval x) (s0_p75 x) (s0_p37 x)
def s0_n1169 : Tree Nat := .node 2 s0_n1168 s0_n1136
theorem s0_p77 (x : Nat → Bool) : add (s0_n1103.eval x) (bn63.eval x) = (s0_n1169.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn62.eval x) (bn32.eval x) (s0_n1168.eval x) (s0_n1136.eval x) (s0_p76 x) (s0_p39 x)
def s0_n1170 : Tree Nat := .node 3 s0_n1166 s0_n1169
theorem s0_p78 (x : Nat → Bool) : add (s0_n1103.eval x) (bn64.eval x) = (s0_n1170.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn61.eval x) (bn63.eval x) (s0_n1166.eval x) (s0_n1169.eval x) (s0_p74 x) (s0_p77 x)
def s0_n1171 : Tree Nat := .node 4 s0_n1163 s0_n1170
theorem s0_p79 (x : Nat → Bool) : add (s0_n1103.eval x) (bn65.eval x) = (s0_n1171.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn58.eval x) (bn64.eval x) (s0_n1163.eval x) (s0_n1170.eval x) (s0_p70 x) (s0_p78 x)
def s0_n1172 : Tree Nat := .leaf (54)
theorem s0_p80 (x : Nat → Bool) : add (s0_n1095.eval x) (bn21.eval x) = (s0_n1172.eval x) := rfl
def s0_n1173 : Tree Nat := .node 0 s0_n1172 s0_n1127
theorem s0_p81 (x : Nat → Bool) : add (s0_n1098.eval x) (bn21.eval x) = (s0_n1173.eval x) := merge add true false true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn21.eval x) (bn21.eval x) (s0_n1172.eval x) (s0_n1127.eval x) (s0_p80 x) (s0_p28 x)
def s0_n1174 : Tree Nat := .node 1 s0_n1125 s0_n1173
theorem s0_p82 (x : Nat → Bool) : add (s0_n1099.eval x) (bn66.eval x) = (s0_n1174.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn19.eval x) (bn21.eval x) (s0_n1125.eval x) (s0_n1173.eval x) (s0_p26 x) (s0_p81 x)
def s0_n1175 : Tree Nat := .node 1 s0_n1173 s0_n1130
theorem s0_p83 (x : Nat → Bool) : add (s0_n1102.eval x) (bn67.eval x) = (s0_n1175.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn21.eval x) (bn26.eval x) (s0_n1173.eval x) (s0_n1130.eval x) (s0_p81 x) (s0_p33 x)
def s0_n1176 : Tree Nat := .node 2 s0_n1174 s0_n1175
theorem s0_p84 (x : Nat → Bool) : add (s0_n1103.eval x) (bn68.eval x) = (s0_n1176.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn66.eval x) (bn67.eval x) (s0_n1174.eval x) (s0_n1175.eval x) (s0_p82 x) (s0_p83 x)
def s0_n1177 : Tree Nat := .node 3 s0_n1176 s0_n1137
theorem s0_p85 (x : Nat → Bool) : add (s0_n1103.eval x) (bn69.eval x) = (s0_n1177.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn68.eval x) (bn33.eval x) (s0_n1176.eval x) (s0_n1137.eval x) (s0_p84 x) (s0_p40 x)
theorem s0_p86 (x : Nat → Bool) : add (bn0.eval x) (bn70.eval x) = (bn70.eval x) := rfl
def s0_n1178 : Tree Nat := .node 0 bn70 s0_n1104
theorem s0_p87 (x : Nat → Bool) : add (s0_n1096.eval x) (bn71.eval x) = (s0_n1178.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn70.eval x) (bn1.eval x) (bn70.eval x) (s0_n1104.eval x) (s0_p86 x) (s0_p2 x)
def s0_n1179 : Tree Nat := .node 1 s0_n1178 s0_n1108
theorem s0_p88 (x : Nat → Bool) : add (s0_n1099.eval x) (bn72.eval x) = (s0_n1179.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn71.eval x) (bn3.eval x) (s0_n1178.eval x) (s0_n1108.eval x) (s0_p87 x) (s0_p6 x)
def s0_n1180 : Tree Nat := .node 2 s0_n1179 s0_n1112
theorem s0_p89 (x : Nat → Bool) : add (s0_n1103.eval x) (bn73.eval x) = (s0_n1180.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn72.eval x) (bn7.eval x) (s0_n1179.eval x) (s0_n1112.eval x) (s0_p88 x) (s0_p11 x)
def s0_n1181 : Tree Nat := .node 3 s0_n1180 s0_n1146
theorem s0_p90 (x : Nat → Bool) : add (s0_n1103.eval x) (bn74.eval x) = (s0_n1181.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn73.eval x) (bn41.eval x) (s0_n1180.eval x) (s0_n1146.eval x) (s0_p89 x) (s0_p50 x)
def s0_n1182 : Tree Nat := .node 4 s0_n1177 s0_n1181
theorem s0_p91 (x : Nat → Bool) : add (s0_n1103.eval x) (bn75.eval x) = (s0_n1182.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn69.eval x) (bn74.eval x) (s0_n1177.eval x) (s0_n1181.eval x) (s0_p85 x) (s0_p90 x)
def s0_n1183 : Tree Nat := .node 5 s0_n1171 s0_n1182
theorem s0_p92 (x : Nat → Bool) : add (s0_n1103.eval x) (bn76.eval x) = (s0_n1183.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn65.eval x) (bn75.eval x) (s0_n1171.eval x) (s0_n1182.eval x) (s0_p79 x) (s0_p91 x)
def s0_n1184 : Tree Nat := .node 6 s0_n1149 s0_n1183
theorem s0_p93 (x : Nat → Bool) : add (s0_n1103.eval x) (bn77.eval x) = (s0_n1184.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn44.eval x) (bn76.eval x) (s0_n1149.eval x) (s0_n1183.eval x) (s0_p53 x) (s0_p92 x)
def s0_n1185 : Tree Nat := .node 7 s0_n1141 s0_n1184
theorem s0_p94 (x : Nat → Bool) : add (s0_n1103.eval x) (bn78.eval x) = (s0_n1185.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn37.eval x) (bn77.eval x) (s0_n1141.eval x) (s0_n1184.eval x) (s0_p44 x) (s0_p93 x)
def s0_n1186 : Tree Nat := .leaf (123)
theorem s0_p95 (x : Nat → Bool) : add (s0_n1100.eval x) (bn79.eval x) = (s0_n1186.eval x) := rfl
def s0_n1187 : Tree Nat := .node 0 s0_n1124 s0_n1186
theorem s0_p96 (x : Nat → Bool) : add (s0_n1101.eval x) (bn80.eval x) = (s0_n1187.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1100.eval x) (bn50.eval x) (bn79.eval x) (s0_n1124.eval x) (s0_n1186.eval x) (s0_p60 x) (s0_p95 x)
def s0_n1188 : Tree Nat := .node 1 s0_n1151 s0_n1187
theorem s0_p97 (x : Nat → Bool) : add (s0_n1102.eval x) (bn81.eval x) = (s0_n1188.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn46.eval x) (bn80.eval x) (s0_n1151.eval x) (s0_n1187.eval x) (s0_p56 x) (s0_p96 x)
def s0_n1189 : Tree Nat := .node 2 s0_n1152 s0_n1188
theorem s0_p98 (x : Nat → Bool) : add (s0_n1103.eval x) (bn82.eval x) = (s0_n1189.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn47.eval x) (bn81.eval x) (s0_n1152.eval x) (s0_n1188.eval x) (s0_p57 x) (s0_p97 x)
def s0_n1190 : Tree Nat := .node 3 s0_n1189 s0_n1162
theorem s0_p99 (x : Nat → Bool) : add (s0_n1103.eval x) (bn83.eval x) = (s0_n1190.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn82.eval x) (bn57.eval x) (s0_n1189.eval x) (s0_n1162.eval x) (s0_p98 x) (s0_p69 x)
def s0_n1191 : Tree Nat := .node 4 s0_n1190 s0_n1170
theorem s0_p100 (x : Nat → Bool) : add (s0_n1103.eval x) (bn84.eval x) = (s0_n1191.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn83.eval x) (bn64.eval x) (s0_n1190.eval x) (s0_n1170.eval x) (s0_p99 x) (s0_p78 x)
def s0_n1192 : Tree Nat := .node 0 s0_n1114 s0_n1127
theorem s0_p101 (x : Nat → Bool) : add (s0_n1098.eval x) (bn85.eval x) = (s0_n1192.eval x) := merge add true true true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn9.eval x) (bn21.eval x) (s0_n1114.eval x) (s0_n1127.eval x) (s0_p13 x) (s0_p28 x)
def s0_n1193 : Tree Nat := .node 1 s0_n1178 s0_n1192
theorem s0_p102 (x : Nat → Bool) : add (s0_n1099.eval x) (bn86.eval x) = (s0_n1193.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn71.eval x) (bn85.eval x) (s0_n1178.eval x) (s0_n1192.eval x) (s0_p87 x) (s0_p101 x)
def s0_n1194 : Tree Nat := .node 2 s0_n1193 s0_n1119
theorem s0_p103 (x : Nat → Bool) : add (s0_n1103.eval x) (bn87.eval x) = (s0_n1194.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn86.eval x) (bn13.eval x) (s0_n1193.eval x) (s0_n1119.eval x) (s0_p102 x) (s0_p20 x)
def s0_n1195 : Tree Nat := .node 3 s0_n1144 s0_n1194
theorem s0_p104 (x : Nat → Bool) : add (s0_n1103.eval x) (bn88.eval x) = (s0_n1195.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn39.eval x) (bn87.eval x) (s0_n1144.eval x) (s0_n1194.eval x) (s0_p48 x) (s0_p103 x)
def s0_n1196 : Tree Nat := .node 4 s0_n1177 s0_n1195
theorem s0_p105 (x : Nat → Bool) : add (s0_n1103.eval x) (bn89.eval x) = (s0_n1196.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn69.eval x) (bn88.eval x) (s0_n1177.eval x) (s0_n1195.eval x) (s0_p85 x) (s0_p104 x)
def s0_n1197 : Tree Nat := .node 5 s0_n1191 s0_n1196
theorem s0_p106 (x : Nat → Bool) : add (s0_n1103.eval x) (bn90.eval x) = (s0_n1197.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn84.eval x) (bn89.eval x) (s0_n1191.eval x) (s0_n1196.eval x) (s0_p100 x) (s0_p105 x)
def s0_n1198 : Tree Nat := .node 6 s0_n1149 s0_n1197
theorem s0_p107 (x : Nat → Bool) : add (s0_n1103.eval x) (bn91.eval x) = (s0_n1198.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn44.eval x) (bn90.eval x) (s0_n1149.eval x) (s0_n1197.eval x) (s0_p53 x) (s0_p106 x)
def s0_n1199 : Tree Nat := .node 7 s0_n1141 s0_n1198
theorem s0_p108 (x : Nat → Bool) : add (s0_n1103.eval x) (bn92.eval x) = (s0_n1199.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn37.eval x) (bn91.eval x) (s0_n1141.eval x) (s0_n1198.eval x) (s0_p44 x) (s0_p107 x)
def s0_n1200 : Tree Nat := .node 8 s0_n1185 s0_n1199
theorem s0_p109 (x : Nat → Bool) : add (s0_n1103.eval x) (bn93.eval x) = (s0_n1200.eval x) := merge add false true true (x 8) (s0_n1103.eval x) (s0_n1103.eval x) (bn78.eval x) (bn92.eval x) (s0_n1185.eval x) (s0_n1199.eval x) (s0_p94 x) (s0_p108 x)
def s0_n1201 : Tree Nat := .node 4 s0_n1138 s0_n1121
theorem s0_p110 (x : Nat → Bool) : add (s0_n1103.eval x) (bn94.eval x) = (s0_n1201.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn34.eval x) (bn15.eval x) (s0_n1138.eval x) (s0_n1121.eval x) (s0_p41 x) (s0_p22 x)
def s0_n1202 : Tree Nat := .node 5 s0_n1103 s0_n1201
theorem s0_p111 (x : Nat → Bool) : add (s0_n1103.eval x) (bn95.eval x) = (s0_n1202.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn0.eval x) (bn94.eval x) (s0_n1103.eval x) (s0_n1201.eval x) (s0_p0 x) (s0_p110 x)
def s0_n1203 : Tree Nat := .node 1 s0_n1151 s0_n1156
theorem s0_p112 (x : Nat → Bool) : add (s0_n1102.eval x) (bn96.eval x) = (s0_n1203.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn46.eval x) (bn50.eval x) (s0_n1151.eval x) (s0_n1156.eval x) (s0_p56 x) (s0_p62 x)
def s0_n1204 : Tree Nat := .node 2 s0_n1152 s0_n1203
theorem s0_p113 (x : Nat → Bool) : add (s0_n1103.eval x) (bn97.eval x) = (s0_n1204.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn47.eval x) (bn96.eval x) (s0_n1152.eval x) (s0_n1203.eval x) (s0_p57 x) (s0_p112 x)
def s0_n1205 : Tree Nat := .node 3 s0_n1204 s0_n1162
theorem s0_p114 (x : Nat → Bool) : add (s0_n1103.eval x) (bn98.eval x) = (s0_n1205.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn97.eval x) (bn57.eval x) (s0_n1204.eval x) (s0_n1162.eval x) (s0_p113 x) (s0_p69 x)
def s0_n1206 : Tree Nat := .node 4 s0_n1205 s0_n1177
theorem s0_p115 (x : Nat → Bool) : add (s0_n1103.eval x) (bn99.eval x) = (s0_n1206.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn98.eval x) (bn69.eval x) (s0_n1205.eval x) (s0_n1177.eval x) (s0_p114 x) (s0_p85 x)
def s0_n1207 : Tree Nat := .node 4 s0_n1177 s0_n1121
theorem s0_p116 (x : Nat → Bool) : add (s0_n1103.eval x) (bn100.eval x) = (s0_n1207.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn69.eval x) (bn15.eval x) (s0_n1177.eval x) (s0_n1121.eval x) (s0_p85 x) (s0_p22 x)
def s0_n1208 : Tree Nat := .node 5 s0_n1206 s0_n1207
theorem s0_p117 (x : Nat → Bool) : add (s0_n1103.eval x) (bn101.eval x) = (s0_n1208.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn99.eval x) (bn100.eval x) (s0_n1206.eval x) (s0_n1207.eval x) (s0_p115 x) (s0_p116 x)
def s0_n1209 : Tree Nat := .node 6 s0_n1202 s0_n1208
theorem s0_p118 (x : Nat → Bool) : add (s0_n1103.eval x) (bn102.eval x) = (s0_n1209.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn95.eval x) (bn101.eval x) (s0_n1202.eval x) (s0_n1208.eval x) (s0_p111 x) (s0_p117 x)
theorem s0_p119 (x : Nat → Bool) : add (bn0.eval x) (bn103.eval x) = (bn103.eval x) := rfl
def s0_n1210 : Tree Nat := .node 0 bn103 s0_n1124
theorem s0_p120 (x : Nat → Bool) : add (s0_n1096.eval x) (bn104.eval x) = (s0_n1210.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn103.eval x) (bn18.eval x) (bn103.eval x) (s0_n1124.eval x) (s0_p119 x) (s0_p25 x)
def s0_n1211 : Tree Nat := .node 1 s0_n1210 s0_n1128
theorem s0_p121 (x : Nat → Bool) : add (s0_n1099.eval x) (bn105.eval x) = (s0_n1211.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn104.eval x) (bn22.eval x) (s0_n1210.eval x) (s0_n1128.eval x) (s0_p120 x) (s0_p29 x)
def s0_n1212 : Tree Nat := .leaf (142)
theorem s0_p122 (x : Nat → Bool) : add (s0_n1100.eval x) (bn106.eval x) = (s0_n1212.eval x) := rfl
def s0_n1213 : Tree Nat := .node 0 s0_n1114 s0_n1212
theorem s0_p123 (x : Nat → Bool) : add (s0_n1101.eval x) (bn107.eval x) = (s0_n1213.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1100.eval x) (bn24.eval x) (bn106.eval x) (s0_n1114.eval x) (s0_n1212.eval x) (s0_p31 x) (s0_p122 x)
def s0_n1214 : Tree Nat := .node 1 s0_n1128 s0_n1213
theorem s0_p124 (x : Nat → Bool) : add (s0_n1102.eval x) (bn108.eval x) = (s0_n1214.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn22.eval x) (bn107.eval x) (s0_n1128.eval x) (s0_n1213.eval x) (s0_p29 x) (s0_p123 x)
def s0_n1215 : Tree Nat := .node 2 s0_n1211 s0_n1214
theorem s0_p125 (x : Nat → Bool) : add (s0_n1103.eval x) (bn109.eval x) = (s0_n1215.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn105.eval x) (bn108.eval x) (s0_n1211.eval x) (s0_n1214.eval x) (s0_p121 x) (s0_p124 x)
def s0_n1216 : Tree Nat := .node 3 s0_n1215 s0_n1169
theorem s0_p126 (x : Nat → Bool) : add (s0_n1103.eval x) (bn110.eval x) = (s0_n1216.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn109.eval x) (bn63.eval x) (s0_n1215.eval x) (s0_n1169.eval x) (s0_p125 x) (s0_p77 x)
def s0_n1217 : Tree Nat := .node 4 s0_n1216 s0_n1147
theorem s0_p127 (x : Nat → Bool) : add (s0_n1103.eval x) (bn111.eval x) = (s0_n1217.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn110.eval x) (bn42.eval x) (s0_n1216.eval x) (s0_n1147.eval x) (s0_p126 x) (s0_p51 x)
def s0_n1218 : Tree Nat := .node 5 s0_n1206 s0_n1217
theorem s0_p128 (x : Nat → Bool) : add (s0_n1103.eval x) (bn112.eval x) = (s0_n1218.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn99.eval x) (bn111.eval x) (s0_n1206.eval x) (s0_n1217.eval x) (s0_p115 x) (s0_p127 x)
theorem s0_p129 (x : Nat → Bool) : add (s0_n1095.eval x) (bn24.eval x) = (bn9.eval x) := rfl
def s0_n1219 : Tree Nat := .node 0 bn9 s0_n1114
theorem s0_p130 (x : Nat → Bool) : add (s0_n1098.eval x) (bn24.eval x) = (s0_n1219.eval x) := merge add true false true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn24.eval x) (bn24.eval x) (bn9.eval x) (s0_n1114.eval x) (s0_p129 x) (s0_p31 x)
def s0_n1220 : Tree Nat := .node 1 s0_n1096 s0_n1219
theorem s0_p131 (x : Nat → Bool) : add (s0_n1099.eval x) (bn113.eval x) = (s0_n1220.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn0.eval x) (bn24.eval x) (s0_n1096.eval x) (s0_n1219.eval x) (s0_p54 x) (s0_p130 x)
def s0_n1221 : Tree Nat := .node 1 s0_n1219 s0_n1156
theorem s0_p132 (x : Nat → Bool) : add (s0_n1102.eval x) (bn114.eval x) = (s0_n1221.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn24.eval x) (bn50.eval x) (s0_n1219.eval x) (s0_n1156.eval x) (s0_p130 x) (s0_p62 x)
def s0_n1222 : Tree Nat := .node 2 s0_n1220 s0_n1221
theorem s0_p133 (x : Nat → Bool) : add (s0_n1103.eval x) (bn115.eval x) = (s0_n1222.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn113.eval x) (bn114.eval x) (s0_n1220.eval x) (s0_n1221.eval x) (s0_p131 x) (s0_p132 x)
def s0_n1223 : Tree Nat := .node 3 s0_n1222 s0_n1162
theorem s0_p134 (x : Nat → Bool) : add (s0_n1103.eval x) (bn116.eval x) = (s0_n1223.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn115.eval x) (bn57.eval x) (s0_n1222.eval x) (s0_n1162.eval x) (s0_p133 x) (s0_p69 x)
theorem s0_p135 (x : Nat → Bool) : add (bn0.eval x) (bn117.eval x) = (bn117.eval x) := rfl
def s0_n1224 : Tree Nat := .node 0 bn117 s0_n1124
theorem s0_p136 (x : Nat → Bool) : add (s0_n1096.eval x) (bn118.eval x) = (s0_n1224.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn117.eval x) (bn18.eval x) (bn117.eval x) (s0_n1124.eval x) (s0_p135 x) (s0_p25 x)
def s0_n1225 : Tree Nat := .node 1 s0_n1224 s0_n1173
theorem s0_p137 (x : Nat → Bool) : add (s0_n1099.eval x) (bn119.eval x) = (s0_n1225.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn118.eval x) (bn21.eval x) (s0_n1224.eval x) (s0_n1173.eval x) (s0_p136 x) (s0_p81 x)
def s0_n1226 : Tree Nat := .node 0 s0_n1172 s0_n1153
theorem s0_p138 (x : Nat → Bool) : add (s0_n1098.eval x) (bn120.eval x) = (s0_n1226.eval x) := merge add true true true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn21.eval x) (bn48.eval x) (s0_n1172.eval x) (s0_n1153.eval x) (s0_p80 x) (s0_p58 x)
def s0_n1227 : Tree Nat := .node 1 s0_n1226 s0_n1130
theorem s0_p139 (x : Nat → Bool) : add (s0_n1102.eval x) (bn121.eval x) = (s0_n1227.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn120.eval x) (bn26.eval x) (s0_n1226.eval x) (s0_n1130.eval x) (s0_p138 x) (s0_p33 x)
def s0_n1228 : Tree Nat := .node 2 s0_n1225 s0_n1227
theorem s0_p140 (x : Nat → Bool) : add (s0_n1103.eval x) (bn122.eval x) = (s0_n1228.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn119.eval x) (bn121.eval x) (s0_n1225.eval x) (s0_n1227.eval x) (s0_p137 x) (s0_p139 x)
def s0_n1229 : Tree Nat := .node 3 s0_n1228 s0_n1169
theorem s0_p141 (x : Nat → Bool) : add (s0_n1103.eval x) (bn123.eval x) = (s0_n1229.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn122.eval x) (bn63.eval x) (s0_n1228.eval x) (s0_n1169.eval x) (s0_p140 x) (s0_p77 x)
def s0_n1230 : Tree Nat := .node 4 s0_n1223 s0_n1229
theorem s0_p142 (x : Nat → Bool) : add (s0_n1103.eval x) (bn124.eval x) = (s0_n1230.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn116.eval x) (bn123.eval x) (s0_n1223.eval x) (s0_n1229.eval x) (s0_p134 x) (s0_p141 x)
def s0_n1231 : Tree Nat := .node 2 s0_n1225 s0_n1175
theorem s0_p143 (x : Nat → Bool) : add (s0_n1103.eval x) (bn125.eval x) = (s0_n1231.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn119.eval x) (bn67.eval x) (s0_n1225.eval x) (s0_n1175.eval x) (s0_p137 x) (s0_p83 x)
def s0_n1232 : Tree Nat := .node 3 s0_n1231 s0_n1169
theorem s0_p144 (x : Nat → Bool) : add (s0_n1103.eval x) (bn126.eval x) = (s0_n1232.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn125.eval x) (bn63.eval x) (s0_n1231.eval x) (s0_n1169.eval x) (s0_p143 x) (s0_p77 x)
def s0_n1233 : Tree Nat := .node 4 s0_n1232 s0_n1147
theorem s0_p145 (x : Nat → Bool) : add (s0_n1103.eval x) (bn127.eval x) = (s0_n1233.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn126.eval x) (bn42.eval x) (s0_n1232.eval x) (s0_n1147.eval x) (s0_p144 x) (s0_p51 x)
def s0_n1234 : Tree Nat := .node 5 s0_n1230 s0_n1233
theorem s0_p146 (x : Nat → Bool) : add (s0_n1103.eval x) (bn128.eval x) = (s0_n1234.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn124.eval x) (bn127.eval x) (s0_n1230.eval x) (s0_n1233.eval x) (s0_p142 x) (s0_p145 x)
def s0_n1235 : Tree Nat := .node 6 s0_n1218 s0_n1234
theorem s0_p147 (x : Nat → Bool) : add (s0_n1103.eval x) (bn129.eval x) = (s0_n1235.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn112.eval x) (bn128.eval x) (s0_n1218.eval x) (s0_n1234.eval x) (s0_p128 x) (s0_p146 x)
def s0_n1236 : Tree Nat := .node 7 s0_n1209 s0_n1235
theorem s0_p148 (x : Nat → Bool) : add (s0_n1103.eval x) (bn130.eval x) = (s0_n1236.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn102.eval x) (bn129.eval x) (s0_n1209.eval x) (s0_n1235.eval x) (s0_p118 x) (s0_p147 x)
def s0_n1237 : Tree Nat := .node 4 s0_n1170 s0_n1147
theorem s0_p149 (x : Nat → Bool) : add (s0_n1103.eval x) (bn131.eval x) = (s0_n1237.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn64.eval x) (bn42.eval x) (s0_n1170.eval x) (s0_n1147.eval x) (s0_p78 x) (s0_p51 x)
def s0_n1238 : Tree Nat := .node 5 s0_n1206 s0_n1237
theorem s0_p150 (x : Nat → Bool) : add (s0_n1103.eval x) (bn132.eval x) = (s0_n1238.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn99.eval x) (bn131.eval x) (s0_n1206.eval x) (s0_n1237.eval x) (s0_p115 x) (s0_p149 x)
def s0_n1239 : Tree Nat := .node 0 s0_n1114 s0_n1186
theorem s0_p151 (x : Nat → Bool) : add (s0_n1101.eval x) (bn133.eval x) = (s0_n1239.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1100.eval x) (bn24.eval x) (bn79.eval x) (s0_n1114.eval x) (s0_n1186.eval x) (s0_p31 x) (s0_p95 x)
def s0_n1240 : Tree Nat := .node 1 s0_n1173 s0_n1239
theorem s0_p152 (x : Nat → Bool) : add (s0_n1102.eval x) (bn134.eval x) = (s0_n1240.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn21.eval x) (bn133.eval x) (s0_n1173.eval x) (s0_n1239.eval x) (s0_p81 x) (s0_p151 x)
def s0_n1241 : Tree Nat := .node 2 s0_n1225 s0_n1240
theorem s0_p153 (x : Nat → Bool) : add (s0_n1103.eval x) (bn135.eval x) = (s0_n1241.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn119.eval x) (bn134.eval x) (s0_n1225.eval x) (s0_n1240.eval x) (s0_p137 x) (s0_p152 x)
def s0_n1242 : Tree Nat := .node 3 s0_n1241 s0_n1169
theorem s0_p154 (x : Nat → Bool) : add (s0_n1103.eval x) (bn136.eval x) = (s0_n1242.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn135.eval x) (bn63.eval x) (s0_n1241.eval x) (s0_n1169.eval x) (s0_p153 x) (s0_p77 x)
def s0_n1243 : Tree Nat := .node 4 s0_n1223 s0_n1242
theorem s0_p155 (x : Nat → Bool) : add (s0_n1103.eval x) (bn137.eval x) = (s0_n1243.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn116.eval x) (bn136.eval x) (s0_n1223.eval x) (s0_n1242.eval x) (s0_p134 x) (s0_p154 x)
def s0_n1244 : Tree Nat := .node 5 s0_n1243 s0_n1233
theorem s0_p156 (x : Nat → Bool) : add (s0_n1103.eval x) (bn138.eval x) = (s0_n1244.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn137.eval x) (bn127.eval x) (s0_n1243.eval x) (s0_n1233.eval x) (s0_p155 x) (s0_p145 x)
def s0_n1245 : Tree Nat := .node 6 s0_n1238 s0_n1244
theorem s0_p157 (x : Nat → Bool) : add (s0_n1103.eval x) (bn139.eval x) = (s0_n1245.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn132.eval x) (bn138.eval x) (s0_n1238.eval x) (s0_n1244.eval x) (s0_p150 x) (s0_p156 x)
def s0_n1246 : Tree Nat := .node 7 s0_n1209 s0_n1245
theorem s0_p158 (x : Nat → Bool) : add (s0_n1103.eval x) (bn140.eval x) = (s0_n1246.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn102.eval x) (bn139.eval x) (s0_n1209.eval x) (s0_n1245.eval x) (s0_p118 x) (s0_p157 x)
def s0_n1247 : Tree Nat := .node 8 s0_n1236 s0_n1246
theorem s0_p159 (x : Nat → Bool) : add (s0_n1103.eval x) (bn141.eval x) = (s0_n1247.eval x) := merge add false true true (x 8) (s0_n1103.eval x) (s0_n1103.eval x) (bn130.eval x) (bn140.eval x) (s0_n1236.eval x) (s0_n1246.eval x) (s0_p148 x) (s0_p158 x)
def s0_n1248 : Tree Nat := .node 9 s0_n1200 s0_n1247
theorem s0_p160 (x : Nat → Bool) : add (s0_n1103.eval x) (bn142.eval x) = (s0_n1248.eval x) := merge add false true true (x 9) (s0_n1103.eval x) (s0_n1103.eval x) (bn93.eval x) (bn141.eval x) (s0_n1200.eval x) (s0_n1247.eval x) (s0_p109 x) (s0_p159 x)
def s0_n1249 : Tree Nat := .leaf (63)
theorem s0_p161 (x : Nat → Bool) : add (s0_n1095.eval x) (bn143.eval x) = (s0_n1249.eval x) := rfl
def s0_n1250 : Tree Nat := .node 0 s0_n1249 s0_n1127
theorem s0_p162 (x : Nat → Bool) : add (s0_n1098.eval x) (bn144.eval x) = (s0_n1250.eval x) := merge add true true true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn143.eval x) (bn21.eval x) (s0_n1249.eval x) (s0_n1127.eval x) (s0_p161 x) (s0_p28 x)
def s0_n1251 : Tree Nat := .node 1 s0_n1250 s0_n1130
theorem s0_p163 (x : Nat → Bool) : add (s0_n1102.eval x) (bn145.eval x) = (s0_n1251.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn144.eval x) (bn26.eval x) (s0_n1250.eval x) (s0_n1130.eval x) (s0_p162 x) (s0_p33 x)
def s0_n1252 : Tree Nat := .node 2 s0_n1129 s0_n1251
theorem s0_p164 (x : Nat → Bool) : add (s0_n1103.eval x) (bn146.eval x) = (s0_n1252.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn23.eval x) (bn145.eval x) (s0_n1129.eval x) (s0_n1251.eval x) (s0_p30 x) (s0_p163 x)
def s0_n1253 : Tree Nat := .node 3 s0_n1252 s0_n1137
theorem s0_p165 (x : Nat → Bool) : add (s0_n1103.eval x) (bn147.eval x) = (s0_n1253.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn146.eval x) (bn33.eval x) (s0_n1252.eval x) (s0_n1137.eval x) (s0_p164 x) (s0_p40 x)
def s0_n1254 : Tree Nat := .node 4 s0_n1103 s0_n1253
theorem s0_p166 (x : Nat → Bool) : add (s0_n1103.eval x) (bn148.eval x) = (s0_n1254.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn0.eval x) (bn147.eval x) (s0_n1103.eval x) (s0_n1253.eval x) (s0_p0 x) (s0_p165 x)
def s0_n1255 : Tree Nat := .node 5 s0_n1254 s0_n1148
theorem s0_p167 (x : Nat → Bool) : add (s0_n1103.eval x) (bn149.eval x) = (s0_n1255.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn148.eval x) (bn43.eval x) (s0_n1254.eval x) (s0_n1148.eval x) (s0_p166 x) (s0_p52 x)
def s0_n1256 : Tree Nat := .node 0 bn1 s0_n1153
theorem s0_p168 (x : Nat → Bool) : add (s0_n1098.eval x) (bn150.eval x) = (s0_n1256.eval x) := merge add true true true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn53.eval x) (bn48.eval x) (bn1.eval x) (s0_n1153.eval x) (s0_p65 x) (s0_p58 x)
def s0_n1257 : Tree Nat := .node 1 s0_n1256 s0_n1156
theorem s0_p169 (x : Nat → Bool) : add (s0_n1102.eval x) (bn151.eval x) = (s0_n1257.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn150.eval x) (bn50.eval x) (s0_n1256.eval x) (s0_n1156.eval x) (s0_p168 x) (s0_p62 x)
def s0_n1258 : Tree Nat := .node 2 s0_n1160 s0_n1257
theorem s0_p170 (x : Nat → Bool) : add (s0_n1103.eval x) (bn152.eval x) = (s0_n1258.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn55.eval x) (bn151.eval x) (s0_n1160.eval x) (s0_n1257.eval x) (s0_p67 x) (s0_p169 x)
def s0_n1259 : Tree Nat := .node 3 s0_n1204 s0_n1258
theorem s0_p171 (x : Nat → Bool) : add (s0_n1103.eval x) (bn153.eval x) = (s0_n1259.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn97.eval x) (bn152.eval x) (s0_n1204.eval x) (s0_n1258.eval x) (s0_p113 x) (s0_p170 x)
def s0_n1260 : Tree Nat := .node 4 s0_n1259 s0_n1170
theorem s0_p172 (x : Nat → Bool) : add (s0_n1103.eval x) (bn154.eval x) = (s0_n1260.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn153.eval x) (bn64.eval x) (s0_n1259.eval x) (s0_n1170.eval x) (s0_p171 x) (s0_p78 x)
def s0_n1261 : Tree Nat := .node 0 s0_n1249 s0_n1107
theorem s0_p173 (x : Nat → Bool) : add (s0_n1098.eval x) (bn155.eval x) = (s0_n1261.eval x) := merge add true true true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn143.eval x) (bn3.eval x) (s0_n1249.eval x) (s0_n1107.eval x) (s0_p161 x) (s0_p5 x)
def s0_n1262 : Tree Nat := .node 1 s0_n1261 s0_n1111
theorem s0_p174 (x : Nat → Bool) : add (s0_n1102.eval x) (bn156.eval x) = (s0_n1262.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn155.eval x) (bn6.eval x) (s0_n1261.eval x) (s0_n1111.eval x) (s0_p173 x) (s0_p10 x)
def s0_n1263 : Tree Nat := .node 2 s0_n1143 s0_n1262
theorem s0_p175 (x : Nat → Bool) : add (s0_n1103.eval x) (bn157.eval x) = (s0_n1263.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn38.eval x) (bn156.eval x) (s0_n1143.eval x) (s0_n1262.eval x) (s0_p47 x) (s0_p174 x)
def s0_n1264 : Tree Nat := .node 3 s0_n1263 s0_n1146
theorem s0_p176 (x : Nat → Bool) : add (s0_n1103.eval x) (bn158.eval x) = (s0_n1264.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn157.eval x) (bn41.eval x) (s0_n1263.eval x) (s0_n1146.eval x) (s0_p175 x) (s0_p50 x)
def s0_n1265 : Tree Nat := .node 4 s0_n1177 s0_n1264
theorem s0_p177 (x : Nat → Bool) : add (s0_n1103.eval x) (bn159.eval x) = (s0_n1265.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn69.eval x) (bn158.eval x) (s0_n1177.eval x) (s0_n1264.eval x) (s0_p85 x) (s0_p176 x)
def s0_n1266 : Tree Nat := .node 5 s0_n1260 s0_n1265
theorem s0_p178 (x : Nat → Bool) : add (s0_n1103.eval x) (bn160.eval x) = (s0_n1266.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn154.eval x) (bn159.eval x) (s0_n1260.eval x) (s0_n1265.eval x) (s0_p172 x) (s0_p177 x)
def s0_n1267 : Tree Nat := .node 6 s0_n1255 s0_n1266
theorem s0_p179 (x : Nat → Bool) : add (s0_n1103.eval x) (bn161.eval x) = (s0_n1267.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn149.eval x) (bn160.eval x) (s0_n1255.eval x) (s0_n1266.eval x) (s0_p167 x) (s0_p178 x)
def s0_n1268 : Tree Nat := .node 7 s0_n1141 s0_n1267
theorem s0_p180 (x : Nat → Bool) : add (s0_n1103.eval x) (bn162.eval x) = (s0_n1268.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn37.eval x) (bn161.eval x) (s0_n1141.eval x) (s0_n1267.eval x) (s0_p44 x) (s0_p179 x)
def s0_n1269 : Tree Nat := .node 0 s0_n1249 s0_n1097
theorem s0_p181 (x : Nat → Bool) : add (s0_n1098.eval x) (bn163.eval x) = (s0_n1269.eval x) := merge add true true true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn143.eval x) (bn0.eval x) (s0_n1249.eval x) (s0_n1097.eval x) (s0_p161 x) (s0_p8 x)
def s0_n1270 : Tree Nat := .node 1 s0_n1269 s0_n1130
theorem s0_p182 (x : Nat → Bool) : add (s0_n1102.eval x) (bn164.eval x) = (s0_n1270.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn163.eval x) (bn26.eval x) (s0_n1269.eval x) (s0_n1130.eval x) (s0_p181 x) (s0_p33 x)
def s0_n1271 : Tree Nat := .node 2 s0_n1135 s0_n1270
theorem s0_p183 (x : Nat → Bool) : add (s0_n1103.eval x) (bn165.eval x) = (s0_n1271.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn31.eval x) (bn164.eval x) (s0_n1135.eval x) (s0_n1270.eval x) (s0_p38 x) (s0_p182 x)
def s0_n1272 : Tree Nat := .node 3 s0_n1132 s0_n1271
theorem s0_p184 (x : Nat → Bool) : add (s0_n1103.eval x) (bn166.eval x) = (s0_n1272.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn28.eval x) (bn165.eval x) (s0_n1132.eval x) (s0_n1271.eval x) (s0_p35 x) (s0_p183 x)
def s0_n1273 : Tree Nat := .node 4 s0_n1103 s0_n1272
theorem s0_p185 (x : Nat → Bool) : add (s0_n1103.eval x) (bn167.eval x) = (s0_n1273.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn0.eval x) (bn166.eval x) (s0_n1103.eval x) (s0_n1272.eval x) (s0_p0 x) (s0_p184 x)
def s0_n1274 : Tree Nat := .node 5 s0_n1273 s0_n1148
theorem s0_p186 (x : Nat → Bool) : add (s0_n1103.eval x) (bn168.eval x) = (s0_n1274.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn167.eval x) (bn43.eval x) (s0_n1273.eval x) (s0_n1148.eval x) (s0_p185 x) (s0_p52 x)
def s0_n1275 : Tree Nat := .node 1 s0_n1159 s0_n1187
theorem s0_p187 (x : Nat → Bool) : add (s0_n1102.eval x) (bn169.eval x) = (s0_n1275.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn54.eval x) (bn80.eval x) (s0_n1159.eval x) (s0_n1187.eval x) (s0_p66 x) (s0_p96 x)
def s0_n1276 : Tree Nat := .node 2 s0_n1160 s0_n1275
theorem s0_p188 (x : Nat → Bool) : add (s0_n1103.eval x) (bn170.eval x) = (s0_n1276.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn55.eval x) (bn169.eval x) (s0_n1160.eval x) (s0_n1275.eval x) (s0_p67 x) (s0_p187 x)
def s0_n1277 : Tree Nat := .node 3 s0_n1204 s0_n1276
theorem s0_p189 (x : Nat → Bool) : add (s0_n1103.eval x) (bn171.eval x) = (s0_n1277.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn97.eval x) (bn170.eval x) (s0_n1204.eval x) (s0_n1276.eval x) (s0_p113 x) (s0_p188 x)
def s0_n1278 : Tree Nat := .node 4 s0_n1277 s0_n1170
theorem s0_p190 (x : Nat → Bool) : add (s0_n1103.eval x) (bn172.eval x) = (s0_n1278.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn171.eval x) (bn64.eval x) (s0_n1277.eval x) (s0_n1170.eval x) (s0_p189 x) (s0_p78 x)
def s0_n1279 : Tree Nat := .node 0 s0_n1249 s0_n1115
theorem s0_p191 (x : Nat → Bool) : add (s0_n1098.eval x) (bn173.eval x) = (s0_n1279.eval x) := merge add true true true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn143.eval x) (bn9.eval x) (s0_n1249.eval x) (s0_n1115.eval x) (s0_p161 x) (s0_p14 x)
def s0_n1280 : Tree Nat := .node 1 s0_n1279 s0_n1118
theorem s0_p192 (x : Nat → Bool) : add (s0_n1102.eval x) (bn174.eval x) = (s0_n1280.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn173.eval x) (bn12.eval x) (s0_n1279.eval x) (s0_n1118.eval x) (s0_p191 x) (s0_p19 x)
def s0_n1281 : Tree Nat := .node 2 s0_n1145 s0_n1280
theorem s0_p193 (x : Nat → Bool) : add (s0_n1103.eval x) (bn175.eval x) = (s0_n1281.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn40.eval x) (bn174.eval x) (s0_n1145.eval x) (s0_n1280.eval x) (s0_p49 x) (s0_p192 x)
def s0_n1282 : Tree Nat := .node 3 s0_n1144 s0_n1281
theorem s0_p194 (x : Nat → Bool) : add (s0_n1103.eval x) (bn176.eval x) = (s0_n1282.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn39.eval x) (bn175.eval x) (s0_n1144.eval x) (s0_n1281.eval x) (s0_p48 x) (s0_p193 x)
def s0_n1283 : Tree Nat := .node 4 s0_n1177 s0_n1282
theorem s0_p195 (x : Nat → Bool) : add (s0_n1103.eval x) (bn177.eval x) = (s0_n1283.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn69.eval x) (bn176.eval x) (s0_n1177.eval x) (s0_n1282.eval x) (s0_p85 x) (s0_p194 x)
def s0_n1284 : Tree Nat := .node 5 s0_n1278 s0_n1283
theorem s0_p196 (x : Nat → Bool) : add (s0_n1103.eval x) (bn178.eval x) = (s0_n1284.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn172.eval x) (bn177.eval x) (s0_n1278.eval x) (s0_n1283.eval x) (s0_p190 x) (s0_p195 x)
def s0_n1285 : Tree Nat := .node 6 s0_n1274 s0_n1284
theorem s0_p197 (x : Nat → Bool) : add (s0_n1103.eval x) (bn179.eval x) = (s0_n1285.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn168.eval x) (bn178.eval x) (s0_n1274.eval x) (s0_n1284.eval x) (s0_p186 x) (s0_p196 x)
def s0_n1286 : Tree Nat := .node 7 s0_n1141 s0_n1285
theorem s0_p198 (x : Nat → Bool) : add (s0_n1103.eval x) (bn180.eval x) = (s0_n1286.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn37.eval x) (bn179.eval x) (s0_n1141.eval x) (s0_n1285.eval x) (s0_p44 x) (s0_p197 x)
def s0_n1287 : Tree Nat := .node 8 s0_n1268 s0_n1286
theorem s0_p199 (x : Nat → Bool) : add (s0_n1103.eval x) (bn181.eval x) = (s0_n1287.eval x) := merge add false true true (x 8) (s0_n1103.eval x) (s0_n1103.eval x) (bn162.eval x) (bn180.eval x) (s0_n1268.eval x) (s0_n1286.eval x) (s0_p180 x) (s0_p198 x)
def s0_n1288 : Tree Nat := .node 4 s0_n1223 s0_n1232
theorem s0_p200 (x : Nat → Bool) : add (s0_n1103.eval x) (bn182.eval x) = (s0_n1288.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn116.eval x) (bn126.eval x) (s0_n1223.eval x) (s0_n1232.eval x) (s0_p134 x) (s0_p144 x)
def s0_n1289 : Tree Nat := .node 5 s0_n1288 s0_n1233
theorem s0_p201 (x : Nat → Bool) : add (s0_n1103.eval x) (bn183.eval x) = (s0_n1289.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn182.eval x) (bn127.eval x) (s0_n1288.eval x) (s0_n1233.eval x) (s0_p200 x) (s0_p145 x)
def s0_n1290 : Tree Nat := .node 6 s0_n1238 s0_n1289
theorem s0_p202 (x : Nat → Bool) : add (s0_n1103.eval x) (bn184.eval x) = (s0_n1290.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn132.eval x) (bn183.eval x) (s0_n1238.eval x) (s0_n1289.eval x) (s0_p150 x) (s0_p201 x)
def s0_n1291 : Tree Nat := .node 7 s0_n1209 s0_n1290
theorem s0_p203 (x : Nat → Bool) : add (s0_n1103.eval x) (bn185.eval x) = (s0_n1291.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn102.eval x) (bn184.eval x) (s0_n1209.eval x) (s0_n1290.eval x) (s0_p118 x) (s0_p202 x)
def s0_n1292 : Tree Nat := .node 0 bn103 s0_n1106
theorem s0_p204 (x : Nat → Bool) : add (s0_n1096.eval x) (bn186.eval x) = (s0_n1292.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn103.eval x) (bn3.eval x) (bn103.eval x) (s0_n1106.eval x) (s0_p119 x) (s0_p4 x)
def s0_n1293 : Tree Nat := .node 1 s0_n1292 s0_n1134
theorem s0_p205 (x : Nat → Bool) : add (s0_n1099.eval x) (bn187.eval x) = (s0_n1293.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn186.eval x) (bn30.eval x) (s0_n1292.eval x) (s0_n1134.eval x) (s0_p204 x) (s0_p37 x)
def s0_n1294 : Tree Nat := .node 1 s0_n1134 s0_n1213
theorem s0_p206 (x : Nat → Bool) : add (s0_n1102.eval x) (bn188.eval x) = (s0_n1294.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn30.eval x) (bn107.eval x) (s0_n1134.eval x) (s0_n1213.eval x) (s0_p37 x) (s0_p123 x)
def s0_n1295 : Tree Nat := .node 2 s0_n1293 s0_n1294
theorem s0_p207 (x : Nat → Bool) : add (s0_n1103.eval x) (bn189.eval x) = (s0_n1295.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn187.eval x) (bn188.eval x) (s0_n1293.eval x) (s0_n1294.eval x) (s0_p205 x) (s0_p206 x)
def s0_n1296 : Tree Nat := .node 3 s0_n1166 s0_n1295
theorem s0_p208 (x : Nat → Bool) : add (s0_n1103.eval x) (bn190.eval x) = (s0_n1296.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn61.eval x) (bn189.eval x) (s0_n1166.eval x) (s0_n1295.eval x) (s0_p74 x) (s0_p207 x)
def s0_n1297 : Tree Nat := .node 4 s0_n1296 s0_n1147
theorem s0_p209 (x : Nat → Bool) : add (s0_n1103.eval x) (bn191.eval x) = (s0_n1297.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn190.eval x) (bn42.eval x) (s0_n1296.eval x) (s0_n1147.eval x) (s0_p208 x) (s0_p51 x)
def s0_n1298 : Tree Nat := .node 5 s0_n1206 s0_n1297
theorem s0_p210 (x : Nat → Bool) : add (s0_n1103.eval x) (bn192.eval x) = (s0_n1298.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn99.eval x) (bn191.eval x) (s0_n1206.eval x) (s0_n1297.eval x) (s0_p115 x) (s0_p209 x)
def s0_n1299 : Tree Nat := .node 1 s0_n1134 s0_n1239
theorem s0_p211 (x : Nat → Bool) : add (s0_n1102.eval x) (bn193.eval x) = (s0_n1299.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn30.eval x) (bn133.eval x) (s0_n1134.eval x) (s0_n1239.eval x) (s0_p37 x) (s0_p151 x)
def s0_n1300 : Tree Nat := .node 2 s0_n1168 s0_n1299
theorem s0_p212 (x : Nat → Bool) : add (s0_n1103.eval x) (bn194.eval x) = (s0_n1300.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn62.eval x) (bn193.eval x) (s0_n1168.eval x) (s0_n1299.eval x) (s0_p76 x) (s0_p211 x)
def s0_n1301 : Tree Nat := .node 3 s0_n1231 s0_n1300
theorem s0_p213 (x : Nat → Bool) : add (s0_n1103.eval x) (bn195.eval x) = (s0_n1301.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn125.eval x) (bn194.eval x) (s0_n1231.eval x) (s0_n1300.eval x) (s0_p143 x) (s0_p212 x)
def s0_n1302 : Tree Nat := .node 4 s0_n1223 s0_n1301
theorem s0_p214 (x : Nat → Bool) : add (s0_n1103.eval x) (bn196.eval x) = (s0_n1302.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn116.eval x) (bn195.eval x) (s0_n1223.eval x) (s0_n1301.eval x) (s0_p134 x) (s0_p213 x)
def s0_n1303 : Tree Nat := .node 5 s0_n1302 s0_n1233
theorem s0_p215 (x : Nat → Bool) : add (s0_n1103.eval x) (bn197.eval x) = (s0_n1303.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn196.eval x) (bn127.eval x) (s0_n1302.eval x) (s0_n1233.eval x) (s0_p214 x) (s0_p145 x)
def s0_n1304 : Tree Nat := .node 6 s0_n1298 s0_n1303
theorem s0_p216 (x : Nat → Bool) : add (s0_n1103.eval x) (bn198.eval x) = (s0_n1304.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn192.eval x) (bn197.eval x) (s0_n1298.eval x) (s0_n1303.eval x) (s0_p210 x) (s0_p215 x)
def s0_n1305 : Tree Nat := .node 7 s0_n1209 s0_n1304
theorem s0_p217 (x : Nat → Bool) : add (s0_n1103.eval x) (bn199.eval x) = (s0_n1305.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn102.eval x) (bn198.eval x) (s0_n1209.eval x) (s0_n1304.eval x) (s0_p118 x) (s0_p216 x)
def s0_n1306 : Tree Nat := .node 8 s0_n1291 s0_n1305
theorem s0_p218 (x : Nat → Bool) : add (s0_n1103.eval x) (bn200.eval x) = (s0_n1306.eval x) := merge add false true true (x 8) (s0_n1103.eval x) (s0_n1103.eval x) (bn185.eval x) (bn199.eval x) (s0_n1291.eval x) (s0_n1305.eval x) (s0_p203 x) (s0_p217 x)
def s0_n1307 : Tree Nat := .node 9 s0_n1287 s0_n1306
theorem s0_p219 (x : Nat → Bool) : add (s0_n1103.eval x) (bn201.eval x) = (s0_n1307.eval x) := merge add false true true (x 9) (s0_n1103.eval x) (s0_n1103.eval x) (bn181.eval x) (bn200.eval x) (s0_n1287.eval x) (s0_n1306.eval x) (s0_p199 x) (s0_p218 x)
def s0_n1308 : Tree Nat := .node 10 s0_n1248 s0_n1307
theorem s0_p220 (x : Nat → Bool) : add (s0_n1103.eval x) (bn202.eval x) = (s0_n1308.eval x) := merge add false true true (x 10) (s0_n1103.eval x) (s0_n1103.eval x) (bn142.eval x) (bn201.eval x) (s0_n1248.eval x) (s0_n1307.eval x) (s0_p160 x) (s0_p219 x)
def s0_n1309 : Tree Nat := .node 4 s0_n1205 s0_n1216
theorem s0_p221 (x : Nat → Bool) : add (s0_n1103.eval x) (bn203.eval x) = (s0_n1309.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn98.eval x) (bn110.eval x) (s0_n1205.eval x) (s0_n1216.eval x) (s0_p114 x) (s0_p126 x)
def s0_n1310 : Tree Nat := .node 4 s0_n1177 s0_n1147
theorem s0_p222 (x : Nat → Bool) : add (s0_n1103.eval x) (bn204.eval x) = (s0_n1310.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn69.eval x) (bn42.eval x) (s0_n1177.eval x) (s0_n1147.eval x) (s0_p85 x) (s0_p51 x)
def s0_n1311 : Tree Nat := .node 5 s0_n1309 s0_n1310
theorem s0_p223 (x : Nat → Bool) : add (s0_n1103.eval x) (bn205.eval x) = (s0_n1311.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn203.eval x) (bn204.eval x) (s0_n1309.eval x) (s0_n1310.eval x) (s0_p221 x) (s0_p222 x)
def s0_n1312 : Tree Nat := .node 6 s0_n1149 s0_n1311
theorem s0_p224 (x : Nat → Bool) : add (s0_n1103.eval x) (bn206.eval x) = (s0_n1312.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn44.eval x) (bn205.eval x) (s0_n1149.eval x) (s0_n1311.eval x) (s0_p53 x) (s0_p223 x)
def s0_n1313 : Tree Nat := .node 4 s0_n1205 s0_n1170
theorem s0_p225 (x : Nat → Bool) : add (s0_n1103.eval x) (bn207.eval x) = (s0_n1313.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn98.eval x) (bn64.eval x) (s0_n1205.eval x) (s0_n1170.eval x) (s0_p114 x) (s0_p78 x)
def s0_n1314 : Tree Nat := .node 2 s0_n1174 s0_n1227
theorem s0_p226 (x : Nat → Bool) : add (s0_n1103.eval x) (bn208.eval x) = (s0_n1314.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn66.eval x) (bn121.eval x) (s0_n1174.eval x) (s0_n1227.eval x) (s0_p82 x) (s0_p139 x)
def s0_n1315 : Tree Nat := .node 3 s0_n1314 s0_n1137
theorem s0_p227 (x : Nat → Bool) : add (s0_n1103.eval x) (bn209.eval x) = (s0_n1315.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn208.eval x) (bn33.eval x) (s0_n1314.eval x) (s0_n1137.eval x) (s0_p226 x) (s0_p40 x)
def s0_n1316 : Tree Nat := .node 4 s0_n1315 s0_n1147
theorem s0_p228 (x : Nat → Bool) : add (s0_n1103.eval x) (bn210.eval x) = (s0_n1316.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn209.eval x) (bn42.eval x) (s0_n1315.eval x) (s0_n1147.eval x) (s0_p227 x) (s0_p51 x)
def s0_n1317 : Tree Nat := .node 5 s0_n1313 s0_n1316
theorem s0_p229 (x : Nat → Bool) : add (s0_n1103.eval x) (bn211.eval x) = (s0_n1317.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn207.eval x) (bn210.eval x) (s0_n1313.eval x) (s0_n1316.eval x) (s0_p225 x) (s0_p228 x)
def s0_n1318 : Tree Nat := .node 6 s0_n1149 s0_n1317
theorem s0_p230 (x : Nat → Bool) : add (s0_n1103.eval x) (bn212.eval x) = (s0_n1318.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn44.eval x) (bn211.eval x) (s0_n1149.eval x) (s0_n1317.eval x) (s0_p53 x) (s0_p229 x)
def s0_n1319 : Tree Nat := .node 7 s0_n1312 s0_n1318
theorem s0_p231 (x : Nat → Bool) : add (s0_n1103.eval x) (bn213.eval x) = (s0_n1319.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn206.eval x) (bn212.eval x) (s0_n1312.eval x) (s0_n1318.eval x) (s0_p224 x) (s0_p230 x)
def s0_n1320 : Tree Nat := .node 1 s0_n1125 s0_n1250
theorem s0_p232 (x : Nat → Bool) : add (s0_n1099.eval x) (bn214.eval x) = (s0_n1320.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn19.eval x) (bn144.eval x) (s0_n1125.eval x) (s0_n1250.eval x) (s0_p26 x) (s0_p162 x)
def s0_n1321 : Tree Nat := .node 2 s0_n1320 s0_n1131
theorem s0_p233 (x : Nat → Bool) : add (s0_n1103.eval x) (bn215.eval x) = (s0_n1321.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn214.eval x) (bn27.eval x) (s0_n1320.eval x) (s0_n1131.eval x) (s0_p232 x) (s0_p34 x)
def s0_n1322 : Tree Nat := .node 3 s0_n1321 s0_n1137
theorem s0_p234 (x : Nat → Bool) : add (s0_n1103.eval x) (bn216.eval x) = (s0_n1322.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn215.eval x) (bn33.eval x) (s0_n1321.eval x) (s0_n1137.eval x) (s0_p233 x) (s0_p40 x)
def s0_n1323 : Tree Nat := .node 4 s0_n1322 s0_n1147
theorem s0_p235 (x : Nat → Bool) : add (s0_n1103.eval x) (bn217.eval x) = (s0_n1323.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn216.eval x) (bn42.eval x) (s0_n1322.eval x) (s0_n1147.eval x) (s0_p234 x) (s0_p51 x)
def s0_n1324 : Tree Nat := .node 5 s0_n1139 s0_n1323
theorem s0_p236 (x : Nat → Bool) : add (s0_n1103.eval x) (bn218.eval x) = (s0_n1324.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn35.eval x) (bn217.eval x) (s0_n1139.eval x) (s0_n1323.eval x) (s0_p42 x) (s0_p235 x)
def s0_n1325 : Tree Nat := .node 5 s0_n1313 s0_n1310
theorem s0_p237 (x : Nat → Bool) : add (s0_n1103.eval x) (bn219.eval x) = (s0_n1325.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn207.eval x) (bn204.eval x) (s0_n1313.eval x) (s0_n1310.eval x) (s0_p225 x) (s0_p222 x)
def s0_n1326 : Tree Nat := .node 6 s0_n1324 s0_n1325
theorem s0_p238 (x : Nat → Bool) : add (s0_n1103.eval x) (bn220.eval x) = (s0_n1326.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn218.eval x) (bn219.eval x) (s0_n1324.eval x) (s0_n1325.eval x) (s0_p236 x) (s0_p237 x)
def s0_n1327 : Tree Nat := .node 2 s0_n1174 s0_n1240
theorem s0_p239 (x : Nat → Bool) : add (s0_n1103.eval x) (bn221.eval x) = (s0_n1327.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn66.eval x) (bn134.eval x) (s0_n1174.eval x) (s0_n1240.eval x) (s0_p82 x) (s0_p152 x)
def s0_n1328 : Tree Nat := .node 3 s0_n1327 s0_n1137
theorem s0_p240 (x : Nat → Bool) : add (s0_n1103.eval x) (bn222.eval x) = (s0_n1328.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn221.eval x) (bn33.eval x) (s0_n1327.eval x) (s0_n1137.eval x) (s0_p239 x) (s0_p40 x)
def s0_n1329 : Tree Nat := .node 4 s0_n1328 s0_n1147
theorem s0_p241 (x : Nat → Bool) : add (s0_n1103.eval x) (bn223.eval x) = (s0_n1329.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn222.eval x) (bn42.eval x) (s0_n1328.eval x) (s0_n1147.eval x) (s0_p240 x) (s0_p51 x)
def s0_n1330 : Tree Nat := .node 5 s0_n1313 s0_n1329
theorem s0_p242 (x : Nat → Bool) : add (s0_n1103.eval x) (bn224.eval x) = (s0_n1330.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn207.eval x) (bn223.eval x) (s0_n1313.eval x) (s0_n1329.eval x) (s0_p225 x) (s0_p241 x)
def s0_n1331 : Tree Nat := .node 6 s0_n1149 s0_n1330
theorem s0_p243 (x : Nat → Bool) : add (s0_n1103.eval x) (bn225.eval x) = (s0_n1331.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn44.eval x) (bn224.eval x) (s0_n1149.eval x) (s0_n1330.eval x) (s0_p53 x) (s0_p242 x)
def s0_n1332 : Tree Nat := .node 7 s0_n1326 s0_n1331
theorem s0_p244 (x : Nat → Bool) : add (s0_n1103.eval x) (bn226.eval x) = (s0_n1332.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn220.eval x) (bn225.eval x) (s0_n1326.eval x) (s0_n1331.eval x) (s0_p238 x) (s0_p243 x)
def s0_n1333 : Tree Nat := .node 8 s0_n1319 s0_n1332
theorem s0_p245 (x : Nat → Bool) : add (s0_n1103.eval x) (bn227.eval x) = (s0_n1333.eval x) := merge add false true true (x 8) (s0_n1103.eval x) (s0_n1103.eval x) (bn213.eval x) (bn226.eval x) (s0_n1319.eval x) (s0_n1332.eval x) (s0_p231 x) (s0_p244 x)
def s0_n1334 : Tree Nat := .node 1 s0_n1096 s0_n1154
theorem s0_p246 (x : Nat → Bool) : add (s0_n1099.eval x) (bn228.eval x) = (s0_n1334.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn0.eval x) (bn49.eval x) (s0_n1096.eval x) (s0_n1154.eval x) (s0_p54 x) (s0_p59 x)
def s0_n1335 : Tree Nat := .node 2 s0_n1334 s0_n1203
theorem s0_p247 (x : Nat → Bool) : add (s0_n1103.eval x) (bn229.eval x) = (s0_n1335.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn228.eval x) (bn96.eval x) (s0_n1334.eval x) (s0_n1203.eval x) (s0_p246 x) (s0_p112 x)
def s0_n1336 : Tree Nat := .node 3 s0_n1335 s0_n1162
theorem s0_p248 (x : Nat → Bool) : add (s0_n1103.eval x) (bn230.eval x) = (s0_n1336.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn229.eval x) (bn57.eval x) (s0_n1335.eval x) (s0_n1162.eval x) (s0_p247 x) (s0_p69 x)
def s0_n1337 : Tree Nat := .node 4 s0_n1336 s0_n1177
theorem s0_p249 (x : Nat → Bool) : add (s0_n1103.eval x) (bn231.eval x) = (s0_n1337.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn230.eval x) (bn69.eval x) (s0_n1336.eval x) (s0_n1177.eval x) (s0_p248 x) (s0_p85 x)
def s0_n1338 : Tree Nat := .node 4 s0_n1170 s0_n1181
theorem s0_p250 (x : Nat → Bool) : add (s0_n1103.eval x) (bn232.eval x) = (s0_n1338.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn64.eval x) (bn74.eval x) (s0_n1170.eval x) (s0_n1181.eval x) (s0_p78 x) (s0_p90 x)
def s0_n1339 : Tree Nat := .node 5 s0_n1337 s0_n1338
theorem s0_p251 (x : Nat → Bool) : add (s0_n1103.eval x) (bn233.eval x) = (s0_n1339.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn231.eval x) (bn232.eval x) (s0_n1337.eval x) (s0_n1338.eval x) (s0_p249 x) (s0_p250 x)
def s0_n1340 : Tree Nat := .node 1 s0_n1224 s0_n1226
theorem s0_p252 (x : Nat → Bool) : add (s0_n1099.eval x) (bn234.eval x) = (s0_n1340.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn118.eval x) (bn120.eval x) (s0_n1224.eval x) (s0_n1226.eval x) (s0_p136 x) (s0_p138 x)
def s0_n1341 : Tree Nat := .node 2 s0_n1340 s0_n1175
theorem s0_p253 (x : Nat → Bool) : add (s0_n1103.eval x) (bn235.eval x) = (s0_n1341.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn234.eval x) (bn67.eval x) (s0_n1340.eval x) (s0_n1175.eval x) (s0_p252 x) (s0_p83 x)
def s0_n1342 : Tree Nat := .node 3 s0_n1341 s0_n1169
theorem s0_p254 (x : Nat → Bool) : add (s0_n1103.eval x) (bn236.eval x) = (s0_n1342.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn235.eval x) (bn63.eval x) (s0_n1341.eval x) (s0_n1169.eval x) (s0_p253 x) (s0_p77 x)
def s0_n1343 : Tree Nat := .node 4 s0_n1342 s0_n1147
theorem s0_p255 (x : Nat → Bool) : add (s0_n1103.eval x) (bn237.eval x) = (s0_n1343.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn236.eval x) (bn42.eval x) (s0_n1342.eval x) (s0_n1147.eval x) (s0_p254 x) (s0_p51 x)
def s0_n1344 : Tree Nat := .node 5 s0_n1288 s0_n1343
theorem s0_p256 (x : Nat → Bool) : add (s0_n1103.eval x) (bn238.eval x) = (s0_n1344.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn182.eval x) (bn237.eval x) (s0_n1288.eval x) (s0_n1343.eval x) (s0_p200 x) (s0_p255 x)
def s0_n1345 : Tree Nat := .node 6 s0_n1339 s0_n1344
theorem s0_p257 (x : Nat → Bool) : add (s0_n1103.eval x) (bn239.eval x) = (s0_n1345.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn233.eval x) (bn238.eval x) (s0_n1339.eval x) (s0_n1344.eval x) (s0_p251 x) (s0_p256 x)
def s0_n1346 : Tree Nat := .node 1 s0_n1125 s0_n1226
theorem s0_p258 (x : Nat → Bool) : add (s0_n1099.eval x) (bn240.eval x) = (s0_n1346.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn19.eval x) (bn120.eval x) (s0_n1125.eval x) (s0_n1226.eval x) (s0_p26 x) (s0_p138 x)
def s0_n1347 : Tree Nat := .node 2 s0_n1346 s0_n1175
theorem s0_p259 (x : Nat → Bool) : add (s0_n1103.eval x) (bn241.eval x) = (s0_n1347.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn240.eval x) (bn67.eval x) (s0_n1346.eval x) (s0_n1175.eval x) (s0_p258 x) (s0_p83 x)
def s0_n1348 : Tree Nat := .node 3 s0_n1347 s0_n1137
theorem s0_p260 (x : Nat → Bool) : add (s0_n1103.eval x) (bn242.eval x) = (s0_n1348.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn241.eval x) (bn33.eval x) (s0_n1347.eval x) (s0_n1137.eval x) (s0_p259 x) (s0_p40 x)
def s0_n1349 : Tree Nat := .node 4 s0_n1205 s0_n1348
theorem s0_p261 (x : Nat → Bool) : add (s0_n1103.eval x) (bn243.eval x) = (s0_n1349.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn98.eval x) (bn242.eval x) (s0_n1205.eval x) (s0_n1348.eval x) (s0_p114 x) (s0_p260 x)
def s0_n1350 : Tree Nat := .node 5 s0_n1349 s0_n1237
theorem s0_p262 (x : Nat → Bool) : add (s0_n1103.eval x) (bn244.eval x) = (s0_n1350.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn243.eval x) (bn131.eval x) (s0_n1349.eval x) (s0_n1237.eval x) (s0_p261 x) (s0_p149 x)
def s0_n1351 : Tree Nat := .node 0 bn103 s0_n1104
theorem s0_p263 (x : Nat → Bool) : add (s0_n1096.eval x) (bn245.eval x) = (s0_n1351.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn103.eval x) (bn1.eval x) (bn103.eval x) (s0_n1104.eval x) (s0_p119 x) (s0_p2 x)
def s0_n1352 : Tree Nat := .node 0 s0_n1106 s0_n1153
theorem s0_p264 (x : Nat → Bool) : add (s0_n1098.eval x) (bn246.eval x) = (s0_n1352.eval x) := merge add true true true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn3.eval x) (bn48.eval x) (s0_n1106.eval x) (s0_n1153.eval x) (s0_p4 x) (s0_p58 x)
def s0_n1353 : Tree Nat := .node 1 s0_n1351 s0_n1352
theorem s0_p265 (x : Nat → Bool) : add (s0_n1099.eval x) (bn247.eval x) = (s0_n1353.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn245.eval x) (bn246.eval x) (s0_n1351.eval x) (s0_n1352.eval x) (s0_p263 x) (s0_p264 x)
def s0_n1354 : Tree Nat := .node 0 s0_n1097 s0_n1212
theorem s0_p266 (x : Nat → Bool) : add (s0_n1101.eval x) (bn248.eval x) = (s0_n1354.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1100.eval x) (bn0.eval x) (bn106.eval x) (s0_n1097.eval x) (s0_n1212.eval x) (s0_p8 x) (s0_p122 x)
def s0_n1355 : Tree Nat := .node 1 s0_n1352 s0_n1354
theorem s0_p267 (x : Nat → Bool) : add (s0_n1102.eval x) (bn249.eval x) = (s0_n1355.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn246.eval x) (bn248.eval x) (s0_n1352.eval x) (s0_n1354.eval x) (s0_p264 x) (s0_p266 x)
def s0_n1356 : Tree Nat := .node 2 s0_n1353 s0_n1355
theorem s0_p268 (x : Nat → Bool) : add (s0_n1103.eval x) (bn250.eval x) = (s0_n1356.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn247.eval x) (bn249.eval x) (s0_n1353.eval x) (s0_n1355.eval x) (s0_p265 x) (s0_p267 x)
def s0_n1357 : Tree Nat := .node 3 s0_n1356 s0_n1146
theorem s0_p269 (x : Nat → Bool) : add (s0_n1103.eval x) (bn251.eval x) = (s0_n1357.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn250.eval x) (bn41.eval x) (s0_n1356.eval x) (s0_n1146.eval x) (s0_p268 x) (s0_p50 x)
def s0_n1358 : Tree Nat := .node 4 s0_n1232 s0_n1357
theorem s0_p270 (x : Nat → Bool) : add (s0_n1103.eval x) (bn252.eval x) = (s0_n1358.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn126.eval x) (bn251.eval x) (s0_n1232.eval x) (s0_n1357.eval x) (s0_p144 x) (s0_p269 x)
def s0_n1359 : Tree Nat := .node 5 s0_n1288 s0_n1358
theorem s0_p271 (x : Nat → Bool) : add (s0_n1103.eval x) (bn253.eval x) = (s0_n1359.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn182.eval x) (bn252.eval x) (s0_n1288.eval x) (s0_n1358.eval x) (s0_p200 x) (s0_p270 x)
def s0_n1360 : Tree Nat := .node 6 s0_n1350 s0_n1359
theorem s0_p272 (x : Nat → Bool) : add (s0_n1103.eval x) (bn254.eval x) = (s0_n1360.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn244.eval x) (bn253.eval x) (s0_n1350.eval x) (s0_n1359.eval x) (s0_p262 x) (s0_p271 x)
def s0_n1361 : Tree Nat := .node 7 s0_n1345 s0_n1360
theorem s0_p273 (x : Nat → Bool) : add (s0_n1103.eval x) (bn255.eval x) = (s0_n1361.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn239.eval x) (bn254.eval x) (s0_n1345.eval x) (s0_n1360.eval x) (s0_p257 x) (s0_p272 x)
def s0_n1362 : Tree Nat := .node 1 s0_n1096 s0_n1256
theorem s0_p274 (x : Nat → Bool) : add (s0_n1099.eval x) (bn256.eval x) = (s0_n1362.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn0.eval x) (bn150.eval x) (s0_n1096.eval x) (s0_n1256.eval x) (s0_p54 x) (s0_p168 x)
def s0_n1363 : Tree Nat := .node 2 s0_n1362 s0_n1161
theorem s0_p275 (x : Nat → Bool) : add (s0_n1103.eval x) (bn257.eval x) = (s0_n1363.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn256.eval x) (bn56.eval x) (s0_n1362.eval x) (s0_n1161.eval x) (s0_p274 x) (s0_p68 x)
def s0_n1364 : Tree Nat := .node 3 s0_n1204 s0_n1363
theorem s0_p276 (x : Nat → Bool) : add (s0_n1103.eval x) (bn258.eval x) = (s0_n1364.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn97.eval x) (bn257.eval x) (s0_n1204.eval x) (s0_n1363.eval x) (s0_p113 x) (s0_p275 x)
def s0_n1365 : Tree Nat := .node 4 s0_n1364 s0_n1177
theorem s0_p277 (x : Nat → Bool) : add (s0_n1103.eval x) (bn259.eval x) = (s0_n1365.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn258.eval x) (bn69.eval x) (s0_n1364.eval x) (s0_n1177.eval x) (s0_p276 x) (s0_p85 x)
def s0_n1366 : Tree Nat := .node 1 s0_n1142 s0_n1261
theorem s0_p278 (x : Nat → Bool) : add (s0_n1099.eval x) (bn260.eval x) = (s0_n1366.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn1.eval x) (bn155.eval x) (s0_n1142.eval x) (s0_n1261.eval x) (s0_p46 x) (s0_p173 x)
def s0_n1367 : Tree Nat := .node 2 s0_n1366 s0_n1112
theorem s0_p279 (x : Nat → Bool) : add (s0_n1103.eval x) (bn261.eval x) = (s0_n1367.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn260.eval x) (bn7.eval x) (s0_n1366.eval x) (s0_n1112.eval x) (s0_p278 x) (s0_p11 x)
def s0_n1368 : Tree Nat := .node 3 s0_n1367 s0_n1146
theorem s0_p280 (x : Nat → Bool) : add (s0_n1103.eval x) (bn262.eval x) = (s0_n1368.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn261.eval x) (bn41.eval x) (s0_n1367.eval x) (s0_n1146.eval x) (s0_p279 x) (s0_p50 x)
def s0_n1369 : Tree Nat := .node 4 s0_n1170 s0_n1368
theorem s0_p281 (x : Nat → Bool) : add (s0_n1103.eval x) (bn263.eval x) = (s0_n1369.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn64.eval x) (bn262.eval x) (s0_n1170.eval x) (s0_n1368.eval x) (s0_p78 x) (s0_p280 x)
def s0_n1370 : Tree Nat := .node 5 s0_n1365 s0_n1369
theorem s0_p282 (x : Nat → Bool) : add (s0_n1103.eval x) (bn264.eval x) = (s0_n1370.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn259.eval x) (bn263.eval x) (s0_n1365.eval x) (s0_n1369.eval x) (s0_p277 x) (s0_p281 x)
def s0_n1371 : Tree Nat := .node 6 s0_n1370 s0_n1289
theorem s0_p283 (x : Nat → Bool) : add (s0_n1103.eval x) (bn265.eval x) = (s0_n1371.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn264.eval x) (bn183.eval x) (s0_n1370.eval x) (s0_n1289.eval x) (s0_p282 x) (s0_p201 x)
def s0_n1372 : Tree Nat := .node 0 s0_n1097 s0_n1186
theorem s0_p284 (x : Nat → Bool) : add (s0_n1101.eval x) (bn266.eval x) = (s0_n1372.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1100.eval x) (bn0.eval x) (bn79.eval x) (s0_n1097.eval x) (s0_n1186.eval x) (s0_p8 x) (s0_p95 x)
def s0_n1373 : Tree Nat := .node 1 s0_n1108 s0_n1372
theorem s0_p285 (x : Nat → Bool) : add (s0_n1102.eval x) (bn267.eval x) = (s0_n1373.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn3.eval x) (bn266.eval x) (s0_n1108.eval x) (s0_n1372.eval x) (s0_p6 x) (s0_p284 x)
def s0_n1374 : Tree Nat := .node 2 s0_n1143 s0_n1373
theorem s0_p286 (x : Nat → Bool) : add (s0_n1103.eval x) (bn268.eval x) = (s0_n1374.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn38.eval x) (bn267.eval x) (s0_n1143.eval x) (s0_n1373.eval x) (s0_p47 x) (s0_p285 x)
def s0_n1375 : Tree Nat := .node 0 s0_n1114 s0_n1153
theorem s0_p287 (x : Nat → Bool) : add (s0_n1098.eval x) (bn269.eval x) = (s0_n1375.eval x) := merge add true true true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn9.eval x) (bn48.eval x) (s0_n1114.eval x) (s0_n1153.eval x) (s0_p13 x) (s0_p58 x)
def s0_n1376 : Tree Nat := .node 1 s0_n1142 s0_n1375
theorem s0_p288 (x : Nat → Bool) : add (s0_n1099.eval x) (bn270.eval x) = (s0_n1376.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn1.eval x) (bn269.eval x) (s0_n1142.eval x) (s0_n1375.eval x) (s0_p46 x) (s0_p287 x)
def s0_n1377 : Tree Nat := .node 2 s0_n1376 s0_n1119
theorem s0_p289 (x : Nat → Bool) : add (s0_n1103.eval x) (bn271.eval x) = (s0_n1377.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn270.eval x) (bn13.eval x) (s0_n1376.eval x) (s0_n1119.eval x) (s0_p288 x) (s0_p20 x)
def s0_n1378 : Tree Nat := .node 3 s0_n1374 s0_n1377
theorem s0_p290 (x : Nat → Bool) : add (s0_n1103.eval x) (bn272.eval x) = (s0_n1378.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn268.eval x) (bn271.eval x) (s0_n1374.eval x) (s0_n1377.eval x) (s0_p286 x) (s0_p289 x)
def s0_n1379 : Tree Nat := .node 4 s0_n1232 s0_n1378
theorem s0_p291 (x : Nat → Bool) : add (s0_n1103.eval x) (bn273.eval x) = (s0_n1379.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn126.eval x) (bn272.eval x) (s0_n1232.eval x) (s0_n1378.eval x) (s0_p144 x) (s0_p290 x)
def s0_n1380 : Tree Nat := .node 5 s0_n1288 s0_n1379
theorem s0_p292 (x : Nat → Bool) : add (s0_n1103.eval x) (bn274.eval x) = (s0_n1380.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn182.eval x) (bn273.eval x) (s0_n1288.eval x) (s0_n1379.eval x) (s0_p200 x) (s0_p291 x)
def s0_n1381 : Tree Nat := .node 6 s0_n1238 s0_n1380
theorem s0_p293 (x : Nat → Bool) : add (s0_n1103.eval x) (bn275.eval x) = (s0_n1381.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn132.eval x) (bn274.eval x) (s0_n1238.eval x) (s0_n1380.eval x) (s0_p150 x) (s0_p292 x)
def s0_n1382 : Tree Nat := .node 7 s0_n1371 s0_n1381
theorem s0_p294 (x : Nat → Bool) : add (s0_n1103.eval x) (bn276.eval x) = (s0_n1382.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn265.eval x) (bn275.eval x) (s0_n1371.eval x) (s0_n1381.eval x) (s0_p283 x) (s0_p293 x)
def s0_n1383 : Tree Nat := .node 8 s0_n1361 s0_n1382
theorem s0_p295 (x : Nat → Bool) : add (s0_n1103.eval x) (bn277.eval x) = (s0_n1383.eval x) := merge add false true true (x 8) (s0_n1103.eval x) (s0_n1103.eval x) (bn255.eval x) (bn276.eval x) (s0_n1361.eval x) (s0_n1382.eval x) (s0_p273 x) (s0_p294 x)
def s0_n1384 : Tree Nat := .node 9 s0_n1333 s0_n1383
theorem s0_p296 (x : Nat → Bool) : add (s0_n1103.eval x) (bn278.eval x) = (s0_n1384.eval x) := merge add false true true (x 9) (s0_n1103.eval x) (s0_n1103.eval x) (bn227.eval x) (bn277.eval x) (s0_n1333.eval x) (s0_n1383.eval x) (s0_p245 x) (s0_p295 x)
def s0_n1385 : Tree Nat := .node 6 s0_n1149 s0_n1325
theorem s0_p297 (x : Nat → Bool) : add (s0_n1103.eval x) (bn279.eval x) = (s0_n1385.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn44.eval x) (bn219.eval x) (s0_n1149.eval x) (s0_n1325.eval x) (s0_p53 x) (s0_p237 x)
def s0_n1386 : Tree Nat := .node 1 s0_n1133 s0_n1269
theorem s0_p298 (x : Nat → Bool) : add (s0_n1099.eval x) (bn280.eval x) = (s0_n1386.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn29.eval x) (bn163.eval x) (s0_n1133.eval x) (s0_n1269.eval x) (s0_p36 x) (s0_p181 x)
def s0_n1387 : Tree Nat := .node 2 s0_n1386 s0_n1136
theorem s0_p299 (x : Nat → Bool) : add (s0_n1103.eval x) (bn281.eval x) = (s0_n1387.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn280.eval x) (bn32.eval x) (s0_n1386.eval x) (s0_n1136.eval x) (s0_p298 x) (s0_p39 x)
def s0_n1388 : Tree Nat := .node 3 s0_n1132 s0_n1387
theorem s0_p300 (x : Nat → Bool) : add (s0_n1103.eval x) (bn282.eval x) = (s0_n1388.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn28.eval x) (bn281.eval x) (s0_n1132.eval x) (s0_n1387.eval x) (s0_p35 x) (s0_p299 x)
def s0_n1389 : Tree Nat := .node 4 s0_n1388 s0_n1147
theorem s0_p301 (x : Nat → Bool) : add (s0_n1103.eval x) (bn283.eval x) = (s0_n1389.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn282.eval x) (bn42.eval x) (s0_n1388.eval x) (s0_n1147.eval x) (s0_p300 x) (s0_p51 x)
def s0_n1390 : Tree Nat := .node 5 s0_n1139 s0_n1389
theorem s0_p302 (x : Nat → Bool) : add (s0_n1103.eval x) (bn284.eval x) = (s0_n1390.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn35.eval x) (bn283.eval x) (s0_n1139.eval x) (s0_n1389.eval x) (s0_p42 x) (s0_p301 x)
def s0_n1391 : Tree Nat := .node 4 s0_n1205 s0_n1296
theorem s0_p303 (x : Nat → Bool) : add (s0_n1103.eval x) (bn285.eval x) = (s0_n1391.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn98.eval x) (bn190.eval x) (s0_n1205.eval x) (s0_n1296.eval x) (s0_p114 x) (s0_p208 x)
def s0_n1392 : Tree Nat := .node 5 s0_n1391 s0_n1310
theorem s0_p304 (x : Nat → Bool) : add (s0_n1103.eval x) (bn286.eval x) = (s0_n1392.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn285.eval x) (bn204.eval x) (s0_n1391.eval x) (s0_n1310.eval x) (s0_p303 x) (s0_p222 x)
def s0_n1393 : Tree Nat := .node 6 s0_n1390 s0_n1392
theorem s0_p305 (x : Nat → Bool) : add (s0_n1103.eval x) (bn287.eval x) = (s0_n1393.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn284.eval x) (bn286.eval x) (s0_n1390.eval x) (s0_n1392.eval x) (s0_p302 x) (s0_p304 x)
def s0_n1394 : Tree Nat := .node 2 s0_n1135 s0_n1299
theorem s0_p306 (x : Nat → Bool) : add (s0_n1103.eval x) (bn288.eval x) = (s0_n1394.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn31.eval x) (bn193.eval x) (s0_n1135.eval x) (s0_n1299.eval x) (s0_p38 x) (s0_p211 x)
def s0_n1395 : Tree Nat := .node 3 s0_n1176 s0_n1394
theorem s0_p307 (x : Nat → Bool) : add (s0_n1103.eval x) (bn289.eval x) = (s0_n1395.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn68.eval x) (bn288.eval x) (s0_n1176.eval x) (s0_n1394.eval x) (s0_p84 x) (s0_p306 x)
def s0_n1396 : Tree Nat := .node 4 s0_n1395 s0_n1147
theorem s0_p308 (x : Nat → Bool) : add (s0_n1103.eval x) (bn290.eval x) = (s0_n1396.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn289.eval x) (bn42.eval x) (s0_n1395.eval x) (s0_n1147.eval x) (s0_p307 x) (s0_p51 x)
def s0_n1397 : Tree Nat := .node 5 s0_n1313 s0_n1396
theorem s0_p309 (x : Nat → Bool) : add (s0_n1103.eval x) (bn291.eval x) = (s0_n1397.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn207.eval x) (bn290.eval x) (s0_n1313.eval x) (s0_n1396.eval x) (s0_p225 x) (s0_p308 x)
def s0_n1398 : Tree Nat := .node 6 s0_n1149 s0_n1397
theorem s0_p310 (x : Nat → Bool) : add (s0_n1103.eval x) (bn292.eval x) = (s0_n1398.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn44.eval x) (bn291.eval x) (s0_n1149.eval x) (s0_n1397.eval x) (s0_p53 x) (s0_p309 x)
def s0_n1399 : Tree Nat := .node 7 s0_n1393 s0_n1398
theorem s0_p311 (x : Nat → Bool) : add (s0_n1103.eval x) (bn293.eval x) = (s0_n1399.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn287.eval x) (bn292.eval x) (s0_n1393.eval x) (s0_n1398.eval x) (s0_p305 x) (s0_p310 x)
def s0_n1400 : Tree Nat := .node 8 s0_n1385 s0_n1399
theorem s0_p312 (x : Nat → Bool) : add (s0_n1103.eval x) (bn294.eval x) = (s0_n1400.eval x) := merge add false true true (x 8) (s0_n1103.eval x) (s0_n1103.eval x) (bn279.eval x) (bn293.eval x) (s0_n1385.eval x) (s0_n1399.eval x) (s0_p297 x) (s0_p311 x)
def s0_n1401 : Tree Nat := .node 4 s0_n1190 s0_n1177
theorem s0_p313 (x : Nat → Bool) : add (s0_n1103.eval x) (bn295.eval x) = (s0_n1401.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn83.eval x) (bn69.eval x) (s0_n1190.eval x) (s0_n1177.eval x) (s0_p99 x) (s0_p85 x)
def s0_n1402 : Tree Nat := .node 1 s0_n1178 s0_n1116
theorem s0_p314 (x : Nat → Bool) : add (s0_n1099.eval x) (bn296.eval x) = (s0_n1402.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn71.eval x) (bn9.eval x) (s0_n1178.eval x) (s0_n1116.eval x) (s0_p87 x) (s0_p15 x)
def s0_n1403 : Tree Nat := .node 1 s0_n1192 s0_n1118
theorem s0_p315 (x : Nat → Bool) : add (s0_n1102.eval x) (bn297.eval x) = (s0_n1403.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn85.eval x) (bn12.eval x) (s0_n1192.eval x) (s0_n1118.eval x) (s0_p101 x) (s0_p19 x)
def s0_n1404 : Tree Nat := .node 2 s0_n1402 s0_n1403
theorem s0_p316 (x : Nat → Bool) : add (s0_n1103.eval x) (bn298.eval x) = (s0_n1404.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn296.eval x) (bn297.eval x) (s0_n1402.eval x) (s0_n1403.eval x) (s0_p314 x) (s0_p315 x)
def s0_n1405 : Tree Nat := .node 3 s0_n1144 s0_n1404
theorem s0_p317 (x : Nat → Bool) : add (s0_n1103.eval x) (bn299.eval x) = (s0_n1405.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn39.eval x) (bn298.eval x) (s0_n1144.eval x) (s0_n1404.eval x) (s0_p48 x) (s0_p316 x)
def s0_n1406 : Tree Nat := .node 4 s0_n1170 s0_n1405
theorem s0_p318 (x : Nat → Bool) : add (s0_n1103.eval x) (bn300.eval x) = (s0_n1406.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn64.eval x) (bn299.eval x) (s0_n1170.eval x) (s0_n1405.eval x) (s0_p78 x) (s0_p317 x)
def s0_n1407 : Tree Nat := .node 5 s0_n1401 s0_n1406
theorem s0_p319 (x : Nat → Bool) : add (s0_n1103.eval x) (bn301.eval x) = (s0_n1407.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn295.eval x) (bn300.eval x) (s0_n1401.eval x) (s0_n1406.eval x) (s0_p313 x) (s0_p318 x)
def s0_n1408 : Tree Nat := .node 4 s0_n1242 s0_n1147
theorem s0_p320 (x : Nat → Bool) : add (s0_n1103.eval x) (bn302.eval x) = (s0_n1408.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn136.eval x) (bn42.eval x) (s0_n1242.eval x) (s0_n1147.eval x) (s0_p154 x) (s0_p51 x)
def s0_n1409 : Tree Nat := .node 5 s0_n1288 s0_n1408
theorem s0_p321 (x : Nat → Bool) : add (s0_n1103.eval x) (bn303.eval x) = (s0_n1409.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn182.eval x) (bn302.eval x) (s0_n1288.eval x) (s0_n1408.eval x) (s0_p200 x) (s0_p320 x)
def s0_n1410 : Tree Nat := .node 6 s0_n1407 s0_n1409
theorem s0_p322 (x : Nat → Bool) : add (s0_n1103.eval x) (bn304.eval x) = (s0_n1410.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn301.eval x) (bn303.eval x) (s0_n1407.eval x) (s0_n1409.eval x) (s0_p319 x) (s0_p321 x)
def s0_n1411 : Tree Nat := .node 4 s0_n1205 s0_n1328
theorem s0_p323 (x : Nat → Bool) : add (s0_n1103.eval x) (bn305.eval x) = (s0_n1411.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn98.eval x) (bn222.eval x) (s0_n1205.eval x) (s0_n1328.eval x) (s0_p114 x) (s0_p240 x)
def s0_n1412 : Tree Nat := .node 5 s0_n1411 s0_n1237
theorem s0_p324 (x : Nat → Bool) : add (s0_n1103.eval x) (bn306.eval x) = (s0_n1412.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn305.eval x) (bn131.eval x) (s0_n1411.eval x) (s0_n1237.eval x) (s0_p323 x) (s0_p149 x)
def s0_n1413 : Tree Nat := .node 1 s0_n1375 s0_n1118
theorem s0_p325 (x : Nat → Bool) : add (s0_n1102.eval x) (bn307.eval x) = (s0_n1413.eval x) := merge add true true true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn269.eval x) (bn12.eval x) (s0_n1375.eval x) (s0_n1118.eval x) (s0_p287 x) (s0_p19 x)
def s0_n1414 : Tree Nat := .node 2 s0_n1145 s0_n1413
theorem s0_p326 (x : Nat → Bool) : add (s0_n1103.eval x) (bn308.eval x) = (s0_n1414.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn40.eval x) (bn307.eval x) (s0_n1145.eval x) (s0_n1413.eval x) (s0_p49 x) (s0_p325 x)
def s0_n1415 : Tree Nat := .node 3 s0_n1374 s0_n1414
theorem s0_p327 (x : Nat → Bool) : add (s0_n1103.eval x) (bn309.eval x) = (s0_n1415.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn268.eval x) (bn308.eval x) (s0_n1374.eval x) (s0_n1414.eval x) (s0_p286 x) (s0_p326 x)
def s0_n1416 : Tree Nat := .node 4 s0_n1232 s0_n1415
theorem s0_p328 (x : Nat → Bool) : add (s0_n1103.eval x) (bn310.eval x) = (s0_n1416.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn126.eval x) (bn309.eval x) (s0_n1232.eval x) (s0_n1415.eval x) (s0_p144 x) (s0_p327 x)
def s0_n1417 : Tree Nat := .node 5 s0_n1288 s0_n1416
theorem s0_p329 (x : Nat → Bool) : add (s0_n1103.eval x) (bn311.eval x) = (s0_n1417.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn182.eval x) (bn310.eval x) (s0_n1288.eval x) (s0_n1416.eval x) (s0_p200 x) (s0_p328 x)
def s0_n1418 : Tree Nat := .node 6 s0_n1412 s0_n1417
theorem s0_p330 (x : Nat → Bool) : add (s0_n1103.eval x) (bn312.eval x) = (s0_n1418.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn306.eval x) (bn311.eval x) (s0_n1412.eval x) (s0_n1417.eval x) (s0_p324 x) (s0_p329 x)
def s0_n1419 : Tree Nat := .node 7 s0_n1410 s0_n1418
theorem s0_p331 (x : Nat → Bool) : add (s0_n1103.eval x) (bn313.eval x) = (s0_n1419.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn304.eval x) (bn312.eval x) (s0_n1410.eval x) (s0_n1418.eval x) (s0_p322 x) (s0_p330 x)
def s0_n1420 : Tree Nat := .node 4 s0_n1277 s0_n1177
theorem s0_p332 (x : Nat → Bool) : add (s0_n1103.eval x) (bn314.eval x) = (s0_n1420.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn171.eval x) (bn69.eval x) (s0_n1277.eval x) (s0_n1177.eval x) (s0_p189 x) (s0_p85 x)
def s0_n1421 : Tree Nat := .node 1 s0_n1142 s0_n1279
theorem s0_p333 (x : Nat → Bool) : add (s0_n1099.eval x) (bn315.eval x) = (s0_n1421.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn1.eval x) (bn173.eval x) (s0_n1142.eval x) (s0_n1279.eval x) (s0_p46 x) (s0_p191 x)
def s0_n1422 : Tree Nat := .node 2 s0_n1421 s0_n1119
theorem s0_p334 (x : Nat → Bool) : add (s0_n1103.eval x) (bn316.eval x) = (s0_n1422.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn315.eval x) (bn13.eval x) (s0_n1421.eval x) (s0_n1119.eval x) (s0_p333 x) (s0_p20 x)
def s0_n1423 : Tree Nat := .node 3 s0_n1144 s0_n1422
theorem s0_p335 (x : Nat → Bool) : add (s0_n1103.eval x) (bn317.eval x) = (s0_n1423.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn39.eval x) (bn316.eval x) (s0_n1144.eval x) (s0_n1422.eval x) (s0_p48 x) (s0_p334 x)
def s0_n1424 : Tree Nat := .node 4 s0_n1170 s0_n1423
theorem s0_p336 (x : Nat → Bool) : add (s0_n1103.eval x) (bn318.eval x) = (s0_n1424.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn64.eval x) (bn317.eval x) (s0_n1170.eval x) (s0_n1423.eval x) (s0_p78 x) (s0_p335 x)
def s0_n1425 : Tree Nat := .node 5 s0_n1420 s0_n1424
theorem s0_p337 (x : Nat → Bool) : add (s0_n1103.eval x) (bn319.eval x) = (s0_n1425.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn314.eval x) (bn318.eval x) (s0_n1420.eval x) (s0_n1424.eval x) (s0_p332 x) (s0_p336 x)
def s0_n1426 : Tree Nat := .node 4 s0_n1301 s0_n1147
theorem s0_p338 (x : Nat → Bool) : add (s0_n1103.eval x) (bn320.eval x) = (s0_n1426.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn195.eval x) (bn42.eval x) (s0_n1301.eval x) (s0_n1147.eval x) (s0_p213 x) (s0_p51 x)
def s0_n1427 : Tree Nat := .node 5 s0_n1288 s0_n1426
theorem s0_p339 (x : Nat → Bool) : add (s0_n1103.eval x) (bn321.eval x) = (s0_n1427.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn182.eval x) (bn320.eval x) (s0_n1288.eval x) (s0_n1426.eval x) (s0_p200 x) (s0_p338 x)
def s0_n1428 : Tree Nat := .node 6 s0_n1425 s0_n1427
theorem s0_p340 (x : Nat → Bool) : add (s0_n1103.eval x) (bn322.eval x) = (s0_n1428.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn319.eval x) (bn321.eval x) (s0_n1425.eval x) (s0_n1427.eval x) (s0_p337 x) (s0_p339 x)
def s0_n1429 : Tree Nat := .node 4 s0_n1205 s0_n1395
theorem s0_p341 (x : Nat → Bool) : add (s0_n1103.eval x) (bn323.eval x) = (s0_n1429.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn98.eval x) (bn289.eval x) (s0_n1205.eval x) (s0_n1395.eval x) (s0_p114 x) (s0_p307 x)
def s0_n1430 : Tree Nat := .node 5 s0_n1429 s0_n1237
theorem s0_p342 (x : Nat → Bool) : add (s0_n1103.eval x) (bn324.eval x) = (s0_n1430.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn323.eval x) (bn131.eval x) (s0_n1429.eval x) (s0_n1237.eval x) (s0_p341 x) (s0_p149 x)
def s0_n1431 : Tree Nat := .node 1 s0_n1351 s0_n1116
theorem s0_p343 (x : Nat → Bool) : add (s0_n1099.eval x) (bn325.eval x) = (s0_n1431.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn245.eval x) (bn9.eval x) (s0_n1351.eval x) (s0_n1116.eval x) (s0_p263 x) (s0_p15 x)
def s0_n1432 : Tree Nat := .node 2 s0_n1431 s0_n1119
theorem s0_p344 (x : Nat → Bool) : add (s0_n1103.eval x) (bn326.eval x) = (s0_n1432.eval x) := merge add true true true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn325.eval x) (bn13.eval x) (s0_n1431.eval x) (s0_n1119.eval x) (s0_p343 x) (s0_p20 x)
def s0_n1433 : Tree Nat := .node 3 s0_n1144 s0_n1432
theorem s0_p345 (x : Nat → Bool) : add (s0_n1103.eval x) (bn327.eval x) = (s0_n1433.eval x) := merge add false true true (x 3) (s0_n1103.eval x) (s0_n1103.eval x) (bn39.eval x) (bn326.eval x) (s0_n1144.eval x) (s0_n1432.eval x) (s0_p48 x) (s0_p344 x)
def s0_n1434 : Tree Nat := .node 4 s0_n1232 s0_n1433
theorem s0_p346 (x : Nat → Bool) : add (s0_n1103.eval x) (bn328.eval x) = (s0_n1434.eval x) := merge add false true true (x 4) (s0_n1103.eval x) (s0_n1103.eval x) (bn126.eval x) (bn327.eval x) (s0_n1232.eval x) (s0_n1433.eval x) (s0_p144 x) (s0_p345 x)
def s0_n1435 : Tree Nat := .node 5 s0_n1288 s0_n1434
theorem s0_p347 (x : Nat → Bool) : add (s0_n1103.eval x) (bn329.eval x) = (s0_n1435.eval x) := merge add false true true (x 5) (s0_n1103.eval x) (s0_n1103.eval x) (bn182.eval x) (bn328.eval x) (s0_n1288.eval x) (s0_n1434.eval x) (s0_p200 x) (s0_p346 x)
def s0_n1436 : Tree Nat := .node 6 s0_n1430 s0_n1435
theorem s0_p348 (x : Nat → Bool) : add (s0_n1103.eval x) (bn330.eval x) = (s0_n1436.eval x) := merge add false true true (x 6) (s0_n1103.eval x) (s0_n1103.eval x) (bn324.eval x) (bn329.eval x) (s0_n1430.eval x) (s0_n1435.eval x) (s0_p342 x) (s0_p347 x)
def s0_n1437 : Tree Nat := .node 7 s0_n1428 s0_n1436
theorem s0_p349 (x : Nat → Bool) : add (s0_n1103.eval x) (bn331.eval x) = (s0_n1437.eval x) := merge add false true true (x 7) (s0_n1103.eval x) (s0_n1103.eval x) (bn322.eval x) (bn330.eval x) (s0_n1428.eval x) (s0_n1436.eval x) (s0_p340 x) (s0_p348 x)
def s0_n1438 : Tree Nat := .node 8 s0_n1419 s0_n1437
theorem s0_p350 (x : Nat → Bool) : add (s0_n1103.eval x) (bn332.eval x) = (s0_n1438.eval x) := merge add false true true (x 8) (s0_n1103.eval x) (s0_n1103.eval x) (bn313.eval x) (bn331.eval x) (s0_n1419.eval x) (s0_n1437.eval x) (s0_p331 x) (s0_p349 x)
def s0_n1439 : Tree Nat := .node 9 s0_n1400 s0_n1438
theorem s0_p351 (x : Nat → Bool) : add (s0_n1103.eval x) (bn333.eval x) = (s0_n1439.eval x) := merge add false true true (x 9) (s0_n1103.eval x) (s0_n1103.eval x) (bn294.eval x) (bn332.eval x) (s0_n1400.eval x) (s0_n1438.eval x) (s0_p312 x) (s0_p350 x)
def s0_n1440 : Tree Nat := .node 10 s0_n1384 s0_n1439
theorem s0_p352 (x : Nat → Bool) : add (s0_n1103.eval x) (bn334.eval x) = (s0_n1440.eval x) := merge add false true true (x 10) (s0_n1103.eval x) (s0_n1103.eval x) (bn278.eval x) (bn333.eval x) (s0_n1384.eval x) (s0_n1439.eval x) (s0_p296 x) (s0_p351 x)
def s0_n1441 : Tree Nat := .node 11 s0_n1308 s0_n1440
theorem s0_p353 (x : Nat → Bool) : add (s0_n1103.eval x) (bn335.eval x) = (s0_n1441.eval x) := merge add false true true (x 11) (s0_n1103.eval x) (s0_n1103.eval x) (bn202.eval x) (bn334.eval x) (s0_n1308.eval x) (s0_n1440.eval x) (s0_p220 x) (s0_p352 x)
def s0_n1442 : Tree Nat := .leaf (90)
theorem s0_p354 (x : Nat → Bool) : add (s0_n1104.eval x) (bn45.eval x) = (s0_n1442.eval x) := rfl
def s0_n1443 : Tree Nat := .node 0 bn0 s0_n1442
theorem s0_p355 (x : Nat → Bool) : add (s0_n1105.eval x) (bn336.eval x) = (s0_n1443.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1104.eval x) (bn0.eval x) (bn45.eval x) (bn0.eval x) (s0_n1442.eval x) (s0_p1 x) (s0_p354 x)
theorem s0_p356 (x : Nat → Bool) : add (s0_n1106.eval x) (bn0.eval x) = (s0_n1106.eval x) := rfl
theorem s0_p357 (x : Nat → Bool) : add (s0_n1107.eval x) (bn24.eval x) = (s0_n1097.eval x) := rfl
def s0_n1444 : Tree Nat := .node 0 s0_n1106 s0_n1097
theorem s0_p358 (x : Nat → Bool) : add (s0_n1108.eval x) (bn337.eval x) = (s0_n1444.eval x) := merge add true true true (x 0) (s0_n1106.eval x) (s0_n1107.eval x) (bn0.eval x) (bn24.eval x) (s0_n1106.eval x) (s0_n1097.eval x) (s0_p356 x) (s0_p357 x)
def s0_n1445 : Tree Nat := .node 1 s0_n1443 s0_n1444
theorem s0_p359 (x : Nat → Bool) : add (s0_n1109.eval x) (bn338.eval x) = (s0_n1445.eval x) := merge add true true true (x 1) (s0_n1105.eval x) (s0_n1108.eval x) (bn336.eval x) (bn337.eval x) (s0_n1443.eval x) (s0_n1444.eval x) (s0_p355 x) (s0_p358 x)
def s0_n1446 : Tree Nat := .leaf (72)
theorem s0_p360 (x : Nat → Bool) : add (s0_n1106.eval x) (bn45.eval x) = (s0_n1446.eval x) := rfl
theorem s0_p361 (x : Nat → Bool) : add (s0_n1107.eval x) (bn50.eval x) = (s0_n1104.eval x) := rfl
def s0_n1447 : Tree Nat := .node 0 s0_n1446 s0_n1104
theorem s0_p362 (x : Nat → Bool) : add (s0_n1108.eval x) (bn339.eval x) = (s0_n1447.eval x) := merge add true true true (x 0) (s0_n1106.eval x) (s0_n1107.eval x) (bn45.eval x) (bn50.eval x) (s0_n1446.eval x) (s0_n1104.eval x) (s0_p360 x) (s0_p361 x)
def s0_n1448 : Tree Nat := .leaf (108)
theorem s0_p363 (x : Nat → Bool) : add (s0_n1110.eval x) (bn50.eval x) = (s0_n1448.eval x) := rfl
def s0_n1449 : Tree Nat := .node 0 s0_n1153 s0_n1448
theorem s0_p364 (x : Nat → Bool) : add (s0_n1111.eval x) (bn340.eval x) = (s0_n1449.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1110.eval x) (bn48.eval x) (bn50.eval x) (s0_n1153.eval x) (s0_n1448.eval x) (s0_p58 x) (s0_p363 x)
def s0_n1450 : Tree Nat := .node 1 s0_n1447 s0_n1449
theorem s0_p365 (x : Nat → Bool) : add (s0_n1112.eval x) (bn341.eval x) = (s0_n1450.eval x) := merge add true true true (x 1) (s0_n1108.eval x) (s0_n1111.eval x) (bn339.eval x) (bn340.eval x) (s0_n1447.eval x) (s0_n1449.eval x) (s0_p362 x) (s0_p364 x)
def s0_n1451 : Tree Nat := .node 2 s0_n1445 s0_n1450
theorem s0_p366 (x : Nat → Bool) : add (s0_n1113.eval x) (bn342.eval x) = (s0_n1451.eval x) := merge add true true true (x 2) (s0_n1109.eval x) (s0_n1112.eval x) (bn338.eval x) (bn341.eval x) (s0_n1445.eval x) (s0_n1450.eval x) (s0_p359 x) (s0_p365 x)
theorem s0_p367 (x : Nat → Bool) : add (s0_n1114.eval x) (bn0.eval x) = (s0_n1114.eval x) := rfl
def s0_n1452 : Tree Nat := .leaf (132)
theorem s0_p368 (x : Nat → Bool) : add (s0_n1115.eval x) (bn24.eval x) = (s0_n1452.eval x) := rfl
def s0_n1453 : Tree Nat := .node 0 s0_n1114 s0_n1452
theorem s0_p369 (x : Nat → Bool) : add (s0_n1116.eval x) (bn337.eval x) = (s0_n1453.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1115.eval x) (bn0.eval x) (bn24.eval x) (s0_n1114.eval x) (s0_n1452.eval x) (s0_p367 x) (s0_p368 x)
def s0_n1454 : Tree Nat := .node 1 s0_n1443 s0_n1453
theorem s0_p370 (x : Nat → Bool) : add (s0_n1117.eval x) (bn338.eval x) = (s0_n1454.eval x) := merge add true true true (x 1) (s0_n1105.eval x) (s0_n1116.eval x) (bn336.eval x) (bn337.eval x) (s0_n1443.eval x) (s0_n1453.eval x) (s0_p355 x) (s0_p369 x)
theorem s0_p371 (x : Nat → Bool) : add (s0_n1114.eval x) (bn45.eval x) = (s0_n1106.eval x) := rfl
theorem s0_p372 (x : Nat → Bool) : add (s0_n1115.eval x) (bn50.eval x) = (s0_n1127.eval x) := rfl
def s0_n1455 : Tree Nat := .node 0 s0_n1106 s0_n1127
theorem s0_p373 (x : Nat → Bool) : add (s0_n1116.eval x) (bn339.eval x) = (s0_n1455.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1115.eval x) (bn45.eval x) (bn50.eval x) (s0_n1106.eval x) (s0_n1127.eval x) (s0_p371 x) (s0_p372 x)
def s0_n1456 : Tree Nat := .leaf (126)
theorem s0_p374 (x : Nat → Bool) : add (s0_n1110.eval x) (bn24.eval x) = (s0_n1456.eval x) := rfl
def s0_n1457 : Tree Nat := .node 0 s0_n1456 s0_n1186
theorem s0_p375 (x : Nat → Bool) : add (s0_n1118.eval x) (bn133.eval x) = (s0_n1457.eval x) := merge add true true true (x 0) (s0_n1110.eval x) (s0_n1100.eval x) (bn24.eval x) (bn79.eval x) (s0_n1456.eval x) (s0_n1186.eval x) (s0_p374 x) (s0_p95 x)
def s0_n1458 : Tree Nat := .node 1 s0_n1455 s0_n1457
theorem s0_p376 (x : Nat → Bool) : add (s0_n1119.eval x) (bn343.eval x) = (s0_n1458.eval x) := merge add true true true (x 1) (s0_n1116.eval x) (s0_n1118.eval x) (bn339.eval x) (bn133.eval x) (s0_n1455.eval x) (s0_n1457.eval x) (s0_p373 x) (s0_p375 x)
def s0_n1459 : Tree Nat := .node 2 s0_n1454 s0_n1458
theorem s0_p377 (x : Nat → Bool) : add (s0_n1120.eval x) (bn344.eval x) = (s0_n1459.eval x) := merge add true true true (x 2) (s0_n1117.eval x) (s0_n1119.eval x) (bn338.eval x) (bn343.eval x) (s0_n1454.eval x) (s0_n1458.eval x) (s0_p370 x) (s0_p376 x)
def s0_n1460 : Tree Nat := .node 3 s0_n1451 s0_n1459
theorem s0_p378 (x : Nat → Bool) : add (s0_n1121.eval x) (bn345.eval x) = (s0_n1460.eval x) := merge add true true true (x 3) (s0_n1113.eval x) (s0_n1120.eval x) (bn342.eval x) (bn344.eval x) (s0_n1451.eval x) (s0_n1459.eval x) (s0_p366 x) (s0_p377 x)
def s0_n1461 : Tree Nat := .node 4 s0_n1103 s0_n1460
theorem s0_p379 (x : Nat → Bool) : add (s0_n1122.eval x) (bn346.eval x) = (s0_n1461.eval x) := merge add true true true (x 4) (s0_n1103.eval x) (s0_n1121.eval x) (bn0.eval x) (bn345.eval x) (s0_n1103.eval x) (s0_n1460.eval x) (s0_p0 x) (s0_p378 x)
def s0_n1462 : Tree Nat := .node 5 s0_n1103 s0_n1461
theorem s0_p380 (x : Nat → Bool) : add (s0_n1123.eval x) (bn347.eval x) = (s0_n1462.eval x) := merge add true true true (x 5) (s0_n1103.eval x) (s0_n1122.eval x) (bn0.eval x) (bn346.eval x) (s0_n1103.eval x) (s0_n1461.eval x) (s0_p0 x) (s0_p379 x)
theorem s0_p381 (x : Nat → Bool) : add (s0_n1124.eval x) (bn20.eval x) = (s0_n1106.eval x) := rfl
theorem s0_p382 (x : Nat → Bool) : add (s0_n1125.eval x) (bn348.eval x) = (s0_n1133.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1124.eval x) (bn0.eval x) (bn20.eval x) (bn0.eval x) (s0_n1106.eval x) (s0_p1 x) (s0_p381 x)
theorem s0_p383 (x : Nat → Bool) : add (s0_n1126.eval x) (bn18.eval x) = (s0_n1106.eval x) := rfl
theorem s0_p384 (x : Nat → Bool) : add (s0_n1127.eval x) (bn21.eval x) = (s0_n1448.eval x) := rfl
def s0_n1463 : Tree Nat := .node 0 s0_n1106 s0_n1448
theorem s0_p385 (x : Nat → Bool) : add (s0_n1128.eval x) (bn349.eval x) = (s0_n1463.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn18.eval x) (bn21.eval x) (s0_n1106.eval x) (s0_n1448.eval x) (s0_p383 x) (s0_p384 x)
def s0_n1464 : Tree Nat := .node 1 s0_n1133 s0_n1463
theorem s0_p386 (x : Nat → Bool) : add (s0_n1129.eval x) (bn350.eval x) = (s0_n1464.eval x) := merge add true true true (x 1) (s0_n1125.eval x) (s0_n1128.eval x) (bn348.eval x) (bn349.eval x) (s0_n1133.eval x) (s0_n1463.eval x) (s0_p382 x) (s0_p385 x)
theorem s0_p387 (x : Nat → Bool) : add (s0_n1126.eval x) (bn20.eval x) = (s0_n1446.eval x) := rfl
theorem s0_p388 (x : Nat → Bool) : add (s0_n1127.eval x) (bn24.eval x) = (s0_n1442.eval x) := rfl
def s0_n1465 : Tree Nat := .node 0 s0_n1446 s0_n1442
theorem s0_p389 (x : Nat → Bool) : add (s0_n1128.eval x) (bn351.eval x) = (s0_n1465.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn20.eval x) (bn24.eval x) (s0_n1446.eval x) (s0_n1442.eval x) (s0_p387 x) (s0_p388 x)
theorem s0_p390 (x : Nat → Bool) : add (s0_n1114.eval x) (bn21.eval x) = (s0_n1442.eval x) := rfl
theorem s0_p391 (x : Nat → Bool) : add (s0_n1107.eval x) (bn25.eval x) = (s0_n1448.eval x) := rfl
def s0_n1466 : Tree Nat := .node 0 s0_n1442 s0_n1448
theorem s0_p392 (x : Nat → Bool) : add (s0_n1130.eval x) (bn352.eval x) = (s0_n1466.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1107.eval x) (bn21.eval x) (bn25.eval x) (s0_n1442.eval x) (s0_n1448.eval x) (s0_p390 x) (s0_p391 x)
def s0_n1467 : Tree Nat := .node 1 s0_n1465 s0_n1466
theorem s0_p393 (x : Nat → Bool) : add (s0_n1131.eval x) (bn353.eval x) = (s0_n1467.eval x) := merge add true true true (x 1) (s0_n1128.eval x) (s0_n1130.eval x) (bn351.eval x) (bn352.eval x) (s0_n1465.eval x) (s0_n1466.eval x) (s0_p389 x) (s0_p392 x)
def s0_n1468 : Tree Nat := .node 2 s0_n1464 s0_n1467
theorem s0_p394 (x : Nat → Bool) : add (s0_n1132.eval x) (bn354.eval x) = (s0_n1468.eval x) := merge add true true true (x 2) (s0_n1129.eval x) (s0_n1131.eval x) (bn350.eval x) (bn353.eval x) (s0_n1464.eval x) (s0_n1467.eval x) (s0_p386 x) (s0_p393 x)
theorem s0_p395 (x : Nat → Bool) : add (s0_n1106.eval x) (bn20.eval x) = (s0_n1442.eval x) := rfl
theorem s0_p396 (x : Nat → Bool) : add (s0_n1133.eval x) (bn348.eval x) = (s0_n1443.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1106.eval x) (bn0.eval x) (bn20.eval x) (bn0.eval x) (s0_n1442.eval x) (s0_p1 x) (s0_p395 x)
theorem s0_p397 (x : Nat → Bool) : add (s0_n1134.eval x) (bn349.eval x) = (s0_n1455.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn18.eval x) (bn21.eval x) (s0_n1106.eval x) (s0_n1127.eval x) (s0_p383 x) (s0_p28 x)
def s0_n1469 : Tree Nat := .node 1 s0_n1443 s0_n1455
theorem s0_p398 (x : Nat → Bool) : add (s0_n1135.eval x) (bn350.eval x) = (s0_n1469.eval x) := merge add true true true (x 1) (s0_n1133.eval x) (s0_n1134.eval x) (bn348.eval x) (bn349.eval x) (s0_n1443.eval x) (s0_n1455.eval x) (s0_p396 x) (s0_p397 x)
def s0_n1470 : Tree Nat := .node 0 s0_n1446 s0_n1114
theorem s0_p399 (x : Nat → Bool) : add (s0_n1134.eval x) (bn351.eval x) = (s0_n1470.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn20.eval x) (bn24.eval x) (s0_n1446.eval x) (s0_n1114.eval x) (s0_p387 x) (s0_p31 x)
def s0_n1471 : Tree Nat := .node 1 s0_n1470 s0_n1466
theorem s0_p400 (x : Nat → Bool) : add (s0_n1136.eval x) (bn353.eval x) = (s0_n1471.eval x) := merge add true true true (x 1) (s0_n1134.eval x) (s0_n1130.eval x) (bn351.eval x) (bn352.eval x) (s0_n1470.eval x) (s0_n1466.eval x) (s0_p399 x) (s0_p392 x)
def s0_n1472 : Tree Nat := .node 2 s0_n1469 s0_n1471
theorem s0_p401 (x : Nat → Bool) : add (s0_n1137.eval x) (bn354.eval x) = (s0_n1472.eval x) := merge add true true true (x 2) (s0_n1135.eval x) (s0_n1136.eval x) (bn350.eval x) (bn353.eval x) (s0_n1469.eval x) (s0_n1471.eval x) (s0_p398 x) (s0_p400 x)
def s0_n1473 : Tree Nat := .node 3 s0_n1468 s0_n1472
theorem s0_p402 (x : Nat → Bool) : add (s0_n1138.eval x) (bn354.eval x) = (s0_n1473.eval x) := merge add true false true (x 3) (s0_n1132.eval x) (s0_n1137.eval x) (bn354.eval x) (bn354.eval x) (s0_n1468.eval x) (s0_n1472.eval x) (s0_p394 x) (s0_p401 x)
def s0_n1474 : Tree Nat := .node 4 s0_n1103 s0_n1473
theorem s0_p403 (x : Nat → Bool) : add (s0_n1139.eval x) (bn355.eval x) = (s0_n1474.eval x) := merge add true true true (x 4) (s0_n1103.eval x) (s0_n1138.eval x) (bn0.eval x) (bn354.eval x) (s0_n1103.eval x) (s0_n1473.eval x) (s0_p0 x) (s0_p402 x)
theorem s0_p404 (x : Nat → Bool) : add (s0_n1104.eval x) (bn21.eval x) = (s0_n1114.eval x) := rfl
def s0_n1475 : Tree Nat := .node 0 bn0 s0_n1114
theorem s0_p405 (x : Nat → Bool) : add (s0_n1105.eval x) (bn356.eval x) = (s0_n1475.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1104.eval x) (bn0.eval x) (bn21.eval x) (bn0.eval x) (s0_n1114.eval x) (s0_p1 x) (s0_p404 x)
theorem s0_p406 (x : Nat → Bool) : add (s0_n1106.eval x) (bn18.eval x) = (s0_n1104.eval x) := rfl
theorem s0_p407 (x : Nat → Bool) : add (s0_n1107.eval x) (bn21.eval x) = (s0_n1155.eval x) := rfl
def s0_n1476 : Tree Nat := .node 0 s0_n1104 s0_n1155
theorem s0_p408 (x : Nat → Bool) : add (s0_n1108.eval x) (bn349.eval x) = (s0_n1476.eval x) := merge add true true true (x 0) (s0_n1106.eval x) (s0_n1107.eval x) (bn18.eval x) (bn21.eval x) (s0_n1104.eval x) (s0_n1155.eval x) (s0_p406 x) (s0_p407 x)
def s0_n1477 : Tree Nat := .node 1 s0_n1475 s0_n1476
theorem s0_p409 (x : Nat → Bool) : add (s0_n1109.eval x) (bn357.eval x) = (s0_n1477.eval x) := merge add true true true (x 1) (s0_n1105.eval x) (s0_n1108.eval x) (bn356.eval x) (bn349.eval x) (s0_n1475.eval x) (s0_n1476.eval x) (s0_p405 x) (s0_p408 x)
theorem s0_p410 (x : Nat → Bool) : add (s0_n1106.eval x) (bn21.eval x) = (s0_n1124.eval x) := rfl
def s0_n1478 : Tree Nat := .node 0 s0_n1124 s0_n1097
theorem s0_p411 (x : Nat → Bool) : add (s0_n1108.eval x) (bn358.eval x) = (s0_n1478.eval x) := merge add true true true (x 0) (s0_n1106.eval x) (s0_n1107.eval x) (bn21.eval x) (bn24.eval x) (s0_n1124.eval x) (s0_n1097.eval x) (s0_p410 x) (s0_p357 x)
theorem s0_p412 (x : Nat → Bool) : add (s0_n1110.eval x) (bn25.eval x) = (s0_n1127.eval x) := rfl
theorem s0_p413 (x : Nat → Bool) : add (s0_n1111.eval x) (bn352.eval x) = (s0_n1127.eval x) := merge add true true false (x 0) (s0_n1097.eval x) (s0_n1110.eval x) (bn21.eval x) (bn25.eval x) (s0_n1127.eval x) (s0_n1127.eval x) (s0_p28 x) (s0_p412 x)
def s0_n1479 : Tree Nat := .node 1 s0_n1478 s0_n1127
theorem s0_p414 (x : Nat → Bool) : add (s0_n1112.eval x) (bn359.eval x) = (s0_n1479.eval x) := merge add true true true (x 1) (s0_n1108.eval x) (s0_n1111.eval x) (bn358.eval x) (bn352.eval x) (s0_n1478.eval x) (s0_n1127.eval x) (s0_p411 x) (s0_p413 x)
def s0_n1480 : Tree Nat := .node 2 s0_n1477 s0_n1479
theorem s0_p415 (x : Nat → Bool) : add (s0_n1113.eval x) (bn360.eval x) = (s0_n1480.eval x) := merge add true true true (x 2) (s0_n1109.eval x) (s0_n1112.eval x) (bn357.eval x) (bn359.eval x) (s0_n1477.eval x) (s0_n1479.eval x) (s0_p409 x) (s0_p414 x)
theorem s0_p416 (x : Nat → Bool) : add (s0_n1114.eval x) (bn18.eval x) = (s0_n1127.eval x) := rfl
theorem s0_p417 (x : Nat → Bool) : add (s0_n1115.eval x) (bn21.eval x) = (s0_n1110.eval x) := rfl
def s0_n1481 : Tree Nat := .node 0 s0_n1127 s0_n1110
theorem s0_p418 (x : Nat → Bool) : add (s0_n1116.eval x) (bn349.eval x) = (s0_n1481.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1115.eval x) (bn18.eval x) (bn21.eval x) (s0_n1127.eval x) (s0_n1110.eval x) (s0_p416 x) (s0_p417 x)
def s0_n1482 : Tree Nat := .node 1 s0_n1475 s0_n1481
theorem s0_p419 (x : Nat → Bool) : add (s0_n1117.eval x) (bn357.eval x) = (s0_n1482.eval x) := merge add true true true (x 1) (s0_n1105.eval x) (s0_n1116.eval x) (bn356.eval x) (bn349.eval x) (s0_n1475.eval x) (s0_n1481.eval x) (s0_p405 x) (s0_p418 x)
def s0_n1483 : Tree Nat := .node 0 s0_n1442 s0_n1452
theorem s0_p420 (x : Nat → Bool) : add (s0_n1116.eval x) (bn358.eval x) = (s0_n1483.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1115.eval x) (bn21.eval x) (bn24.eval x) (s0_n1442.eval x) (s0_n1452.eval x) (s0_p390 x) (s0_p368 x)
theorem s0_p421 (x : Nat → Bool) : add (s0_n1110.eval x) (bn21.eval x) = (s0_n1107.eval x) := rfl
theorem s0_p422 (x : Nat → Bool) : add (s0_n1118.eval x) (bn352.eval x) = (s0_n1107.eval x) := merge add true true false (x 0) (s0_n1110.eval x) (s0_n1100.eval x) (bn21.eval x) (bn25.eval x) (s0_n1107.eval x) (s0_n1107.eval x) (s0_p421 x) (s0_p32 x)
def s0_n1484 : Tree Nat := .node 1 s0_n1483 s0_n1107
theorem s0_p423 (x : Nat → Bool) : add (s0_n1119.eval x) (bn359.eval x) = (s0_n1484.eval x) := merge add true true true (x 1) (s0_n1116.eval x) (s0_n1118.eval x) (bn358.eval x) (bn352.eval x) (s0_n1483.eval x) (s0_n1107.eval x) (s0_p420 x) (s0_p422 x)
def s0_n1485 : Tree Nat := .node 2 s0_n1482 s0_n1484
theorem s0_p424 (x : Nat → Bool) : add (s0_n1120.eval x) (bn360.eval x) = (s0_n1485.eval x) := merge add true true true (x 2) (s0_n1117.eval x) (s0_n1119.eval x) (bn357.eval x) (bn359.eval x) (s0_n1482.eval x) (s0_n1484.eval x) (s0_p419 x) (s0_p423 x)
def s0_n1486 : Tree Nat := .node 3 s0_n1480 s0_n1485
theorem s0_p425 (x : Nat → Bool) : add (s0_n1121.eval x) (bn360.eval x) = (s0_n1486.eval x) := merge add true false true (x 3) (s0_n1113.eval x) (s0_n1120.eval x) (bn360.eval x) (bn360.eval x) (s0_n1480.eval x) (s0_n1485.eval x) (s0_p415 x) (s0_p424 x)
def s0_n1487 : Tree Nat := .node 4 s0_n1103 s0_n1486
theorem s0_p426 (x : Nat → Bool) : add (s0_n1122.eval x) (bn361.eval x) = (s0_n1487.eval x) := merge add true true true (x 4) (s0_n1103.eval x) (s0_n1121.eval x) (bn0.eval x) (bn360.eval x) (s0_n1103.eval x) (s0_n1486.eval x) (s0_p0 x) (s0_p425 x)
def s0_n1488 : Tree Nat := .node 5 s0_n1474 s0_n1487
theorem s0_p427 (x : Nat → Bool) : add (s0_n1140.eval x) (bn362.eval x) = (s0_n1488.eval x) := merge add true true true (x 5) (s0_n1139.eval x) (s0_n1122.eval x) (bn355.eval x) (bn361.eval x) (s0_n1474.eval x) (s0_n1487.eval x) (s0_p403 x) (s0_p426 x)
def s0_n1489 : Tree Nat := .node 6 s0_n1462 s0_n1488
theorem s0_p428 (x : Nat → Bool) : add (s0_n1141.eval x) (bn363.eval x) = (s0_n1489.eval x) := merge add true true true (x 6) (s0_n1123.eval x) (s0_n1140.eval x) (bn347.eval x) (bn362.eval x) (s0_n1462.eval x) (s0_n1488.eval x) (s0_p380 x) (s0_p427 x)
theorem s0_p429 (x : Nat → Bool) : add (bn1.eval x) (bn3.eval x) = (s0_n1126.eval x) := rfl
theorem s0_p430 (x : Nat → Bool) : add (s0_n1104.eval x) (bn20.eval x) = (s0_n1448.eval x) := rfl
def s0_n1490 : Tree Nat := .node 0 s0_n1126 s0_n1448
theorem s0_p431 (x : Nat → Bool) : add (s0_n1142.eval x) (bn364.eval x) = (s0_n1490.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1104.eval x) (bn3.eval x) (bn20.eval x) (s0_n1126.eval x) (s0_n1448.eval x) (s0_p429 x) (s0_p430 x)
def s0_n1491 : Tree Nat := .node 1 s0_n1490 s0_n1476
theorem s0_p432 (x : Nat → Bool) : add (s0_n1143.eval x) (bn365.eval x) = (s0_n1491.eval x) := merge add true true true (x 1) (s0_n1142.eval x) (s0_n1108.eval x) (bn364.eval x) (bn349.eval x) (s0_n1490.eval x) (s0_n1476.eval x) (s0_p431 x) (s0_p408 x)
def s0_n1492 : Tree Nat := .node 0 s0_n1442 s0_n1097
theorem s0_p433 (x : Nat → Bool) : add (s0_n1108.eval x) (bn351.eval x) = (s0_n1492.eval x) := merge add true true true (x 0) (s0_n1106.eval x) (s0_n1107.eval x) (bn20.eval x) (bn24.eval x) (s0_n1442.eval x) (s0_n1097.eval x) (s0_p395 x) (s0_p357 x)
def s0_n1493 : Tree Nat := .node 1 s0_n1492 s0_n1127
theorem s0_p434 (x : Nat → Bool) : add (s0_n1112.eval x) (bn353.eval x) = (s0_n1493.eval x) := merge add true true true (x 1) (s0_n1108.eval x) (s0_n1111.eval x) (bn351.eval x) (bn352.eval x) (s0_n1492.eval x) (s0_n1127.eval x) (s0_p433 x) (s0_p413 x)
def s0_n1494 : Tree Nat := .node 2 s0_n1491 s0_n1493
theorem s0_p435 (x : Nat → Bool) : add (s0_n1144.eval x) (bn366.eval x) = (s0_n1494.eval x) := merge add true true true (x 2) (s0_n1143.eval x) (s0_n1112.eval x) (bn365.eval x) (bn353.eval x) (s0_n1491.eval x) (s0_n1493.eval x) (s0_p432 x) (s0_p434 x)
def s0_n1495 : Tree Nat := .node 1 s0_n1490 s0_n1481
theorem s0_p436 (x : Nat → Bool) : add (s0_n1145.eval x) (bn365.eval x) = (s0_n1495.eval x) := merge add true true true (x 1) (s0_n1142.eval x) (s0_n1116.eval x) (bn364.eval x) (bn349.eval x) (s0_n1490.eval x) (s0_n1481.eval x) (s0_p431 x) (s0_p418 x)
theorem s0_p437 (x : Nat → Bool) : add (s0_n1114.eval x) (bn20.eval x) = (s0_n1104.eval x) := rfl
def s0_n1496 : Tree Nat := .node 0 s0_n1104 s0_n1452
theorem s0_p438 (x : Nat → Bool) : add (s0_n1116.eval x) (bn351.eval x) = (s0_n1496.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1115.eval x) (bn20.eval x) (bn24.eval x) (s0_n1104.eval x) (s0_n1452.eval x) (s0_p437 x) (s0_p368 x)
def s0_n1497 : Tree Nat := .node 1 s0_n1496 s0_n1107
theorem s0_p439 (x : Nat → Bool) : add (s0_n1119.eval x) (bn353.eval x) = (s0_n1497.eval x) := merge add true true true (x 1) (s0_n1116.eval x) (s0_n1118.eval x) (bn351.eval x) (bn352.eval x) (s0_n1496.eval x) (s0_n1107.eval x) (s0_p438 x) (s0_p422 x)
def s0_n1498 : Tree Nat := .node 2 s0_n1495 s0_n1497
theorem s0_p440 (x : Nat → Bool) : add (s0_n1146.eval x) (bn366.eval x) = (s0_n1498.eval x) := merge add true true true (x 2) (s0_n1145.eval x) (s0_n1119.eval x) (bn365.eval x) (bn353.eval x) (s0_n1495.eval x) (s0_n1497.eval x) (s0_p436 x) (s0_p439 x)
def s0_n1499 : Tree Nat := .node 3 s0_n1494 s0_n1498
theorem s0_p441 (x : Nat → Bool) : add (s0_n1147.eval x) (bn366.eval x) = (s0_n1499.eval x) := merge add true false true (x 3) (s0_n1144.eval x) (s0_n1146.eval x) (bn366.eval x) (bn366.eval x) (s0_n1494.eval x) (s0_n1498.eval x) (s0_p435 x) (s0_p440 x)
def s0_n1500 : Tree Nat := .node 4 s0_n1473 s0_n1499
theorem s0_p442 (x : Nat → Bool) : add (s0_n1148.eval x) (bn367.eval x) = (s0_n1500.eval x) := merge add true true true (x 4) (s0_n1138.eval x) (s0_n1147.eval x) (bn354.eval x) (bn366.eval x) (s0_n1473.eval x) (s0_n1499.eval x) (s0_p402 x) (s0_p441 x)
def s0_n1501 : Tree Nat := .node 5 s0_n1474 s0_n1500
theorem s0_p443 (x : Nat → Bool) : add (s0_n1149.eval x) (bn368.eval x) = (s0_n1501.eval x) := merge add true true true (x 5) (s0_n1139.eval x) (s0_n1148.eval x) (bn355.eval x) (bn367.eval x) (s0_n1474.eval x) (s0_n1500.eval x) (s0_p403 x) (s0_p442 x)
theorem s0_p444 (x : Nat → Bool) : add (s0_n1150.eval x) (bn1.eval x) = (s0_n1442.eval x) := rfl
theorem s0_p445 (x : Nat → Bool) : add (s0_n1114.eval x) (bn3.eval x) = (s0_n1097.eval x) := rfl
theorem s0_p446 (x : Nat → Bool) : add (s0_n1151.eval x) (bn369.eval x) = (s0_n1492.eval x) := merge add true true true (x 0) (s0_n1150.eval x) (s0_n1114.eval x) (bn1.eval x) (bn3.eval x) (s0_n1442.eval x) (s0_n1097.eval x) (s0_p444 x) (s0_p445 x)
def s0_n1502 : Tree Nat := .node 1 s0_n1133 s0_n1492
theorem s0_p447 (x : Nat → Bool) : add (s0_n1152.eval x) (bn370.eval x) = (s0_n1502.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1151.eval x) (bn29.eval x) (bn369.eval x) (s0_n1133.eval x) (s0_n1492.eval x) (s0_p36 x) (s0_p446 x)
theorem s0_p448 (x : Nat → Bool) : add (s0_n1150.eval x) (bn3.eval x) = (s0_n1446.eval x) := rfl
theorem s0_p449 (x : Nat → Bool) : add (s0_n1153.eval x) (bn0.eval x) = (s0_n1153.eval x) := rfl
def s0_n1503 : Tree Nat := .node 0 s0_n1446 s0_n1153
theorem s0_p450 (x : Nat → Bool) : add (s0_n1154.eval x) (bn371.eval x) = (s0_n1503.eval x) := merge add true true true (x 0) (s0_n1150.eval x) (s0_n1153.eval x) (bn3.eval x) (bn0.eval x) (s0_n1446.eval x) (s0_n1153.eval x) (s0_p448 x) (s0_p449 x)
theorem s0_p451 (x : Nat → Bool) : add (s0_n1124.eval x) (bn3.eval x) = (s0_n1104.eval x) := rfl
theorem s0_p452 (x : Nat → Bool) : add (s0_n1155.eval x) (bn5.eval x) = (s0_n1448.eval x) := rfl
def s0_n1504 : Tree Nat := .node 0 s0_n1104 s0_n1448
theorem s0_p453 (x : Nat → Bool) : add (s0_n1156.eval x) (bn372.eval x) = (s0_n1504.eval x) := merge add true true true (x 0) (s0_n1124.eval x) (s0_n1155.eval x) (bn3.eval x) (bn5.eval x) (s0_n1104.eval x) (s0_n1448.eval x) (s0_p451 x) (s0_p452 x)
def s0_n1505 : Tree Nat := .node 1 s0_n1503 s0_n1504
theorem s0_p454 (x : Nat → Bool) : add (s0_n1157.eval x) (bn373.eval x) = (s0_n1505.eval x) := merge add true true true (x 1) (s0_n1154.eval x) (s0_n1156.eval x) (bn371.eval x) (bn372.eval x) (s0_n1503.eval x) (s0_n1504.eval x) (s0_p450 x) (s0_p453 x)
def s0_n1506 : Tree Nat := .node 2 s0_n1502 s0_n1505
theorem s0_p455 (x : Nat → Bool) : add (s0_n1158.eval x) (bn374.eval x) = (s0_n1506.eval x) := merge add true true true (x 2) (s0_n1152.eval x) (s0_n1157.eval x) (bn370.eval x) (bn373.eval x) (s0_n1502.eval x) (s0_n1505.eval x) (s0_p447 x) (s0_p454 x)
theorem s0_p456 (x : Nat → Bool) : add (bn1.eval x) (bn1.eval x) = (s0_n1106.eval x) := rfl
theorem s0_p457 (x : Nat → Bool) : add (s0_n1159.eval x) (bn369.eval x) = (s0_n1444.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1114.eval x) (bn1.eval x) (bn3.eval x) (s0_n1106.eval x) (s0_n1097.eval x) (s0_p456 x) (s0_p445 x)
def s0_n1507 : Tree Nat := .node 1 s0_n1133 s0_n1444
theorem s0_p458 (x : Nat → Bool) : add (s0_n1160.eval x) (bn370.eval x) = (s0_n1507.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn29.eval x) (bn369.eval x) (s0_n1133.eval x) (s0_n1444.eval x) (s0_p36 x) (s0_p457 x)
def s0_n1508 : Tree Nat := .node 0 s0_n1126 s0_n1114
theorem s0_p459 (x : Nat → Bool) : add (s0_n1159.eval x) (bn371.eval x) = (s0_n1508.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1114.eval x) (bn3.eval x) (bn0.eval x) (s0_n1126.eval x) (s0_n1114.eval x) (s0_p429 x) (s0_p367 x)
def s0_n1509 : Tree Nat := .node 1 s0_n1508 s0_n1504
theorem s0_p460 (x : Nat → Bool) : add (s0_n1161.eval x) (bn373.eval x) = (s0_n1509.eval x) := merge add true true true (x 1) (s0_n1159.eval x) (s0_n1156.eval x) (bn371.eval x) (bn372.eval x) (s0_n1508.eval x) (s0_n1504.eval x) (s0_p459 x) (s0_p453 x)
def s0_n1510 : Tree Nat := .node 2 s0_n1507 s0_n1509
theorem s0_p461 (x : Nat → Bool) : add (s0_n1162.eval x) (bn374.eval x) = (s0_n1510.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1161.eval x) (bn370.eval x) (bn373.eval x) (s0_n1507.eval x) (s0_n1509.eval x) (s0_p458 x) (s0_p460 x)
def s0_n1511 : Tree Nat := .node 3 s0_n1506 s0_n1510
theorem s0_p462 (x : Nat → Bool) : add (s0_n1163.eval x) (bn374.eval x) = (s0_n1511.eval x) := merge add true false true (x 3) (s0_n1158.eval x) (s0_n1162.eval x) (bn374.eval x) (bn374.eval x) (s0_n1506.eval x) (s0_n1510.eval x) (s0_p455 x) (s0_p461 x)
theorem s0_p463 (x : Nat → Bool) : add (bn3.eval x) (bn1.eval x) = (s0_n1126.eval x) := rfl
def s0_n1512 : Tree Nat := .node 0 s0_n1126 s0_n1104
theorem s0_p464 (x : Nat → Bool) : add (s0_n1164.eval x) (bn369.eval x) = (s0_n1512.eval x) := merge add true true true (x 0) (bn3.eval x) (s0_n1124.eval x) (bn1.eval x) (bn3.eval x) (s0_n1126.eval x) (s0_n1104.eval x) (s0_p463 x) (s0_p451 x)
theorem s0_p465 (x : Nat → Bool) : add (s0_n1126.eval x) (bn1.eval x) = (s0_n1448.eval x) := rfl
theorem s0_p466 (x : Nat → Bool) : add (s0_n1127.eval x) (bn3.eval x) = (s0_n1155.eval x) := rfl
def s0_n1513 : Tree Nat := .node 0 s0_n1448 s0_n1155
theorem s0_p467 (x : Nat → Bool) : add (s0_n1128.eval x) (bn369.eval x) = (s0_n1513.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn1.eval x) (bn3.eval x) (s0_n1448.eval x) (s0_n1155.eval x) (s0_p465 x) (s0_p466 x)
def s0_n1514 : Tree Nat := .node 1 s0_n1512 s0_n1513
theorem s0_p468 (x : Nat → Bool) : add (s0_n1165.eval x) (bn369.eval x) = (s0_n1514.eval x) := merge add true false true (x 1) (s0_n1164.eval x) (s0_n1128.eval x) (bn369.eval x) (bn369.eval x) (s0_n1512.eval x) (s0_n1513.eval x) (s0_p464 x) (s0_p467 x)
theorem s0_p469 (x : Nat → Bool) : add (s0_n1126.eval x) (bn3.eval x) = (s0_n1442.eval x) := rfl
theorem s0_p470 (x : Nat → Bool) : add (s0_n1127.eval x) (bn0.eval x) = (s0_n1127.eval x) := rfl
def s0_n1515 : Tree Nat := .node 0 s0_n1442 s0_n1127
theorem s0_p471 (x : Nat → Bool) : add (s0_n1128.eval x) (bn371.eval x) = (s0_n1515.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn3.eval x) (bn0.eval x) (s0_n1442.eval x) (s0_n1127.eval x) (s0_p469 x) (s0_p470 x)
theorem s0_p472 (x : Nat → Bool) : add (s0_n1107.eval x) (bn5.eval x) = (s0_n1127.eval x) := rfl
def s0_n1516 : Tree Nat := .node 0 s0_n1097 s0_n1127
theorem s0_p473 (x : Nat → Bool) : add (s0_n1130.eval x) (bn372.eval x) = (s0_n1516.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1107.eval x) (bn3.eval x) (bn5.eval x) (s0_n1097.eval x) (s0_n1127.eval x) (s0_p445 x) (s0_p472 x)
def s0_n1517 : Tree Nat := .node 1 s0_n1515 s0_n1516
theorem s0_p474 (x : Nat → Bool) : add (s0_n1131.eval x) (bn373.eval x) = (s0_n1517.eval x) := merge add true true true (x 1) (s0_n1128.eval x) (s0_n1130.eval x) (bn371.eval x) (bn372.eval x) (s0_n1515.eval x) (s0_n1516.eval x) (s0_p471 x) (s0_p473 x)
def s0_n1518 : Tree Nat := .node 2 s0_n1514 s0_n1517
theorem s0_p475 (x : Nat → Bool) : add (s0_n1166.eval x) (bn375.eval x) = (s0_n1518.eval x) := merge add true true true (x 2) (s0_n1165.eval x) (s0_n1131.eval x) (bn369.eval x) (bn373.eval x) (s0_n1514.eval x) (s0_n1517.eval x) (s0_p468 x) (s0_p474 x)
theorem s0_p476 (x : Nat → Bool) : add (s0_n1106.eval x) (bn3.eval x) = (s0_n1448.eval x) := rfl
theorem s0_p477 (x : Nat → Bool) : add (s0_n1167.eval x) (bn369.eval x) = (s0_n1490.eval x) := merge add true true true (x 0) (bn3.eval x) (s0_n1106.eval x) (bn1.eval x) (bn3.eval x) (s0_n1126.eval x) (s0_n1448.eval x) (s0_p463 x) (s0_p476 x)
def s0_n1519 : Tree Nat := .node 0 s0_n1448 s0_n1107
theorem s0_p478 (x : Nat → Bool) : add (s0_n1134.eval x) (bn369.eval x) = (s0_n1519.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn1.eval x) (bn3.eval x) (s0_n1448.eval x) (s0_n1107.eval x) (s0_p465 x) (s0_p5 x)
def s0_n1520 : Tree Nat := .node 1 s0_n1490 s0_n1519
theorem s0_p479 (x : Nat → Bool) : add (s0_n1168.eval x) (bn369.eval x) = (s0_n1520.eval x) := merge add true false true (x 1) (s0_n1167.eval x) (s0_n1134.eval x) (bn369.eval x) (bn369.eval x) (s0_n1490.eval x) (s0_n1519.eval x) (s0_p477 x) (s0_p478 x)
theorem s0_p480 (x : Nat → Bool) : add (s0_n1134.eval x) (bn371.eval x) = (s0_n1492.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn3.eval x) (bn0.eval x) (s0_n1442.eval x) (s0_n1097.eval x) (s0_p469 x) (s0_p8 x)
def s0_n1521 : Tree Nat := .node 1 s0_n1492 s0_n1516
theorem s0_p481 (x : Nat → Bool) : add (s0_n1136.eval x) (bn373.eval x) = (s0_n1521.eval x) := merge add true true true (x 1) (s0_n1134.eval x) (s0_n1130.eval x) (bn371.eval x) (bn372.eval x) (s0_n1492.eval x) (s0_n1516.eval x) (s0_p480 x) (s0_p473 x)
def s0_n1522 : Tree Nat := .node 2 s0_n1520 s0_n1521
theorem s0_p482 (x : Nat → Bool) : add (s0_n1169.eval x) (bn375.eval x) = (s0_n1522.eval x) := merge add true true true (x 2) (s0_n1168.eval x) (s0_n1136.eval x) (bn369.eval x) (bn373.eval x) (s0_n1520.eval x) (s0_n1521.eval x) (s0_p479 x) (s0_p481 x)
def s0_n1523 : Tree Nat := .node 3 s0_n1518 s0_n1522
theorem s0_p483 (x : Nat → Bool) : add (s0_n1170.eval x) (bn375.eval x) = (s0_n1523.eval x) := merge add true false true (x 3) (s0_n1166.eval x) (s0_n1169.eval x) (bn375.eval x) (bn375.eval x) (s0_n1518.eval x) (s0_n1522.eval x) (s0_p475 x) (s0_p482 x)
def s0_n1524 : Tree Nat := .node 4 s0_n1511 s0_n1523
theorem s0_p484 (x : Nat → Bool) : add (s0_n1171.eval x) (bn376.eval x) = (s0_n1524.eval x) := merge add true true true (x 4) (s0_n1163.eval x) (s0_n1170.eval x) (bn374.eval x) (bn375.eval x) (s0_n1511.eval x) (s0_n1523.eval x) (s0_p462 x) (s0_p483 x)
theorem s0_p485 (x : Nat → Bool) : add (s0_n1125.eval x) (bn29.eval x) = (s0_n1105.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1124.eval x) (bn0.eval x) (bn3.eval x) (bn0.eval x) (s0_n1104.eval x) (s0_p1 x) (s0_p451 x)
theorem s0_p486 (x : Nat → Bool) : add (s0_n1172.eval x) (bn1.eval x) = (s0_n1114.eval x) := rfl
def s0_n1525 : Tree Nat := .node 0 s0_n1114 s0_n1155
theorem s0_p487 (x : Nat → Bool) : add (s0_n1173.eval x) (bn369.eval x) = (s0_n1525.eval x) := merge add true true true (x 0) (s0_n1172.eval x) (s0_n1127.eval x) (bn1.eval x) (bn3.eval x) (s0_n1114.eval x) (s0_n1155.eval x) (s0_p486 x) (s0_p466 x)
def s0_n1526 : Tree Nat := .node 1 s0_n1105 s0_n1525
theorem s0_p488 (x : Nat → Bool) : add (s0_n1174.eval x) (bn370.eval x) = (s0_n1526.eval x) := merge add true true true (x 1) (s0_n1125.eval x) (s0_n1173.eval x) (bn29.eval x) (bn369.eval x) (s0_n1105.eval x) (s0_n1525.eval x) (s0_p485 x) (s0_p487 x)
theorem s0_p489 (x : Nat → Bool) : add (s0_n1172.eval x) (bn3.eval x) = (s0_n1124.eval x) := rfl
def s0_n1527 : Tree Nat := .node 0 s0_n1124 s0_n1127
theorem s0_p490 (x : Nat → Bool) : add (s0_n1173.eval x) (bn371.eval x) = (s0_n1527.eval x) := merge add true true true (x 0) (s0_n1172.eval x) (s0_n1127.eval x) (bn3.eval x) (bn0.eval x) (s0_n1124.eval x) (s0_n1127.eval x) (s0_p489 x) (s0_p470 x)
def s0_n1528 : Tree Nat := .node 1 s0_n1527 s0_n1516
theorem s0_p491 (x : Nat → Bool) : add (s0_n1175.eval x) (bn373.eval x) = (s0_n1528.eval x) := merge add true true true (x 1) (s0_n1173.eval x) (s0_n1130.eval x) (bn371.eval x) (bn372.eval x) (s0_n1527.eval x) (s0_n1516.eval x) (s0_p490 x) (s0_p473 x)
def s0_n1529 : Tree Nat := .node 2 s0_n1526 s0_n1528
theorem s0_p492 (x : Nat → Bool) : add (s0_n1176.eval x) (bn374.eval x) = (s0_n1529.eval x) := merge add true true true (x 2) (s0_n1174.eval x) (s0_n1175.eval x) (bn370.eval x) (bn373.eval x) (s0_n1526.eval x) (s0_n1528.eval x) (s0_p488 x) (s0_p491 x)
def s0_n1530 : Tree Nat := .node 0 bn0 s0_n1448
theorem s0_p493 (x : Nat → Bool) : add (s0_n1133.eval x) (bn29.eval x) = (s0_n1530.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1106.eval x) (bn0.eval x) (bn3.eval x) (bn0.eval x) (s0_n1448.eval x) (s0_p1 x) (s0_p476 x)
def s0_n1531 : Tree Nat := .node 1 s0_n1530 s0_n1519
theorem s0_p494 (x : Nat → Bool) : add (s0_n1135.eval x) (bn370.eval x) = (s0_n1531.eval x) := merge add true true true (x 1) (s0_n1133.eval x) (s0_n1134.eval x) (bn29.eval x) (bn369.eval x) (s0_n1530.eval x) (s0_n1519.eval x) (s0_p493 x) (s0_p478 x)
def s0_n1532 : Tree Nat := .node 2 s0_n1531 s0_n1521
theorem s0_p495 (x : Nat → Bool) : add (s0_n1137.eval x) (bn374.eval x) = (s0_n1532.eval x) := merge add true true true (x 2) (s0_n1135.eval x) (s0_n1136.eval x) (bn370.eval x) (bn373.eval x) (s0_n1531.eval x) (s0_n1521.eval x) (s0_p494 x) (s0_p481 x)
def s0_n1533 : Tree Nat := .node 3 s0_n1529 s0_n1532
theorem s0_p496 (x : Nat → Bool) : add (s0_n1177.eval x) (bn374.eval x) = (s0_n1533.eval x) := merge add true false true (x 3) (s0_n1176.eval x) (s0_n1137.eval x) (bn374.eval x) (bn374.eval x) (s0_n1529.eval x) (s0_n1532.eval x) (s0_p492 x) (s0_p495 x)
theorem s0_p497 (x : Nat → Bool) : add (bn70.eval x) (bn70.eval x) = (s0_n1126.eval x) := rfl
theorem s0_p498 (x : Nat → Bool) : add (s0_n1104.eval x) (bn3.eval x) = (s0_n1456.eval x) := rfl
def s0_n1534 : Tree Nat := .node 0 s0_n1126 s0_n1456
theorem s0_p499 (x : Nat → Bool) : add (s0_n1178.eval x) (bn377.eval x) = (s0_n1534.eval x) := merge add true true true (x 0) (bn70.eval x) (s0_n1104.eval x) (bn70.eval x) (bn3.eval x) (s0_n1126.eval x) (s0_n1456.eval x) (s0_p497 x) (s0_p498 x)
theorem s0_p500 (x : Nat → Bool) : add (s0_n1106.eval x) (bn1.eval x) = (s0_n1456.eval x) := rfl
def s0_n1535 : Tree Nat := .leaf (168)
theorem s0_p501 (x : Nat → Bool) : add (s0_n1107.eval x) (bn3.eval x) = (s0_n1535.eval x) := rfl
def s0_n1536 : Tree Nat := .node 0 s0_n1456 s0_n1535
theorem s0_p502 (x : Nat → Bool) : add (s0_n1108.eval x) (bn369.eval x) = (s0_n1536.eval x) := merge add true true true (x 0) (s0_n1106.eval x) (s0_n1107.eval x) (bn1.eval x) (bn3.eval x) (s0_n1456.eval x) (s0_n1535.eval x) (s0_p500 x) (s0_p501 x)
def s0_n1537 : Tree Nat := .node 1 s0_n1534 s0_n1536
theorem s0_p503 (x : Nat → Bool) : add (s0_n1179.eval x) (bn378.eval x) = (s0_n1537.eval x) := merge add true true true (x 1) (s0_n1178.eval x) (s0_n1108.eval x) (bn377.eval x) (bn369.eval x) (s0_n1534.eval x) (s0_n1536.eval x) (s0_p499 x) (s0_p502 x)
theorem s0_p504 (x : Nat → Bool) : add (s0_n1107.eval x) (bn0.eval x) = (s0_n1107.eval x) := rfl
theorem s0_p505 (x : Nat → Bool) : add (s0_n1108.eval x) (bn371.eval x) = (s0_n1519.eval x) := merge add true true true (x 0) (s0_n1106.eval x) (s0_n1107.eval x) (bn3.eval x) (bn0.eval x) (s0_n1448.eval x) (s0_n1107.eval x) (s0_p476 x) (s0_p504 x)
theorem s0_p506 (x : Nat → Bool) : add (s0_n1110.eval x) (bn5.eval x) = (s0_n1097.eval x) := rfl
def s0_n1538 : Tree Nat := .node 0 s0_n1107 s0_n1097
theorem s0_p507 (x : Nat → Bool) : add (s0_n1111.eval x) (bn372.eval x) = (s0_n1538.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1110.eval x) (bn3.eval x) (bn5.eval x) (s0_n1107.eval x) (s0_n1097.eval x) (s0_p5 x) (s0_p506 x)
def s0_n1539 : Tree Nat := .node 1 s0_n1519 s0_n1538
theorem s0_p508 (x : Nat → Bool) : add (s0_n1112.eval x) (bn373.eval x) = (s0_n1539.eval x) := merge add true true true (x 1) (s0_n1108.eval x) (s0_n1111.eval x) (bn371.eval x) (bn372.eval x) (s0_n1519.eval x) (s0_n1538.eval x) (s0_p505 x) (s0_p507 x)
def s0_n1540 : Tree Nat := .node 2 s0_n1537 s0_n1539
theorem s0_p509 (x : Nat → Bool) : add (s0_n1180.eval x) (bn379.eval x) = (s0_n1540.eval x) := merge add true true true (x 2) (s0_n1179.eval x) (s0_n1112.eval x) (bn378.eval x) (bn373.eval x) (s0_n1537.eval x) (s0_n1539.eval x) (s0_p503 x) (s0_p508 x)
def s0_n1541 : Tree Nat := .node 0 s0_n1106 s0_n1456
theorem s0_p510 (x : Nat → Bool) : add (s0_n1142.eval x) (bn369.eval x) = (s0_n1541.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1104.eval x) (bn1.eval x) (bn3.eval x) (s0_n1106.eval x) (s0_n1456.eval x) (s0_p456 x) (s0_p498 x)
theorem s0_p511 (x : Nat → Bool) : add (s0_n1114.eval x) (bn1.eval x) = (s0_n1155.eval x) := rfl
theorem s0_p512 (x : Nat → Bool) : add (s0_n1115.eval x) (bn3.eval x) = (s0_n1100.eval x) := rfl
def s0_n1542 : Tree Nat := .node 0 s0_n1155 s0_n1100
theorem s0_p513 (x : Nat → Bool) : add (s0_n1116.eval x) (bn369.eval x) = (s0_n1542.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1115.eval x) (bn1.eval x) (bn3.eval x) (s0_n1155.eval x) (s0_n1100.eval x) (s0_p511 x) (s0_p512 x)
def s0_n1543 : Tree Nat := .node 1 s0_n1541 s0_n1542
theorem s0_p514 (x : Nat → Bool) : add (s0_n1145.eval x) (bn369.eval x) = (s0_n1543.eval x) := merge add true false true (x 1) (s0_n1142.eval x) (s0_n1116.eval x) (bn369.eval x) (bn369.eval x) (s0_n1541.eval x) (s0_n1542.eval x) (s0_p510 x) (s0_p513 x)
theorem s0_p515 (x : Nat → Bool) : add (s0_n1115.eval x) (bn0.eval x) = (s0_n1115.eval x) := rfl
def s0_n1544 : Tree Nat := .node 0 s0_n1097 s0_n1115
theorem s0_p516 (x : Nat → Bool) : add (s0_n1116.eval x) (bn371.eval x) = (s0_n1544.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1115.eval x) (bn3.eval x) (bn0.eval x) (s0_n1097.eval x) (s0_n1115.eval x) (s0_p445 x) (s0_p515 x)
def s0_n1545 : Tree Nat := .leaf (174)
theorem s0_p517 (x : Nat → Bool) : add (s0_n1110.eval x) (bn3.eval x) = (s0_n1545.eval x) := rfl
def s0_n1546 : Tree Nat := .node 0 s0_n1545 s0_n1110
theorem s0_p518 (x : Nat → Bool) : add (s0_n1118.eval x) (bn372.eval x) = (s0_n1546.eval x) := merge add true true true (x 0) (s0_n1110.eval x) (s0_n1100.eval x) (bn3.eval x) (bn5.eval x) (s0_n1545.eval x) (s0_n1110.eval x) (s0_p517 x) (s0_p9 x)
def s0_n1547 : Tree Nat := .node 1 s0_n1544 s0_n1546
theorem s0_p519 (x : Nat → Bool) : add (s0_n1119.eval x) (bn373.eval x) = (s0_n1547.eval x) := merge add true true true (x 1) (s0_n1116.eval x) (s0_n1118.eval x) (bn371.eval x) (bn372.eval x) (s0_n1544.eval x) (s0_n1546.eval x) (s0_p516 x) (s0_p518 x)
def s0_n1548 : Tree Nat := .node 2 s0_n1543 s0_n1547
theorem s0_p520 (x : Nat → Bool) : add (s0_n1146.eval x) (bn375.eval x) = (s0_n1548.eval x) := merge add true true true (x 2) (s0_n1145.eval x) (s0_n1119.eval x) (bn369.eval x) (bn373.eval x) (s0_n1543.eval x) (s0_n1547.eval x) (s0_p514 x) (s0_p519 x)
def s0_n1549 : Tree Nat := .node 3 s0_n1540 s0_n1548
theorem s0_p521 (x : Nat → Bool) : add (s0_n1181.eval x) (bn380.eval x) = (s0_n1549.eval x) := merge add true true true (x 3) (s0_n1180.eval x) (s0_n1146.eval x) (bn379.eval x) (bn375.eval x) (s0_n1540.eval x) (s0_n1548.eval x) (s0_p509 x) (s0_p520 x)
def s0_n1550 : Tree Nat := .node 4 s0_n1533 s0_n1549
theorem s0_p522 (x : Nat → Bool) : add (s0_n1182.eval x) (bn381.eval x) = (s0_n1550.eval x) := merge add true true true (x 4) (s0_n1177.eval x) (s0_n1181.eval x) (bn374.eval x) (bn380.eval x) (s0_n1533.eval x) (s0_n1549.eval x) (s0_p496 x) (s0_p521 x)
def s0_n1551 : Tree Nat := .node 5 s0_n1524 s0_n1550
theorem s0_p523 (x : Nat → Bool) : add (s0_n1183.eval x) (bn382.eval x) = (s0_n1551.eval x) := merge add true true true (x 5) (s0_n1171.eval x) (s0_n1182.eval x) (bn376.eval x) (bn381.eval x) (s0_n1524.eval x) (s0_n1550.eval x) (s0_p484 x) (s0_p522 x)
def s0_n1552 : Tree Nat := .node 6 s0_n1501 s0_n1551
theorem s0_p524 (x : Nat → Bool) : add (s0_n1184.eval x) (bn383.eval x) = (s0_n1552.eval x) := merge add true true true (x 6) (s0_n1149.eval x) (s0_n1183.eval x) (bn368.eval x) (bn382.eval x) (s0_n1501.eval x) (s0_n1551.eval x) (s0_p443 x) (s0_p523 x)
def s0_n1553 : Tree Nat := .node 7 s0_n1489 s0_n1552
theorem s0_p525 (x : Nat → Bool) : add (s0_n1185.eval x) (bn384.eval x) = (s0_n1553.eval x) := merge add true true true (x 7) (s0_n1141.eval x) (s0_n1184.eval x) (bn363.eval x) (bn383.eval x) (s0_n1489.eval x) (s0_n1552.eval x) (s0_p428 x) (s0_p524 x)
theorem s0_p526 (x : Nat → Bool) : add (s0_n1104.eval x) (bn53.eval x) = (s0_n1106.eval x) := rfl
theorem s0_p527 (x : Nat → Bool) : add (s0_n1105.eval x) (bn385.eval x) = (s0_n1133.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1104.eval x) (bn0.eval x) (bn53.eval x) (bn0.eval x) (s0_n1106.eval x) (s0_p1 x) (s0_p526 x)
theorem s0_p528 (x : Nat → Bool) : add (s0_n1109.eval x) (bn386.eval x) = (s0_n1507.eval x) := merge add true true true (x 1) (s0_n1105.eval x) (s0_n1108.eval x) (bn385.eval x) (bn337.eval x) (s0_n1133.eval x) (s0_n1444.eval x) (s0_p527 x) (s0_p358 x)
theorem s0_p529 (x : Nat → Bool) : add (s0_n1106.eval x) (bn53.eval x) = (s0_n1126.eval x) := rfl
theorem s0_p530 (x : Nat → Bool) : add (s0_n1108.eval x) (bn387.eval x) = (s0_n1512.eval x) := merge add true true true (x 0) (s0_n1106.eval x) (s0_n1107.eval x) (bn53.eval x) (bn50.eval x) (s0_n1126.eval x) (s0_n1104.eval x) (s0_p529 x) (s0_p361 x)
def s0_n1554 : Tree Nat := .node 0 s0_n1114 s0_n1448
theorem s0_p531 (x : Nat → Bool) : add (s0_n1111.eval x) (bn388.eval x) = (s0_n1554.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1110.eval x) (bn24.eval x) (bn50.eval x) (s0_n1114.eval x) (s0_n1448.eval x) (s0_p31 x) (s0_p363 x)
def s0_n1555 : Tree Nat := .node 1 s0_n1512 s0_n1554
theorem s0_p532 (x : Nat → Bool) : add (s0_n1112.eval x) (bn389.eval x) = (s0_n1555.eval x) := merge add true true true (x 1) (s0_n1108.eval x) (s0_n1111.eval x) (bn387.eval x) (bn388.eval x) (s0_n1512.eval x) (s0_n1554.eval x) (s0_p530 x) (s0_p531 x)
def s0_n1556 : Tree Nat := .node 2 s0_n1507 s0_n1555
theorem s0_p533 (x : Nat → Bool) : add (s0_n1113.eval x) (bn390.eval x) = (s0_n1556.eval x) := merge add true true true (x 2) (s0_n1109.eval x) (s0_n1112.eval x) (bn386.eval x) (bn389.eval x) (s0_n1507.eval x) (s0_n1555.eval x) (s0_p528 x) (s0_p532 x)
def s0_n1557 : Tree Nat := .node 1 s0_n1133 s0_n1453
theorem s0_p534 (x : Nat → Bool) : add (s0_n1117.eval x) (bn386.eval x) = (s0_n1557.eval x) := merge add true true true (x 1) (s0_n1105.eval x) (s0_n1116.eval x) (bn385.eval x) (bn337.eval x) (s0_n1133.eval x) (s0_n1453.eval x) (s0_p527 x) (s0_p369 x)
theorem s0_p535 (x : Nat → Bool) : add (s0_n1114.eval x) (bn53.eval x) = (s0_n1124.eval x) := rfl
theorem s0_p536 (x : Nat → Bool) : add (s0_n1116.eval x) (bn387.eval x) = (s0_n1527.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1115.eval x) (bn53.eval x) (bn50.eval x) (s0_n1124.eval x) (s0_n1127.eval x) (s0_p535 x) (s0_p372 x)
def s0_n1558 : Tree Nat := .node 0 s0_n1456 s0_n1155
theorem s0_p537 (x : Nat → Bool) : add (s0_n1118.eval x) (bn388.eval x) = (s0_n1558.eval x) := merge add true true true (x 0) (s0_n1110.eval x) (s0_n1100.eval x) (bn24.eval x) (bn50.eval x) (s0_n1456.eval x) (s0_n1155.eval x) (s0_p374 x) (s0_p61 x)
def s0_n1559 : Tree Nat := .node 1 s0_n1527 s0_n1558
theorem s0_p538 (x : Nat → Bool) : add (s0_n1119.eval x) (bn389.eval x) = (s0_n1559.eval x) := merge add true true true (x 1) (s0_n1116.eval x) (s0_n1118.eval x) (bn387.eval x) (bn388.eval x) (s0_n1527.eval x) (s0_n1558.eval x) (s0_p536 x) (s0_p537 x)
def s0_n1560 : Tree Nat := .node 2 s0_n1557 s0_n1559
theorem s0_p539 (x : Nat → Bool) : add (s0_n1120.eval x) (bn390.eval x) = (s0_n1560.eval x) := merge add true true true (x 2) (s0_n1117.eval x) (s0_n1119.eval x) (bn386.eval x) (bn389.eval x) (s0_n1557.eval x) (s0_n1559.eval x) (s0_p534 x) (s0_p538 x)
def s0_n1561 : Tree Nat := .node 3 s0_n1556 s0_n1560
theorem s0_p540 (x : Nat → Bool) : add (s0_n1121.eval x) (bn390.eval x) = (s0_n1561.eval x) := merge add true false true (x 3) (s0_n1113.eval x) (s0_n1120.eval x) (bn390.eval x) (bn390.eval x) (s0_n1556.eval x) (s0_n1560.eval x) (s0_p533 x) (s0_p539 x)
def s0_n1562 : Tree Nat := .node 4 s0_n1103 s0_n1561
theorem s0_p541 (x : Nat → Bool) : add (s0_n1122.eval x) (bn391.eval x) = (s0_n1562.eval x) := merge add true true true (x 4) (s0_n1103.eval x) (s0_n1121.eval x) (bn0.eval x) (bn390.eval x) (s0_n1103.eval x) (s0_n1561.eval x) (s0_p0 x) (s0_p540 x)
def s0_n1563 : Tree Nat := .node 5 s0_n1103 s0_n1562
theorem s0_p542 (x : Nat → Bool) : add (s0_n1123.eval x) (bn392.eval x) = (s0_n1563.eval x) := merge add true true true (x 5) (s0_n1103.eval x) (s0_n1122.eval x) (bn0.eval x) (bn391.eval x) (s0_n1103.eval x) (s0_n1562.eval x) (s0_p0 x) (s0_p541 x)
def s0_n1564 : Tree Nat := .node 1 s0_n1133 s0_n1515
theorem s0_p543 (x : Nat → Bool) : add (s0_n1129.eval x) (bn393.eval x) = (s0_n1564.eval x) := merge add true true true (x 1) (s0_n1125.eval x) (s0_n1128.eval x) (bn348.eval x) (bn371.eval x) (s0_n1133.eval x) (s0_n1515.eval x) (s0_p382 x) (s0_p471 x)
theorem s0_p544 (x : Nat → Bool) : add (s0_n1130.eval x) (bn394.eval x) = (s0_n1554.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1107.eval x) (bn0.eval x) (bn25.eval x) (s0_n1114.eval x) (s0_n1448.eval x) (s0_p367 x) (s0_p391 x)
def s0_n1565 : Tree Nat := .node 1 s0_n1465 s0_n1554
theorem s0_p545 (x : Nat → Bool) : add (s0_n1131.eval x) (bn395.eval x) = (s0_n1565.eval x) := merge add true true true (x 1) (s0_n1128.eval x) (s0_n1130.eval x) (bn351.eval x) (bn394.eval x) (s0_n1465.eval x) (s0_n1554.eval x) (s0_p389 x) (s0_p544 x)
def s0_n1566 : Tree Nat := .node 2 s0_n1564 s0_n1565
theorem s0_p546 (x : Nat → Bool) : add (s0_n1132.eval x) (bn396.eval x) = (s0_n1566.eval x) := merge add true true true (x 2) (s0_n1129.eval x) (s0_n1131.eval x) (bn393.eval x) (bn395.eval x) (s0_n1564.eval x) (s0_n1565.eval x) (s0_p543 x) (s0_p545 x)
def s0_n1567 : Tree Nat := .node 1 s0_n1443 s0_n1492
theorem s0_p547 (x : Nat → Bool) : add (s0_n1135.eval x) (bn393.eval x) = (s0_n1567.eval x) := merge add true true true (x 1) (s0_n1133.eval x) (s0_n1134.eval x) (bn348.eval x) (bn371.eval x) (s0_n1443.eval x) (s0_n1492.eval x) (s0_p396 x) (s0_p480 x)
def s0_n1568 : Tree Nat := .node 1 s0_n1470 s0_n1554
theorem s0_p548 (x : Nat → Bool) : add (s0_n1136.eval x) (bn395.eval x) = (s0_n1568.eval x) := merge add true true true (x 1) (s0_n1134.eval x) (s0_n1130.eval x) (bn351.eval x) (bn394.eval x) (s0_n1470.eval x) (s0_n1554.eval x) (s0_p399 x) (s0_p544 x)
def s0_n1569 : Tree Nat := .node 2 s0_n1567 s0_n1568
theorem s0_p549 (x : Nat → Bool) : add (s0_n1137.eval x) (bn396.eval x) = (s0_n1569.eval x) := merge add true true true (x 2) (s0_n1135.eval x) (s0_n1136.eval x) (bn393.eval x) (bn395.eval x) (s0_n1567.eval x) (s0_n1568.eval x) (s0_p547 x) (s0_p548 x)
def s0_n1570 : Tree Nat := .node 3 s0_n1566 s0_n1569
theorem s0_p550 (x : Nat → Bool) : add (s0_n1138.eval x) (bn396.eval x) = (s0_n1570.eval x) := merge add true false true (x 3) (s0_n1132.eval x) (s0_n1137.eval x) (bn396.eval x) (bn396.eval x) (s0_n1566.eval x) (s0_n1569.eval x) (s0_p546 x) (s0_p549 x)
def s0_n1571 : Tree Nat := .node 4 s0_n1103 s0_n1570
theorem s0_p551 (x : Nat → Bool) : add (s0_n1139.eval x) (bn397.eval x) = (s0_n1571.eval x) := merge add true true true (x 4) (s0_n1103.eval x) (s0_n1138.eval x) (bn0.eval x) (bn396.eval x) (s0_n1103.eval x) (s0_n1570.eval x) (s0_p0 x) (s0_p550 x)
theorem s0_p552 (x : Nat → Bool) : add (s0_n1105.eval x) (bn348.eval x) = (s0_n1530.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1104.eval x) (bn0.eval x) (bn20.eval x) (bn0.eval x) (s0_n1448.eval x) (s0_p1 x) (s0_p430 x)
theorem s0_p553 (x : Nat → Bool) : add (s0_n1109.eval x) (bn393.eval x) = (s0_n1531.eval x) := merge add true true true (x 1) (s0_n1105.eval x) (s0_n1108.eval x) (bn348.eval x) (bn371.eval x) (s0_n1530.eval x) (s0_n1519.eval x) (s0_p552 x) (s0_p505 x)
theorem s0_p554 (x : Nat → Bool) : add (s0_n1111.eval x) (bn394.eval x) = (s0_n1516.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1110.eval x) (bn0.eval x) (bn25.eval x) (s0_n1097.eval x) (s0_n1127.eval x) (s0_p8 x) (s0_p412 x)
theorem s0_p555 (x : Nat → Bool) : add (s0_n1112.eval x) (bn395.eval x) = (s0_n1521.eval x) := merge add true true true (x 1) (s0_n1108.eval x) (s0_n1111.eval x) (bn351.eval x) (bn394.eval x) (s0_n1492.eval x) (s0_n1516.eval x) (s0_p433 x) (s0_p554 x)
theorem s0_p556 (x : Nat → Bool) : add (s0_n1113.eval x) (bn396.eval x) = (s0_n1532.eval x) := merge add true true true (x 2) (s0_n1109.eval x) (s0_n1112.eval x) (bn393.eval x) (bn395.eval x) (s0_n1531.eval x) (s0_n1521.eval x) (s0_p553 x) (s0_p555 x)
def s0_n1572 : Tree Nat := .node 1 s0_n1530 s0_n1544
theorem s0_p557 (x : Nat → Bool) : add (s0_n1117.eval x) (bn393.eval x) = (s0_n1572.eval x) := merge add true true true (x 1) (s0_n1105.eval x) (s0_n1116.eval x) (bn348.eval x) (bn371.eval x) (s0_n1530.eval x) (s0_n1544.eval x) (s0_p552 x) (s0_p516 x)
theorem s0_p558 (x : Nat → Bool) : add (s0_n1110.eval x) (bn0.eval x) = (s0_n1110.eval x) := rfl
def s0_n1573 : Tree Nat := .node 0 s0_n1110 s0_n1107
theorem s0_p559 (x : Nat → Bool) : add (s0_n1118.eval x) (bn394.eval x) = (s0_n1573.eval x) := merge add true true true (x 0) (s0_n1110.eval x) (s0_n1100.eval x) (bn0.eval x) (bn25.eval x) (s0_n1110.eval x) (s0_n1107.eval x) (s0_p558 x) (s0_p32 x)
def s0_n1574 : Tree Nat := .node 1 s0_n1496 s0_n1573
theorem s0_p560 (x : Nat → Bool) : add (s0_n1119.eval x) (bn395.eval x) = (s0_n1574.eval x) := merge add true true true (x 1) (s0_n1116.eval x) (s0_n1118.eval x) (bn351.eval x) (bn394.eval x) (s0_n1496.eval x) (s0_n1573.eval x) (s0_p438 x) (s0_p559 x)
def s0_n1575 : Tree Nat := .node 2 s0_n1572 s0_n1574
theorem s0_p561 (x : Nat → Bool) : add (s0_n1120.eval x) (bn396.eval x) = (s0_n1575.eval x) := merge add true true true (x 2) (s0_n1117.eval x) (s0_n1119.eval x) (bn393.eval x) (bn395.eval x) (s0_n1572.eval x) (s0_n1574.eval x) (s0_p557 x) (s0_p560 x)
def s0_n1576 : Tree Nat := .node 3 s0_n1532 s0_n1575
theorem s0_p562 (x : Nat → Bool) : add (s0_n1121.eval x) (bn396.eval x) = (s0_n1576.eval x) := merge add true false true (x 3) (s0_n1113.eval x) (s0_n1120.eval x) (bn396.eval x) (bn396.eval x) (s0_n1532.eval x) (s0_n1575.eval x) (s0_p556 x) (s0_p561 x)
def s0_n1577 : Tree Nat := .node 4 s0_n1103 s0_n1576
theorem s0_p563 (x : Nat → Bool) : add (s0_n1122.eval x) (bn397.eval x) = (s0_n1577.eval x) := merge add true true true (x 4) (s0_n1103.eval x) (s0_n1121.eval x) (bn0.eval x) (bn396.eval x) (s0_n1103.eval x) (s0_n1576.eval x) (s0_p0 x) (s0_p562 x)
def s0_n1578 : Tree Nat := .node 5 s0_n1571 s0_n1577
theorem s0_p564 (x : Nat → Bool) : add (s0_n1140.eval x) (bn397.eval x) = (s0_n1578.eval x) := merge add true false true (x 5) (s0_n1139.eval x) (s0_n1122.eval x) (bn397.eval x) (bn397.eval x) (s0_n1571.eval x) (s0_n1577.eval x) (s0_p551 x) (s0_p563 x)
def s0_n1579 : Tree Nat := .node 6 s0_n1563 s0_n1578
theorem s0_p565 (x : Nat → Bool) : add (s0_n1141.eval x) (bn398.eval x) = (s0_n1579.eval x) := merge add true true true (x 6) (s0_n1123.eval x) (s0_n1140.eval x) (bn392.eval x) (bn397.eval x) (s0_n1563.eval x) (s0_n1578.eval x) (s0_p542 x) (s0_p564 x)
theorem s0_p566 (x : Nat → Bool) : add (s0_n1143.eval x) (bn399.eval x) = (s0_n1520.eval x) := merge add true true true (x 1) (s0_n1142.eval x) (s0_n1108.eval x) (bn364.eval x) (bn371.eval x) (s0_n1490.eval x) (s0_n1519.eval x) (s0_p431 x) (s0_p505 x)
theorem s0_p567 (x : Nat → Bool) : add (s0_n1144.eval x) (bn400.eval x) = (s0_n1522.eval x) := merge add true true true (x 2) (s0_n1143.eval x) (s0_n1112.eval x) (bn399.eval x) (bn395.eval x) (s0_n1520.eval x) (s0_n1521.eval x) (s0_p566 x) (s0_p555 x)
def s0_n1580 : Tree Nat := .node 1 s0_n1490 s0_n1544
theorem s0_p568 (x : Nat → Bool) : add (s0_n1145.eval x) (bn399.eval x) = (s0_n1580.eval x) := merge add true true true (x 1) (s0_n1142.eval x) (s0_n1116.eval x) (bn364.eval x) (bn371.eval x) (s0_n1490.eval x) (s0_n1544.eval x) (s0_p431 x) (s0_p516 x)
def s0_n1581 : Tree Nat := .node 2 s0_n1580 s0_n1574
theorem s0_p569 (x : Nat → Bool) : add (s0_n1146.eval x) (bn400.eval x) = (s0_n1581.eval x) := merge add true true true (x 2) (s0_n1145.eval x) (s0_n1119.eval x) (bn399.eval x) (bn395.eval x) (s0_n1580.eval x) (s0_n1574.eval x) (s0_p568 x) (s0_p560 x)
def s0_n1582 : Tree Nat := .node 3 s0_n1522 s0_n1581
theorem s0_p570 (x : Nat → Bool) : add (s0_n1147.eval x) (bn400.eval x) = (s0_n1582.eval x) := merge add true false true (x 3) (s0_n1144.eval x) (s0_n1146.eval x) (bn400.eval x) (bn400.eval x) (s0_n1522.eval x) (s0_n1581.eval x) (s0_p567 x) (s0_p569 x)
def s0_n1583 : Tree Nat := .node 4 s0_n1570 s0_n1582
theorem s0_p571 (x : Nat → Bool) : add (s0_n1148.eval x) (bn401.eval x) = (s0_n1583.eval x) := merge add true true true (x 4) (s0_n1138.eval x) (s0_n1147.eval x) (bn396.eval x) (bn400.eval x) (s0_n1570.eval x) (s0_n1582.eval x) (s0_p550 x) (s0_p570 x)
def s0_n1584 : Tree Nat := .node 5 s0_n1571 s0_n1583
theorem s0_p572 (x : Nat → Bool) : add (s0_n1149.eval x) (bn402.eval x) = (s0_n1584.eval x) := merge add true true true (x 5) (s0_n1139.eval x) (s0_n1148.eval x) (bn397.eval x) (bn401.eval x) (s0_n1571.eval x) (s0_n1583.eval x) (s0_p551 x) (s0_p571 x)
theorem s0_p573 (x : Nat → Bool) : add (s0_n1096.eval x) (bn403.eval x) = (s0_n1475.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn0.eval x) (bn9.eval x) (bn0.eval x) (s0_n1114.eval x) (s0_p1 x) (s0_p13 x)
theorem s0_p574 (x : Nat → Bool) : add (s0_n1114.eval x) (bn9.eval x) = (s0_n1452.eval x) := rfl
theorem s0_p575 (x : Nat → Bool) : add (s0_n1151.eval x) (bn404.eval x) = (s0_n1483.eval x) := merge add true true true (x 0) (s0_n1150.eval x) (s0_n1114.eval x) (bn1.eval x) (bn9.eval x) (s0_n1442.eval x) (s0_n1452.eval x) (s0_p444 x) (s0_p574 x)
def s0_n1585 : Tree Nat := .node 1 s0_n1475 s0_n1483
theorem s0_p576 (x : Nat → Bool) : add (s0_n1152.eval x) (bn405.eval x) = (s0_n1585.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1151.eval x) (bn403.eval x) (bn404.eval x) (s0_n1475.eval x) (s0_n1483.eval x) (s0_p573 x) (s0_p575 x)
theorem s0_p577 (x : Nat → Bool) : add (s0_n1150.eval x) (bn9.eval x) = (s0_n1106.eval x) := rfl
theorem s0_p578 (x : Nat → Bool) : add (s0_n1114.eval x) (bn11.eval x) = (s0_n1456.eval x) := rfl
theorem s0_p579 (x : Nat → Bool) : add (s0_n1151.eval x) (bn406.eval x) = (s0_n1541.eval x) := merge add true true true (x 0) (s0_n1150.eval x) (s0_n1114.eval x) (bn9.eval x) (bn11.eval x) (s0_n1106.eval x) (s0_n1456.eval x) (s0_p577 x) (s0_p578 x)
theorem s0_p580 (x : Nat → Bool) : add (s0_n1124.eval x) (bn9.eval x) = (s0_n1127.eval x) := rfl
theorem s0_p581 (x : Nat → Bool) : add (s0_n1186.eval x) (bn0.eval x) = (s0_n1186.eval x) := rfl
def s0_n1586 : Tree Nat := .node 0 s0_n1127 s0_n1186
theorem s0_p582 (x : Nat → Bool) : add (s0_n1187.eval x) (bn407.eval x) = (s0_n1586.eval x) := merge add true true true (x 0) (s0_n1124.eval x) (s0_n1186.eval x) (bn9.eval x) (bn0.eval x) (s0_n1127.eval x) (s0_n1186.eval x) (s0_p580 x) (s0_p581 x)
def s0_n1587 : Tree Nat := .node 1 s0_n1541 s0_n1586
theorem s0_p583 (x : Nat → Bool) : add (s0_n1188.eval x) (bn408.eval x) = (s0_n1587.eval x) := merge add true true true (x 1) (s0_n1151.eval x) (s0_n1187.eval x) (bn406.eval x) (bn407.eval x) (s0_n1541.eval x) (s0_n1586.eval x) (s0_p579 x) (s0_p582 x)
def s0_n1588 : Tree Nat := .node 2 s0_n1585 s0_n1587
theorem s0_p584 (x : Nat → Bool) : add (s0_n1189.eval x) (bn409.eval x) = (s0_n1588.eval x) := merge add true true true (x 2) (s0_n1152.eval x) (s0_n1188.eval x) (bn405.eval x) (bn408.eval x) (s0_n1585.eval x) (s0_n1587.eval x) (s0_p576 x) (s0_p583 x)
def s0_n1589 : Tree Nat := .node 0 s0_n1106 s0_n1452
theorem s0_p585 (x : Nat → Bool) : add (s0_n1159.eval x) (bn404.eval x) = (s0_n1589.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1114.eval x) (bn1.eval x) (bn9.eval x) (s0_n1106.eval x) (s0_n1452.eval x) (s0_p456 x) (s0_p574 x)
def s0_n1590 : Tree Nat := .node 1 s0_n1475 s0_n1589
theorem s0_p586 (x : Nat → Bool) : add (s0_n1160.eval x) (bn405.eval x) = (s0_n1590.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn403.eval x) (bn404.eval x) (s0_n1475.eval x) (s0_n1589.eval x) (s0_p573 x) (s0_p585 x)
theorem s0_p587 (x : Nat → Bool) : add (bn1.eval x) (bn9.eval x) = (s0_n1124.eval x) := rfl
def s0_n1591 : Tree Nat := .node 0 s0_n1124 s0_n1456
theorem s0_p588 (x : Nat → Bool) : add (s0_n1159.eval x) (bn406.eval x) = (s0_n1591.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1114.eval x) (bn9.eval x) (bn11.eval x) (s0_n1124.eval x) (s0_n1456.eval x) (s0_p587 x) (s0_p578 x)
theorem s0_p589 (x : Nat → Bool) : add (s0_n1155.eval x) (bn0.eval x) = (s0_n1155.eval x) := rfl
def s0_n1592 : Tree Nat := .node 0 s0_n1127 s0_n1155
theorem s0_p590 (x : Nat → Bool) : add (s0_n1156.eval x) (bn407.eval x) = (s0_n1592.eval x) := merge add true true true (x 0) (s0_n1124.eval x) (s0_n1155.eval x) (bn9.eval x) (bn0.eval x) (s0_n1127.eval x) (s0_n1155.eval x) (s0_p580 x) (s0_p589 x)
def s0_n1593 : Tree Nat := .node 1 s0_n1591 s0_n1592
theorem s0_p591 (x : Nat → Bool) : add (s0_n1161.eval x) (bn408.eval x) = (s0_n1593.eval x) := merge add true true true (x 1) (s0_n1159.eval x) (s0_n1156.eval x) (bn406.eval x) (bn407.eval x) (s0_n1591.eval x) (s0_n1592.eval x) (s0_p588 x) (s0_p590 x)
def s0_n1594 : Tree Nat := .node 2 s0_n1590 s0_n1593
theorem s0_p592 (x : Nat → Bool) : add (s0_n1162.eval x) (bn409.eval x) = (s0_n1594.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1161.eval x) (bn405.eval x) (bn408.eval x) (s0_n1590.eval x) (s0_n1593.eval x) (s0_p586 x) (s0_p591 x)
def s0_n1595 : Tree Nat := .node 3 s0_n1588 s0_n1594
theorem s0_p593 (x : Nat → Bool) : add (s0_n1190.eval x) (bn409.eval x) = (s0_n1595.eval x) := merge add true false true (x 3) (s0_n1189.eval x) (s0_n1162.eval x) (bn409.eval x) (bn409.eval x) (s0_n1588.eval x) (s0_n1594.eval x) (s0_p584 x) (s0_p592 x)
theorem s0_p594 (x : Nat → Bool) : add (s0_n1164.eval x) (bn404.eval x) = (s0_n1128.eval x) := merge add true true true (x 0) (bn3.eval x) (s0_n1124.eval x) (bn1.eval x) (bn9.eval x) (s0_n1126.eval x) (s0_n1127.eval x) (s0_p463 x) (s0_p580 x)
theorem s0_p595 (x : Nat → Bool) : add (s0_n1127.eval x) (bn9.eval x) = (s0_n1110.eval x) := rfl
def s0_n1596 : Tree Nat := .node 0 s0_n1448 s0_n1110
theorem s0_p596 (x : Nat → Bool) : add (s0_n1128.eval x) (bn404.eval x) = (s0_n1596.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn1.eval x) (bn9.eval x) (s0_n1448.eval x) (s0_n1110.eval x) (s0_p465 x) (s0_p595 x)
def s0_n1597 : Tree Nat := .node 1 s0_n1128 s0_n1596
theorem s0_p597 (x : Nat → Bool) : add (s0_n1165.eval x) (bn404.eval x) = (s0_n1597.eval x) := merge add true false true (x 1) (s0_n1164.eval x) (s0_n1128.eval x) (bn404.eval x) (bn404.eval x) (s0_n1128.eval x) (s0_n1596.eval x) (s0_p594 x) (s0_p596 x)
theorem s0_p598 (x : Nat → Bool) : add (s0_n1126.eval x) (bn9.eval x) = (s0_n1104.eval x) := rfl
theorem s0_p599 (x : Nat → Bool) : add (s0_n1127.eval x) (bn11.eval x) = (s0_n1107.eval x) := rfl
def s0_n1598 : Tree Nat := .node 0 s0_n1104 s0_n1107
theorem s0_p600 (x : Nat → Bool) : add (s0_n1128.eval x) (bn406.eval x) = (s0_n1598.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn9.eval x) (bn11.eval x) (s0_n1104.eval x) (s0_n1107.eval x) (s0_p598 x) (s0_p599 x)
def s0_n1599 : Tree Nat := .node 0 s0_n1452 s0_n1107
theorem s0_p601 (x : Nat → Bool) : add (s0_n1130.eval x) (bn407.eval x) = (s0_n1599.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1107.eval x) (bn9.eval x) (bn0.eval x) (s0_n1452.eval x) (s0_n1107.eval x) (s0_p574 x) (s0_p504 x)
def s0_n1600 : Tree Nat := .node 1 s0_n1598 s0_n1599
theorem s0_p602 (x : Nat → Bool) : add (s0_n1131.eval x) (bn408.eval x) = (s0_n1600.eval x) := merge add true true true (x 1) (s0_n1128.eval x) (s0_n1130.eval x) (bn406.eval x) (bn407.eval x) (s0_n1598.eval x) (s0_n1599.eval x) (s0_p600 x) (s0_p601 x)
def s0_n1601 : Tree Nat := .node 2 s0_n1597 s0_n1600
theorem s0_p603 (x : Nat → Bool) : add (s0_n1166.eval x) (bn410.eval x) = (s0_n1601.eval x) := merge add true true true (x 2) (s0_n1165.eval x) (s0_n1131.eval x) (bn404.eval x) (bn408.eval x) (s0_n1597.eval x) (s0_n1600.eval x) (s0_p597 x) (s0_p602 x)
theorem s0_p604 (x : Nat → Bool) : add (s0_n1106.eval x) (bn9.eval x) = (s0_n1097.eval x) := rfl
theorem s0_p605 (x : Nat → Bool) : add (s0_n1167.eval x) (bn404.eval x) = (s0_n1134.eval x) := merge add true true true (x 0) (bn3.eval x) (s0_n1106.eval x) (bn1.eval x) (bn9.eval x) (s0_n1126.eval x) (s0_n1097.eval x) (s0_p463 x) (s0_p604 x)
def s0_n1602 : Tree Nat := .node 0 s0_n1448 s0_n1115
theorem s0_p606 (x : Nat → Bool) : add (s0_n1134.eval x) (bn404.eval x) = (s0_n1602.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn1.eval x) (bn9.eval x) (s0_n1448.eval x) (s0_n1115.eval x) (s0_p465 x) (s0_p14 x)
def s0_n1603 : Tree Nat := .node 1 s0_n1134 s0_n1602
theorem s0_p607 (x : Nat → Bool) : add (s0_n1168.eval x) (bn404.eval x) = (s0_n1603.eval x) := merge add true false true (x 1) (s0_n1167.eval x) (s0_n1134.eval x) (bn404.eval x) (bn404.eval x) (s0_n1134.eval x) (s0_n1602.eval x) (s0_p605 x) (s0_p606 x)
def s0_n1604 : Tree Nat := .node 0 s0_n1104 s0_n1110
theorem s0_p608 (x : Nat → Bool) : add (s0_n1134.eval x) (bn406.eval x) = (s0_n1604.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn9.eval x) (bn11.eval x) (s0_n1104.eval x) (s0_n1110.eval x) (s0_p598 x) (s0_p17 x)
def s0_n1605 : Tree Nat := .node 1 s0_n1604 s0_n1599
theorem s0_p609 (x : Nat → Bool) : add (s0_n1136.eval x) (bn408.eval x) = (s0_n1605.eval x) := merge add true true true (x 1) (s0_n1134.eval x) (s0_n1130.eval x) (bn406.eval x) (bn407.eval x) (s0_n1604.eval x) (s0_n1599.eval x) (s0_p608 x) (s0_p601 x)
def s0_n1606 : Tree Nat := .node 2 s0_n1603 s0_n1605
theorem s0_p610 (x : Nat → Bool) : add (s0_n1169.eval x) (bn410.eval x) = (s0_n1606.eval x) := merge add true true true (x 2) (s0_n1168.eval x) (s0_n1136.eval x) (bn404.eval x) (bn408.eval x) (s0_n1603.eval x) (s0_n1605.eval x) (s0_p607 x) (s0_p609 x)
def s0_n1607 : Tree Nat := .node 3 s0_n1601 s0_n1606
theorem s0_p611 (x : Nat → Bool) : add (s0_n1170.eval x) (bn410.eval x) = (s0_n1607.eval x) := merge add true false true (x 3) (s0_n1166.eval x) (s0_n1169.eval x) (bn410.eval x) (bn410.eval x) (s0_n1601.eval x) (s0_n1606.eval x) (s0_p603 x) (s0_p610 x)
def s0_n1608 : Tree Nat := .node 4 s0_n1595 s0_n1607
theorem s0_p612 (x : Nat → Bool) : add (s0_n1191.eval x) (bn411.eval x) = (s0_n1608.eval x) := merge add true true true (x 4) (s0_n1190.eval x) (s0_n1170.eval x) (bn409.eval x) (bn410.eval x) (s0_n1595.eval x) (s0_n1607.eval x) (s0_p593 x) (s0_p611 x)
def s0_n1609 : Tree Nat := .node 0 bn0 s0_n1127
theorem s0_p613 (x : Nat → Bool) : add (s0_n1125.eval x) (bn403.eval x) = (s0_n1609.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1124.eval x) (bn0.eval x) (bn9.eval x) (bn0.eval x) (s0_n1127.eval x) (s0_p1 x) (s0_p580 x)
def s0_n1610 : Tree Nat := .node 0 s0_n1114 s0_n1110
theorem s0_p614 (x : Nat → Bool) : add (s0_n1173.eval x) (bn404.eval x) = (s0_n1610.eval x) := merge add true true true (x 0) (s0_n1172.eval x) (s0_n1127.eval x) (bn1.eval x) (bn9.eval x) (s0_n1114.eval x) (s0_n1110.eval x) (s0_p486 x) (s0_p595 x)
def s0_n1611 : Tree Nat := .node 1 s0_n1609 s0_n1610
theorem s0_p615 (x : Nat → Bool) : add (s0_n1174.eval x) (bn405.eval x) = (s0_n1611.eval x) := merge add true true true (x 1) (s0_n1125.eval x) (s0_n1173.eval x) (bn403.eval x) (bn404.eval x) (s0_n1609.eval x) (s0_n1610.eval x) (s0_p613 x) (s0_p614 x)
theorem s0_p616 (x : Nat → Bool) : add (s0_n1172.eval x) (bn9.eval x) = (s0_n1442.eval x) := rfl
def s0_n1612 : Tree Nat := .node 0 s0_n1442 s0_n1107
theorem s0_p617 (x : Nat → Bool) : add (s0_n1173.eval x) (bn406.eval x) = (s0_n1612.eval x) := merge add true true true (x 0) (s0_n1172.eval x) (s0_n1127.eval x) (bn9.eval x) (bn11.eval x) (s0_n1442.eval x) (s0_n1107.eval x) (s0_p616 x) (s0_p599 x)
def s0_n1613 : Tree Nat := .node 1 s0_n1612 s0_n1599
theorem s0_p618 (x : Nat → Bool) : add (s0_n1175.eval x) (bn408.eval x) = (s0_n1613.eval x) := merge add true true true (x 1) (s0_n1173.eval x) (s0_n1130.eval x) (bn406.eval x) (bn407.eval x) (s0_n1612.eval x) (s0_n1599.eval x) (s0_p617 x) (s0_p601 x)
def s0_n1614 : Tree Nat := .node 2 s0_n1611 s0_n1613
theorem s0_p619 (x : Nat → Bool) : add (s0_n1176.eval x) (bn409.eval x) = (s0_n1614.eval x) := merge add true true true (x 2) (s0_n1174.eval x) (s0_n1175.eval x) (bn405.eval x) (bn408.eval x) (s0_n1611.eval x) (s0_n1613.eval x) (s0_p615 x) (s0_p618 x)
def s0_n1615 : Tree Nat := .node 0 bn0 s0_n1097
theorem s0_p620 (x : Nat → Bool) : add (s0_n1133.eval x) (bn403.eval x) = (s0_n1615.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1106.eval x) (bn0.eval x) (bn9.eval x) (bn0.eval x) (s0_n1097.eval x) (s0_p1 x) (s0_p604 x)
def s0_n1616 : Tree Nat := .node 1 s0_n1615 s0_n1602
theorem s0_p621 (x : Nat → Bool) : add (s0_n1135.eval x) (bn405.eval x) = (s0_n1616.eval x) := merge add true true true (x 1) (s0_n1133.eval x) (s0_n1134.eval x) (bn403.eval x) (bn404.eval x) (s0_n1615.eval x) (s0_n1602.eval x) (s0_p620 x) (s0_p606 x)
def s0_n1617 : Tree Nat := .node 2 s0_n1616 s0_n1605
theorem s0_p622 (x : Nat → Bool) : add (s0_n1137.eval x) (bn409.eval x) = (s0_n1617.eval x) := merge add true true true (x 2) (s0_n1135.eval x) (s0_n1136.eval x) (bn405.eval x) (bn408.eval x) (s0_n1616.eval x) (s0_n1605.eval x) (s0_p621 x) (s0_p609 x)
def s0_n1618 : Tree Nat := .node 3 s0_n1614 s0_n1617
theorem s0_p623 (x : Nat → Bool) : add (s0_n1177.eval x) (bn409.eval x) = (s0_n1618.eval x) := merge add true false true (x 3) (s0_n1176.eval x) (s0_n1137.eval x) (bn409.eval x) (bn409.eval x) (s0_n1614.eval x) (s0_n1617.eval x) (s0_p619 x) (s0_p622 x)
theorem s0_p624 (x : Nat → Bool) : add (s0_n1104.eval x) (bn9.eval x) = (s0_n1155.eval x) := rfl
def s0_n1619 : Tree Nat := .node 0 s0_n1106 s0_n1155
theorem s0_p625 (x : Nat → Bool) : add (s0_n1142.eval x) (bn404.eval x) = (s0_n1619.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1104.eval x) (bn1.eval x) (bn9.eval x) (s0_n1106.eval x) (s0_n1155.eval x) (s0_p456 x) (s0_p624 x)
theorem s0_p626 (x : Nat → Bool) : add (s0_n1107.eval x) (bn9.eval x) = (s0_n1100.eval x) := rfl
def s0_n1620 : Tree Nat := .node 0 s0_n1456 s0_n1100
theorem s0_p627 (x : Nat → Bool) : add (s0_n1108.eval x) (bn404.eval x) = (s0_n1620.eval x) := merge add true true true (x 0) (s0_n1106.eval x) (s0_n1107.eval x) (bn1.eval x) (bn9.eval x) (s0_n1456.eval x) (s0_n1100.eval x) (s0_p500 x) (s0_p626 x)
def s0_n1621 : Tree Nat := .node 1 s0_n1619 s0_n1620
theorem s0_p628 (x : Nat → Bool) : add (s0_n1143.eval x) (bn404.eval x) = (s0_n1621.eval x) := merge add true false true (x 1) (s0_n1142.eval x) (s0_n1108.eval x) (bn404.eval x) (bn404.eval x) (s0_n1619.eval x) (s0_n1620.eval x) (s0_p625 x) (s0_p627 x)
theorem s0_p629 (x : Nat → Bool) : add (s0_n1107.eval x) (bn11.eval x) = (s0_n1545.eval x) := rfl
def s0_n1622 : Tree Nat := .node 0 s0_n1097 s0_n1545
theorem s0_p630 (x : Nat → Bool) : add (s0_n1108.eval x) (bn406.eval x) = (s0_n1622.eval x) := merge add true true true (x 0) (s0_n1106.eval x) (s0_n1107.eval x) (bn9.eval x) (bn11.eval x) (s0_n1097.eval x) (s0_n1545.eval x) (s0_p604 x) (s0_p629 x)
def s0_n1623 : Tree Nat := .node 0 s0_n1115 s0_n1110
theorem s0_p631 (x : Nat → Bool) : add (s0_n1111.eval x) (bn407.eval x) = (s0_n1623.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1110.eval x) (bn9.eval x) (bn0.eval x) (s0_n1115.eval x) (s0_n1110.eval x) (s0_p14 x) (s0_p558 x)
def s0_n1624 : Tree Nat := .node 1 s0_n1622 s0_n1623
theorem s0_p632 (x : Nat → Bool) : add (s0_n1112.eval x) (bn408.eval x) = (s0_n1624.eval x) := merge add true true true (x 1) (s0_n1108.eval x) (s0_n1111.eval x) (bn406.eval x) (bn407.eval x) (s0_n1622.eval x) (s0_n1623.eval x) (s0_p630 x) (s0_p631 x)
def s0_n1625 : Tree Nat := .node 2 s0_n1621 s0_n1624
theorem s0_p633 (x : Nat → Bool) : add (s0_n1144.eval x) (bn410.eval x) = (s0_n1625.eval x) := merge add true true true (x 2) (s0_n1143.eval x) (s0_n1112.eval x) (bn404.eval x) (bn408.eval x) (s0_n1621.eval x) (s0_n1624.eval x) (s0_p628 x) (s0_p632 x)
def s0_n1626 : Tree Nat := .node 0 s0_n1126 s0_n1155
theorem s0_p634 (x : Nat → Bool) : add (s0_n1178.eval x) (bn412.eval x) = (s0_n1626.eval x) := merge add true true true (x 0) (bn70.eval x) (s0_n1104.eval x) (bn70.eval x) (bn9.eval x) (s0_n1126.eval x) (s0_n1155.eval x) (s0_p497 x) (s0_p624 x)
def s0_n1627 : Tree Nat := .node 0 s0_n1155 s0_n1448
theorem s0_p635 (x : Nat → Bool) : add (s0_n1192.eval x) (bn413.eval x) = (s0_n1627.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1127.eval x) (bn1.eval x) (bn21.eval x) (s0_n1155.eval x) (s0_n1448.eval x) (s0_p511 x) (s0_p384 x)
def s0_n1628 : Tree Nat := .node 1 s0_n1626 s0_n1627
theorem s0_p636 (x : Nat → Bool) : add (s0_n1193.eval x) (bn414.eval x) = (s0_n1628.eval x) := merge add true true true (x 1) (s0_n1178.eval x) (s0_n1192.eval x) (bn412.eval x) (bn413.eval x) (s0_n1626.eval x) (s0_n1627.eval x) (s0_p634 x) (s0_p635 x)
def s0_n1629 : Tree Nat := .leaf (186)
theorem s0_p637 (x : Nat → Bool) : add (s0_n1115.eval x) (bn11.eval x) = (s0_n1629.eval x) := rfl
def s0_n1630 : Tree Nat := .node 0 s0_n1452 s0_n1629
theorem s0_p638 (x : Nat → Bool) : add (s0_n1116.eval x) (bn406.eval x) = (s0_n1630.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1115.eval x) (bn9.eval x) (bn11.eval x) (s0_n1452.eval x) (s0_n1629.eval x) (s0_p574 x) (s0_p637 x)
theorem s0_p639 (x : Nat → Bool) : add (s0_n1110.eval x) (bn9.eval x) = (s0_n1629.eval x) := rfl
def s0_n1631 : Tree Nat := .node 0 s0_n1629 s0_n1100
theorem s0_p640 (x : Nat → Bool) : add (s0_n1118.eval x) (bn407.eval x) = (s0_n1631.eval x) := merge add true true true (x 0) (s0_n1110.eval x) (s0_n1100.eval x) (bn9.eval x) (bn0.eval x) (s0_n1629.eval x) (s0_n1100.eval x) (s0_p639 x) (s0_p18 x)
def s0_n1632 : Tree Nat := .node 1 s0_n1630 s0_n1631
theorem s0_p641 (x : Nat → Bool) : add (s0_n1119.eval x) (bn408.eval x) = (s0_n1632.eval x) := merge add true true true (x 1) (s0_n1116.eval x) (s0_n1118.eval x) (bn406.eval x) (bn407.eval x) (s0_n1630.eval x) (s0_n1631.eval x) (s0_p638 x) (s0_p640 x)
def s0_n1633 : Tree Nat := .node 2 s0_n1628 s0_n1632
theorem s0_p642 (x : Nat → Bool) : add (s0_n1194.eval x) (bn415.eval x) = (s0_n1633.eval x) := merge add true true true (x 2) (s0_n1193.eval x) (s0_n1119.eval x) (bn414.eval x) (bn408.eval x) (s0_n1628.eval x) (s0_n1632.eval x) (s0_p636 x) (s0_p641 x)
def s0_n1634 : Tree Nat := .node 3 s0_n1625 s0_n1633
theorem s0_p643 (x : Nat → Bool) : add (s0_n1195.eval x) (bn416.eval x) = (s0_n1634.eval x) := merge add true true true (x 3) (s0_n1144.eval x) (s0_n1194.eval x) (bn410.eval x) (bn415.eval x) (s0_n1625.eval x) (s0_n1633.eval x) (s0_p633 x) (s0_p642 x)
def s0_n1635 : Tree Nat := .node 4 s0_n1618 s0_n1634
theorem s0_p644 (x : Nat → Bool) : add (s0_n1196.eval x) (bn417.eval x) = (s0_n1635.eval x) := merge add true true true (x 4) (s0_n1177.eval x) (s0_n1195.eval x) (bn409.eval x) (bn416.eval x) (s0_n1618.eval x) (s0_n1634.eval x) (s0_p623 x) (s0_p643 x)
def s0_n1636 : Tree Nat := .node 5 s0_n1608 s0_n1635
theorem s0_p645 (x : Nat → Bool) : add (s0_n1197.eval x) (bn418.eval x) = (s0_n1636.eval x) := merge add true true true (x 5) (s0_n1191.eval x) (s0_n1196.eval x) (bn411.eval x) (bn417.eval x) (s0_n1608.eval x) (s0_n1635.eval x) (s0_p612 x) (s0_p644 x)
def s0_n1637 : Tree Nat := .node 6 s0_n1584 s0_n1636
theorem s0_p646 (x : Nat → Bool) : add (s0_n1198.eval x) (bn419.eval x) = (s0_n1637.eval x) := merge add true true true (x 6) (s0_n1149.eval x) (s0_n1197.eval x) (bn402.eval x) (bn418.eval x) (s0_n1584.eval x) (s0_n1636.eval x) (s0_p572 x) (s0_p645 x)
def s0_n1638 : Tree Nat := .node 7 s0_n1579 s0_n1637
theorem s0_p647 (x : Nat → Bool) : add (s0_n1199.eval x) (bn420.eval x) = (s0_n1638.eval x) := merge add true true true (x 7) (s0_n1141.eval x) (s0_n1198.eval x) (bn398.eval x) (bn419.eval x) (s0_n1579.eval x) (s0_n1637.eval x) (s0_p565 x) (s0_p646 x)
def s0_n1639 : Tree Nat := .node 8 s0_n1553 s0_n1638
theorem s0_p648 (x : Nat → Bool) : add (s0_n1200.eval x) (bn421.eval x) = (s0_n1639.eval x) := merge add true true true (x 8) (s0_n1185.eval x) (s0_n1199.eval x) (bn384.eval x) (bn420.eval x) (s0_n1553.eval x) (s0_n1638.eval x) (s0_p525 x) (s0_p647 x)
theorem s0_p649 (x : Nat → Bool) : add (s0_n1124.eval x) (bn45.eval x) = (s0_n1126.eval x) := rfl
def s0_n1640 : Tree Nat := .node 0 bn0 s0_n1126
theorem s0_p650 (x : Nat → Bool) : add (s0_n1125.eval x) (bn336.eval x) = (s0_n1640.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1124.eval x) (bn0.eval x) (bn45.eval x) (bn0.eval x) (s0_n1126.eval x) (s0_p1 x) (s0_p649 x)
theorem s0_p651 (x : Nat → Bool) : add (s0_n1126.eval x) (bn0.eval x) = (s0_n1126.eval x) := rfl
def s0_n1641 : Tree Nat := .node 0 s0_n1126 s0_n1442
theorem s0_p652 (x : Nat → Bool) : add (s0_n1128.eval x) (bn337.eval x) = (s0_n1641.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn0.eval x) (bn24.eval x) (s0_n1126.eval x) (s0_n1442.eval x) (s0_p651 x) (s0_p388 x)
def s0_n1642 : Tree Nat := .node 1 s0_n1640 s0_n1641
theorem s0_p653 (x : Nat → Bool) : add (s0_n1129.eval x) (bn338.eval x) = (s0_n1642.eval x) := merge add true true true (x 1) (s0_n1125.eval x) (s0_n1128.eval x) (bn336.eval x) (bn337.eval x) (s0_n1640.eval x) (s0_n1641.eval x) (s0_p650 x) (s0_p652 x)
theorem s0_p654 (x : Nat → Bool) : add (s0_n1126.eval x) (bn45.eval x) = (s0_n1172.eval x) := rfl
theorem s0_p655 (x : Nat → Bool) : add (s0_n1127.eval x) (bn50.eval x) = (s0_n1446.eval x) := rfl
def s0_n1643 : Tree Nat := .node 0 s0_n1172 s0_n1446
theorem s0_p656 (x : Nat → Bool) : add (s0_n1128.eval x) (bn339.eval x) = (s0_n1643.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn45.eval x) (bn50.eval x) (s0_n1172.eval x) (s0_n1446.eval x) (s0_p654 x) (s0_p655 x)
theorem s0_p657 (x : Nat → Bool) : add (s0_n1114.eval x) (bn24.eval x) = (s0_n1446.eval x) := rfl
theorem s0_p658 (x : Nat → Bool) : add (s0_n1130.eval x) (bn388.eval x) = (s0_n1447.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1107.eval x) (bn24.eval x) (bn50.eval x) (s0_n1446.eval x) (s0_n1104.eval x) (s0_p657 x) (s0_p361 x)
def s0_n1644 : Tree Nat := .node 1 s0_n1643 s0_n1447
theorem s0_p659 (x : Nat → Bool) : add (s0_n1131.eval x) (bn422.eval x) = (s0_n1644.eval x) := merge add true true true (x 1) (s0_n1128.eval x) (s0_n1130.eval x) (bn339.eval x) (bn388.eval x) (s0_n1643.eval x) (s0_n1447.eval x) (s0_p656 x) (s0_p658 x)
def s0_n1645 : Tree Nat := .node 2 s0_n1642 s0_n1644
theorem s0_p660 (x : Nat → Bool) : add (s0_n1132.eval x) (bn423.eval x) = (s0_n1645.eval x) := merge add true true true (x 2) (s0_n1129.eval x) (s0_n1131.eval x) (bn338.eval x) (bn422.eval x) (s0_n1642.eval x) (s0_n1644.eval x) (s0_p653 x) (s0_p659 x)
def s0_n1646 : Tree Nat := .node 0 bn0 s0_n1446
theorem s0_p661 (x : Nat → Bool) : add (s0_n1133.eval x) (bn336.eval x) = (s0_n1646.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1106.eval x) (bn0.eval x) (bn45.eval x) (bn0.eval x) (s0_n1446.eval x) (s0_p1 x) (s0_p360 x)
theorem s0_p662 (x : Nat → Bool) : add (s0_n1134.eval x) (bn337.eval x) = (s0_n1508.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn0.eval x) (bn24.eval x) (s0_n1126.eval x) (s0_n1114.eval x) (s0_p651 x) (s0_p31 x)
def s0_n1647 : Tree Nat := .node 1 s0_n1646 s0_n1508
theorem s0_p663 (x : Nat → Bool) : add (s0_n1135.eval x) (bn338.eval x) = (s0_n1647.eval x) := merge add true true true (x 1) (s0_n1133.eval x) (s0_n1134.eval x) (bn336.eval x) (bn337.eval x) (s0_n1646.eval x) (s0_n1508.eval x) (s0_p661 x) (s0_p662 x)
def s0_n1648 : Tree Nat := .node 0 s0_n1172 s0_n1124
theorem s0_p664 (x : Nat → Bool) : add (s0_n1134.eval x) (bn339.eval x) = (s0_n1648.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn45.eval x) (bn50.eval x) (s0_n1172.eval x) (s0_n1124.eval x) (s0_p654 x) (s0_p60 x)
def s0_n1649 : Tree Nat := .node 1 s0_n1648 s0_n1447
theorem s0_p665 (x : Nat → Bool) : add (s0_n1136.eval x) (bn422.eval x) = (s0_n1649.eval x) := merge add true true true (x 1) (s0_n1134.eval x) (s0_n1130.eval x) (bn339.eval x) (bn388.eval x) (s0_n1648.eval x) (s0_n1447.eval x) (s0_p664 x) (s0_p658 x)
def s0_n1650 : Tree Nat := .node 2 s0_n1647 s0_n1649
theorem s0_p666 (x : Nat → Bool) : add (s0_n1137.eval x) (bn423.eval x) = (s0_n1650.eval x) := merge add true true true (x 2) (s0_n1135.eval x) (s0_n1136.eval x) (bn338.eval x) (bn422.eval x) (s0_n1647.eval x) (s0_n1649.eval x) (s0_p663 x) (s0_p665 x)
def s0_n1651 : Tree Nat := .node 3 s0_n1645 s0_n1650
theorem s0_p667 (x : Nat → Bool) : add (s0_n1138.eval x) (bn423.eval x) = (s0_n1651.eval x) := merge add true false true (x 3) (s0_n1132.eval x) (s0_n1137.eval x) (bn423.eval x) (bn423.eval x) (s0_n1645.eval x) (s0_n1650.eval x) (s0_p660 x) (s0_p666 x)
def s0_n1652 : Tree Nat := .node 1 s0_n1447 s0_n1554
theorem s0_p668 (x : Nat → Bool) : add (s0_n1112.eval x) (bn422.eval x) = (s0_n1652.eval x) := merge add true true true (x 1) (s0_n1108.eval x) (s0_n1111.eval x) (bn339.eval x) (bn388.eval x) (s0_n1447.eval x) (s0_n1554.eval x) (s0_p362 x) (s0_p531 x)
def s0_n1653 : Tree Nat := .node 2 s0_n1445 s0_n1652
theorem s0_p669 (x : Nat → Bool) : add (s0_n1113.eval x) (bn423.eval x) = (s0_n1653.eval x) := merge add true true true (x 2) (s0_n1109.eval x) (s0_n1112.eval x) (bn338.eval x) (bn422.eval x) (s0_n1445.eval x) (s0_n1652.eval x) (s0_p359 x) (s0_p668 x)
def s0_n1654 : Tree Nat := .node 1 s0_n1455 s0_n1558
theorem s0_p670 (x : Nat → Bool) : add (s0_n1119.eval x) (bn422.eval x) = (s0_n1654.eval x) := merge add true true true (x 1) (s0_n1116.eval x) (s0_n1118.eval x) (bn339.eval x) (bn388.eval x) (s0_n1455.eval x) (s0_n1558.eval x) (s0_p373 x) (s0_p537 x)
def s0_n1655 : Tree Nat := .node 2 s0_n1454 s0_n1654
theorem s0_p671 (x : Nat → Bool) : add (s0_n1120.eval x) (bn423.eval x) = (s0_n1655.eval x) := merge add true true true (x 2) (s0_n1117.eval x) (s0_n1119.eval x) (bn338.eval x) (bn422.eval x) (s0_n1454.eval x) (s0_n1654.eval x) (s0_p370 x) (s0_p670 x)
def s0_n1656 : Tree Nat := .node 3 s0_n1653 s0_n1655
theorem s0_p672 (x : Nat → Bool) : add (s0_n1121.eval x) (bn423.eval x) = (s0_n1656.eval x) := merge add true false true (x 3) (s0_n1113.eval x) (s0_n1120.eval x) (bn423.eval x) (bn423.eval x) (s0_n1653.eval x) (s0_n1655.eval x) (s0_p669 x) (s0_p671 x)
def s0_n1657 : Tree Nat := .node 4 s0_n1651 s0_n1656
theorem s0_p673 (x : Nat → Bool) : add (s0_n1201.eval x) (bn423.eval x) = (s0_n1657.eval x) := merge add true false true (x 4) (s0_n1138.eval x) (s0_n1121.eval x) (bn423.eval x) (bn423.eval x) (s0_n1651.eval x) (s0_n1656.eval x) (s0_p667 x) (s0_p672 x)
def s0_n1658 : Tree Nat := .node 5 s0_n1103 s0_n1657
theorem s0_p674 (x : Nat → Bool) : add (s0_n1202.eval x) (bn424.eval x) = (s0_n1658.eval x) := merge add true true true (x 5) (s0_n1103.eval x) (s0_n1201.eval x) (bn0.eval x) (bn423.eval x) (s0_n1103.eval x) (s0_n1657.eval x) (s0_p0 x) (s0_p673 x)
theorem s0_p675 (x : Nat → Bool) : add (s0_n1096.eval x) (bn348.eval x) = (s0_n1640.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn0.eval x) (bn20.eval x) (bn0.eval x) (s0_n1126.eval x) (s0_p1 x) (s0_p27 x)
theorem s0_p676 (x : Nat → Bool) : add (s0_n1150.eval x) (bn18.eval x) = (s0_n1126.eval x) := rfl
theorem s0_p677 (x : Nat → Bool) : add (s0_n1151.eval x) (bn349.eval x) = (s0_n1641.eval x) := merge add true true true (x 0) (s0_n1150.eval x) (s0_n1114.eval x) (bn18.eval x) (bn21.eval x) (s0_n1126.eval x) (s0_n1442.eval x) (s0_p676 x) (s0_p390 x)
theorem s0_p678 (x : Nat → Bool) : add (s0_n1152.eval x) (bn350.eval x) = (s0_n1642.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1151.eval x) (bn348.eval x) (bn349.eval x) (s0_n1640.eval x) (s0_n1641.eval x) (s0_p675 x) (s0_p677 x)
theorem s0_p679 (x : Nat → Bool) : add (s0_n1150.eval x) (bn20.eval x) = (s0_n1172.eval x) := rfl
theorem s0_p680 (x : Nat → Bool) : add (s0_n1151.eval x) (bn351.eval x) = (s0_n1643.eval x) := merge add true true true (x 0) (s0_n1150.eval x) (s0_n1114.eval x) (bn20.eval x) (bn24.eval x) (s0_n1172.eval x) (s0_n1446.eval x) (s0_p679 x) (s0_p657 x)
theorem s0_p681 (x : Nat → Bool) : add (s0_n1124.eval x) (bn21.eval x) = (s0_n1446.eval x) := rfl
theorem s0_p682 (x : Nat → Bool) : add (s0_n1155.eval x) (bn25.eval x) = (s0_n1104.eval x) := rfl
theorem s0_p683 (x : Nat → Bool) : add (s0_n1156.eval x) (bn352.eval x) = (s0_n1447.eval x) := merge add true true true (x 0) (s0_n1124.eval x) (s0_n1155.eval x) (bn21.eval x) (bn25.eval x) (s0_n1446.eval x) (s0_n1104.eval x) (s0_p681 x) (s0_p682 x)
theorem s0_p684 (x : Nat → Bool) : add (s0_n1203.eval x) (bn353.eval x) = (s0_n1644.eval x) := merge add true true true (x 1) (s0_n1151.eval x) (s0_n1156.eval x) (bn351.eval x) (bn352.eval x) (s0_n1643.eval x) (s0_n1447.eval x) (s0_p680 x) (s0_p683 x)
theorem s0_p685 (x : Nat → Bool) : add (s0_n1204.eval x) (bn354.eval x) = (s0_n1645.eval x) := merge add true true true (x 2) (s0_n1152.eval x) (s0_n1203.eval x) (bn350.eval x) (bn353.eval x) (s0_n1642.eval x) (s0_n1644.eval x) (s0_p678 x) (s0_p684 x)
def s0_n1659 : Tree Nat := .node 0 bn0 s0_n1249
theorem s0_p686 (x : Nat → Bool) : add (s0_n1096.eval x) (bn425.eval x) = (s0_n1659.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn0.eval x) (bn143.eval x) (bn0.eval x) (s0_n1249.eval x) (s0_p1 x) (s0_p161 x)
theorem s0_p687 (x : Nat → Bool) : add (bn1.eval x) (bn18.eval x) = (s0_n1095.eval x) := rfl
def s0_n1660 : Tree Nat := .node 0 s0_n1095 s0_n1442
theorem s0_p688 (x : Nat → Bool) : add (s0_n1159.eval x) (bn349.eval x) = (s0_n1660.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1114.eval x) (bn18.eval x) (bn21.eval x) (s0_n1095.eval x) (s0_n1442.eval x) (s0_p687 x) (s0_p390 x)
def s0_n1661 : Tree Nat := .node 1 s0_n1659 s0_n1660
theorem s0_p689 (x : Nat → Bool) : add (s0_n1160.eval x) (bn426.eval x) = (s0_n1661.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn425.eval x) (bn349.eval x) (s0_n1659.eval x) (s0_n1660.eval x) (s0_p686 x) (s0_p688 x)
theorem s0_p690 (x : Nat → Bool) : add (bn1.eval x) (bn20.eval x) = (s0_n1150.eval x) := rfl
def s0_n1662 : Tree Nat := .node 0 s0_n1150 s0_n1446
theorem s0_p691 (x : Nat → Bool) : add (s0_n1159.eval x) (bn351.eval x) = (s0_n1662.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1114.eval x) (bn20.eval x) (bn24.eval x) (s0_n1150.eval x) (s0_n1446.eval x) (s0_p690 x) (s0_p657 x)
def s0_n1663 : Tree Nat := .node 1 s0_n1662 s0_n1447
theorem s0_p692 (x : Nat → Bool) : add (s0_n1161.eval x) (bn353.eval x) = (s0_n1663.eval x) := merge add true true true (x 1) (s0_n1159.eval x) (s0_n1156.eval x) (bn351.eval x) (bn352.eval x) (s0_n1662.eval x) (s0_n1447.eval x) (s0_p691 x) (s0_p683 x)
def s0_n1664 : Tree Nat := .node 2 s0_n1661 s0_n1663
theorem s0_p693 (x : Nat → Bool) : add (s0_n1162.eval x) (bn427.eval x) = (s0_n1664.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1161.eval x) (bn426.eval x) (bn353.eval x) (s0_n1661.eval x) (s0_n1663.eval x) (s0_p689 x) (s0_p692 x)
def s0_n1665 : Tree Nat := .node 3 s0_n1645 s0_n1664
theorem s0_p694 (x : Nat → Bool) : add (s0_n1205.eval x) (bn428.eval x) = (s0_n1665.eval x) := merge add true true true (x 3) (s0_n1204.eval x) (s0_n1162.eval x) (bn354.eval x) (bn427.eval x) (s0_n1645.eval x) (s0_n1664.eval x) (s0_p685 x) (s0_p693 x)
theorem s0_p695 (x : Nat → Bool) : add (s0_n1172.eval x) (bn18.eval x) = (s0_n1446.eval x) := rfl
def s0_n1666 : Tree Nat := .node 0 s0_n1446 s0_n1448
theorem s0_p696 (x : Nat → Bool) : add (s0_n1173.eval x) (bn349.eval x) = (s0_n1666.eval x) := merge add true true true (x 0) (s0_n1172.eval x) (s0_n1127.eval x) (bn18.eval x) (bn21.eval x) (s0_n1446.eval x) (s0_n1448.eval x) (s0_p695 x) (s0_p384 x)
def s0_n1667 : Tree Nat := .node 1 s0_n1133 s0_n1666
theorem s0_p697 (x : Nat → Bool) : add (s0_n1174.eval x) (bn350.eval x) = (s0_n1667.eval x) := merge add true true true (x 1) (s0_n1125.eval x) (s0_n1173.eval x) (bn348.eval x) (bn349.eval x) (s0_n1133.eval x) (s0_n1666.eval x) (s0_p382 x) (s0_p696 x)
theorem s0_p698 (x : Nat → Bool) : add (s0_n1172.eval x) (bn20.eval x) = (s0_n1095.eval x) := rfl
theorem s0_p699 (x : Nat → Bool) : add (s0_n1173.eval x) (bn351.eval x) = (s0_n1660.eval x) := merge add true true true (x 0) (s0_n1172.eval x) (s0_n1127.eval x) (bn20.eval x) (bn24.eval x) (s0_n1095.eval x) (s0_n1442.eval x) (s0_p698 x) (s0_p388 x)
def s0_n1668 : Tree Nat := .node 1 s0_n1660 s0_n1466
theorem s0_p700 (x : Nat → Bool) : add (s0_n1175.eval x) (bn353.eval x) = (s0_n1668.eval x) := merge add true true true (x 1) (s0_n1173.eval x) (s0_n1130.eval x) (bn351.eval x) (bn352.eval x) (s0_n1660.eval x) (s0_n1466.eval x) (s0_p699 x) (s0_p392 x)
def s0_n1669 : Tree Nat := .node 2 s0_n1667 s0_n1668
theorem s0_p701 (x : Nat → Bool) : add (s0_n1176.eval x) (bn354.eval x) = (s0_n1669.eval x) := merge add true true true (x 2) (s0_n1174.eval x) (s0_n1175.eval x) (bn350.eval x) (bn353.eval x) (s0_n1667.eval x) (s0_n1668.eval x) (s0_p697 x) (s0_p700 x)
def s0_n1670 : Tree Nat := .node 3 s0_n1669 s0_n1472
theorem s0_p702 (x : Nat → Bool) : add (s0_n1177.eval x) (bn354.eval x) = (s0_n1670.eval x) := merge add true false true (x 3) (s0_n1176.eval x) (s0_n1137.eval x) (bn354.eval x) (bn354.eval x) (s0_n1669.eval x) (s0_n1472.eval x) (s0_p701 x) (s0_p401 x)
def s0_n1671 : Tree Nat := .node 4 s0_n1665 s0_n1670
theorem s0_p703 (x : Nat → Bool) : add (s0_n1206.eval x) (bn429.eval x) = (s0_n1671.eval x) := merge add true true true (x 4) (s0_n1205.eval x) (s0_n1177.eval x) (bn428.eval x) (bn354.eval x) (s0_n1665.eval x) (s0_n1670.eval x) (s0_p694 x) (s0_p702 x)
theorem s0_p704 (x : Nat → Bool) : add (s0_n1125.eval x) (bn356.eval x) = (s0_n1646.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1124.eval x) (bn0.eval x) (bn21.eval x) (bn0.eval x) (s0_n1446.eval x) (s0_p1 x) (s0_p681 x)
def s0_n1672 : Tree Nat := .node 1 s0_n1646 s0_n1666
theorem s0_p705 (x : Nat → Bool) : add (s0_n1174.eval x) (bn357.eval x) = (s0_n1672.eval x) := merge add true true true (x 1) (s0_n1125.eval x) (s0_n1173.eval x) (bn356.eval x) (bn349.eval x) (s0_n1646.eval x) (s0_n1666.eval x) (s0_p704 x) (s0_p696 x)
theorem s0_p706 (x : Nat → Bool) : add (s0_n1172.eval x) (bn21.eval x) = (s0_n1150.eval x) := rfl
def s0_n1673 : Tree Nat := .node 0 s0_n1150 s0_n1442
theorem s0_p707 (x : Nat → Bool) : add (s0_n1173.eval x) (bn358.eval x) = (s0_n1673.eval x) := merge add true true true (x 0) (s0_n1172.eval x) (s0_n1127.eval x) (bn21.eval x) (bn24.eval x) (s0_n1150.eval x) (s0_n1442.eval x) (s0_p706 x) (s0_p388 x)
def s0_n1674 : Tree Nat := .node 1 s0_n1673 s0_n1466
theorem s0_p708 (x : Nat → Bool) : add (s0_n1175.eval x) (bn359.eval x) = (s0_n1674.eval x) := merge add true true true (x 1) (s0_n1173.eval x) (s0_n1130.eval x) (bn358.eval x) (bn352.eval x) (s0_n1673.eval x) (s0_n1466.eval x) (s0_p707 x) (s0_p392 x)
def s0_n1675 : Tree Nat := .node 2 s0_n1672 s0_n1674
theorem s0_p709 (x : Nat → Bool) : add (s0_n1176.eval x) (bn360.eval x) = (s0_n1675.eval x) := merge add true true true (x 2) (s0_n1174.eval x) (s0_n1175.eval x) (bn357.eval x) (bn359.eval x) (s0_n1672.eval x) (s0_n1674.eval x) (s0_p705 x) (s0_p708 x)
theorem s0_p710 (x : Nat → Bool) : add (s0_n1133.eval x) (bn356.eval x) = (s0_n1125.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1106.eval x) (bn0.eval x) (bn21.eval x) (bn0.eval x) (s0_n1124.eval x) (s0_p1 x) (s0_p410 x)
def s0_n1676 : Tree Nat := .node 1 s0_n1125 s0_n1455
theorem s0_p711 (x : Nat → Bool) : add (s0_n1135.eval x) (bn357.eval x) = (s0_n1676.eval x) := merge add true true true (x 1) (s0_n1133.eval x) (s0_n1134.eval x) (bn356.eval x) (bn349.eval x) (s0_n1125.eval x) (s0_n1455.eval x) (s0_p710 x) (s0_p397 x)
theorem s0_p712 (x : Nat → Bool) : add (s0_n1126.eval x) (bn21.eval x) = (s0_n1095.eval x) := rfl
def s0_n1677 : Tree Nat := .node 0 s0_n1095 s0_n1114
theorem s0_p713 (x : Nat → Bool) : add (s0_n1134.eval x) (bn358.eval x) = (s0_n1677.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn21.eval x) (bn24.eval x) (s0_n1095.eval x) (s0_n1114.eval x) (s0_p712 x) (s0_p31 x)
def s0_n1678 : Tree Nat := .node 1 s0_n1677 s0_n1466
theorem s0_p714 (x : Nat → Bool) : add (s0_n1136.eval x) (bn359.eval x) = (s0_n1678.eval x) := merge add true true true (x 1) (s0_n1134.eval x) (s0_n1130.eval x) (bn358.eval x) (bn352.eval x) (s0_n1677.eval x) (s0_n1466.eval x) (s0_p713 x) (s0_p392 x)
def s0_n1679 : Tree Nat := .node 2 s0_n1676 s0_n1678
theorem s0_p715 (x : Nat → Bool) : add (s0_n1137.eval x) (bn360.eval x) = (s0_n1679.eval x) := merge add true true true (x 2) (s0_n1135.eval x) (s0_n1136.eval x) (bn357.eval x) (bn359.eval x) (s0_n1676.eval x) (s0_n1678.eval x) (s0_p711 x) (s0_p714 x)
def s0_n1680 : Tree Nat := .node 3 s0_n1675 s0_n1679
theorem s0_p716 (x : Nat → Bool) : add (s0_n1177.eval x) (bn360.eval x) = (s0_n1680.eval x) := merge add true false true (x 3) (s0_n1176.eval x) (s0_n1137.eval x) (bn360.eval x) (bn360.eval x) (s0_n1675.eval x) (s0_n1679.eval x) (s0_p709 x) (s0_p715 x)
def s0_n1681 : Tree Nat := .node 0 s0_n1153 s0_n1127
theorem s0_p717 (x : Nat → Bool) : add (s0_n1111.eval x) (bn430.eval x) = (s0_n1681.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1110.eval x) (bn48.eval x) (bn25.eval x) (s0_n1153.eval x) (s0_n1127.eval x) (s0_p58 x) (s0_p412 x)
def s0_n1682 : Tree Nat := .node 1 s0_n1478 s0_n1681
theorem s0_p718 (x : Nat → Bool) : add (s0_n1112.eval x) (bn431.eval x) = (s0_n1682.eval x) := merge add true true true (x 1) (s0_n1108.eval x) (s0_n1111.eval x) (bn358.eval x) (bn430.eval x) (s0_n1478.eval x) (s0_n1681.eval x) (s0_p411 x) (s0_p717 x)
def s0_n1683 : Tree Nat := .node 2 s0_n1477 s0_n1682
theorem s0_p719 (x : Nat → Bool) : add (s0_n1113.eval x) (bn432.eval x) = (s0_n1683.eval x) := merge add true true true (x 2) (s0_n1109.eval x) (s0_n1112.eval x) (bn357.eval x) (bn431.eval x) (s0_n1477.eval x) (s0_n1682.eval x) (s0_p409 x) (s0_p718 x)
def s0_n1684 : Tree Nat := .node 0 s0_n1107 s0_n1186
theorem s0_p720 (x : Nat → Bool) : add (s0_n1118.eval x) (bn433.eval x) = (s0_n1684.eval x) := merge add true true true (x 0) (s0_n1110.eval x) (s0_n1100.eval x) (bn21.eval x) (bn79.eval x) (s0_n1107.eval x) (s0_n1186.eval x) (s0_p421 x) (s0_p95 x)
def s0_n1685 : Tree Nat := .node 1 s0_n1483 s0_n1684
theorem s0_p721 (x : Nat → Bool) : add (s0_n1119.eval x) (bn434.eval x) = (s0_n1685.eval x) := merge add true true true (x 1) (s0_n1116.eval x) (s0_n1118.eval x) (bn358.eval x) (bn433.eval x) (s0_n1483.eval x) (s0_n1684.eval x) (s0_p420 x) (s0_p720 x)
def s0_n1686 : Tree Nat := .node 2 s0_n1482 s0_n1685
theorem s0_p722 (x : Nat → Bool) : add (s0_n1120.eval x) (bn435.eval x) = (s0_n1686.eval x) := merge add true true true (x 2) (s0_n1117.eval x) (s0_n1119.eval x) (bn357.eval x) (bn434.eval x) (s0_n1482.eval x) (s0_n1685.eval x) (s0_p419 x) (s0_p721 x)
def s0_n1687 : Tree Nat := .node 3 s0_n1683 s0_n1686
theorem s0_p723 (x : Nat → Bool) : add (s0_n1121.eval x) (bn436.eval x) = (s0_n1687.eval x) := merge add true true true (x 3) (s0_n1113.eval x) (s0_n1120.eval x) (bn432.eval x) (bn435.eval x) (s0_n1683.eval x) (s0_n1686.eval x) (s0_p719 x) (s0_p722 x)
def s0_n1688 : Tree Nat := .node 4 s0_n1680 s0_n1687
theorem s0_p724 (x : Nat → Bool) : add (s0_n1207.eval x) (bn437.eval x) = (s0_n1688.eval x) := merge add true true true (x 4) (s0_n1177.eval x) (s0_n1121.eval x) (bn360.eval x) (bn436.eval x) (s0_n1680.eval x) (s0_n1687.eval x) (s0_p716 x) (s0_p723 x)
def s0_n1689 : Tree Nat := .node 5 s0_n1671 s0_n1688
theorem s0_p725 (x : Nat → Bool) : add (s0_n1208.eval x) (bn438.eval x) = (s0_n1689.eval x) := merge add true true true (x 5) (s0_n1206.eval x) (s0_n1207.eval x) (bn429.eval x) (bn437.eval x) (s0_n1671.eval x) (s0_n1688.eval x) (s0_p703 x) (s0_p724 x)
def s0_n1690 : Tree Nat := .node 6 s0_n1658 s0_n1689
theorem s0_p726 (x : Nat → Bool) : add (s0_n1209.eval x) (bn439.eval x) = (s0_n1690.eval x) := merge add true true true (x 6) (s0_n1202.eval x) (s0_n1208.eval x) (bn424.eval x) (bn438.eval x) (s0_n1658.eval x) (s0_n1689.eval x) (s0_p674 x) (s0_p725 x)
def s0_n1691 : Tree Nat := .node 1 s0_n1640 s0_n1660
theorem s0_p727 (x : Nat → Bool) : add (s0_n1160.eval x) (bn350.eval x) = (s0_n1691.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn348.eval x) (bn349.eval x) (s0_n1640.eval x) (s0_n1660.eval x) (s0_p675 x) (s0_p688 x)
def s0_n1692 : Tree Nat := .node 2 s0_n1691 s0_n1663
theorem s0_p728 (x : Nat → Bool) : add (s0_n1162.eval x) (bn354.eval x) = (s0_n1692.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1161.eval x) (bn350.eval x) (bn353.eval x) (s0_n1691.eval x) (s0_n1663.eval x) (s0_p727 x) (s0_p692 x)
def s0_n1693 : Tree Nat := .node 3 s0_n1645 s0_n1692
theorem s0_p729 (x : Nat → Bool) : add (s0_n1205.eval x) (bn354.eval x) = (s0_n1693.eval x) := merge add true false true (x 3) (s0_n1204.eval x) (s0_n1162.eval x) (bn354.eval x) (bn354.eval x) (s0_n1645.eval x) (s0_n1692.eval x) (s0_p685 x) (s0_p728 x)
def s0_n1694 : Tree Nat := .node 4 s0_n1693 s0_n1670
theorem s0_p730 (x : Nat → Bool) : add (s0_n1206.eval x) (bn354.eval x) = (s0_n1694.eval x) := merge add true false true (x 4) (s0_n1205.eval x) (s0_n1177.eval x) (bn354.eval x) (bn354.eval x) (s0_n1693.eval x) (s0_n1670.eval x) (s0_p729 x) (s0_p702 x)
def s0_n1695 : Tree Nat := .leaf (44)
theorem s0_p731 (x : Nat → Bool) : add (bn103.eval x) (bn103.eval x) = (s0_n1695.eval x) := rfl
def s0_n1696 : Tree Nat := .node 0 s0_n1695 s0_n1106
theorem s0_p732 (x : Nat → Bool) : add (s0_n1210.eval x) (bn440.eval x) = (s0_n1696.eval x) := merge add true true true (x 0) (bn103.eval x) (s0_n1124.eval x) (bn103.eval x) (bn20.eval x) (s0_n1695.eval x) (s0_n1106.eval x) (s0_p731 x) (s0_p381 x)
def s0_n1697 : Tree Nat := .node 1 s0_n1696 s0_n1463
theorem s0_p733 (x : Nat → Bool) : add (s0_n1211.eval x) (bn441.eval x) = (s0_n1697.eval x) := merge add true true true (x 1) (s0_n1210.eval x) (s0_n1128.eval x) (bn440.eval x) (bn349.eval x) (s0_n1696.eval x) (s0_n1463.eval x) (s0_p732 x) (s0_p385 x)
def s0_n1698 : Tree Nat := .leaf (104)
theorem s0_p734 (x : Nat → Bool) : add (s0_n1212.eval x) (bn106.eval x) = (s0_n1698.eval x) := rfl
def s0_n1699 : Tree Nat := .node 0 s0_n1442 s0_n1698
theorem s0_p735 (x : Nat → Bool) : add (s0_n1213.eval x) (bn442.eval x) = (s0_n1699.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1212.eval x) (bn21.eval x) (bn106.eval x) (s0_n1442.eval x) (s0_n1698.eval x) (s0_p390 x) (s0_p734 x)
def s0_n1700 : Tree Nat := .node 1 s0_n1465 s0_n1699
theorem s0_p736 (x : Nat → Bool) : add (s0_n1214.eval x) (bn443.eval x) = (s0_n1700.eval x) := merge add true true true (x 1) (s0_n1128.eval x) (s0_n1213.eval x) (bn351.eval x) (bn442.eval x) (s0_n1465.eval x) (s0_n1699.eval x) (s0_p389 x) (s0_p735 x)
def s0_n1701 : Tree Nat := .node 2 s0_n1697 s0_n1700
theorem s0_p737 (x : Nat → Bool) : add (s0_n1215.eval x) (bn444.eval x) = (s0_n1701.eval x) := merge add true true true (x 2) (s0_n1211.eval x) (s0_n1214.eval x) (bn441.eval x) (bn443.eval x) (s0_n1697.eval x) (s0_n1700.eval x) (s0_p733 x) (s0_p736 x)
theorem s0_p738 (x : Nat → Bool) : add (bn3.eval x) (bn3.eval x) = (s0_n1150.eval x) := rfl
theorem s0_p739 (x : Nat → Bool) : add (s0_n1167.eval x) (bn364.eval x) = (s0_n1673.eval x) := merge add true true true (x 0) (bn3.eval x) (s0_n1106.eval x) (bn3.eval x) (bn20.eval x) (s0_n1150.eval x) (s0_n1442.eval x) (s0_p738 x) (s0_p395 x)
def s0_n1702 : Tree Nat := .node 1 s0_n1673 s0_n1455
theorem s0_p740 (x : Nat → Bool) : add (s0_n1168.eval x) (bn365.eval x) = (s0_n1702.eval x) := merge add true true true (x 1) (s0_n1167.eval x) (s0_n1134.eval x) (bn364.eval x) (bn349.eval x) (s0_n1673.eval x) (s0_n1455.eval x) (s0_p739 x) (s0_p397 x)
def s0_n1703 : Tree Nat := .node 2 s0_n1702 s0_n1471
theorem s0_p741 (x : Nat → Bool) : add (s0_n1169.eval x) (bn366.eval x) = (s0_n1703.eval x) := merge add true true true (x 2) (s0_n1168.eval x) (s0_n1136.eval x) (bn365.eval x) (bn353.eval x) (s0_n1702.eval x) (s0_n1471.eval x) (s0_p740 x) (s0_p400 x)
def s0_n1704 : Tree Nat := .node 3 s0_n1701 s0_n1703
theorem s0_p742 (x : Nat → Bool) : add (s0_n1216.eval x) (bn445.eval x) = (s0_n1704.eval x) := merge add true true true (x 3) (s0_n1215.eval x) (s0_n1169.eval x) (bn444.eval x) (bn366.eval x) (s0_n1701.eval x) (s0_n1703.eval x) (s0_p737 x) (s0_p741 x)
def s0_n1705 : Tree Nat := .node 4 s0_n1704 s0_n1499
theorem s0_p743 (x : Nat → Bool) : add (s0_n1217.eval x) (bn446.eval x) = (s0_n1705.eval x) := merge add true true true (x 4) (s0_n1216.eval x) (s0_n1147.eval x) (bn445.eval x) (bn366.eval x) (s0_n1704.eval x) (s0_n1499.eval x) (s0_p742 x) (s0_p441 x)
def s0_n1706 : Tree Nat := .node 5 s0_n1694 s0_n1705
theorem s0_p744 (x : Nat → Bool) : add (s0_n1218.eval x) (bn447.eval x) = (s0_n1706.eval x) := merge add true true true (x 5) (s0_n1206.eval x) (s0_n1217.eval x) (bn354.eval x) (bn446.eval x) (s0_n1694.eval x) (s0_n1705.eval x) (s0_p730 x) (s0_p743 x)
def s0_n1707 : Tree Nat := .node 0 bn1 s0_n1106
theorem s0_p745 (x : Nat → Bool) : add (s0_n1096.eval x) (bn369.eval x) = (s0_n1707.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn1.eval x) (bn3.eval x) (bn1.eval x) (s0_n1106.eval x) (s0_p45 x) (s0_p4 x)
theorem s0_p746 (x : Nat → Bool) : add (bn9.eval x) (bn1.eval x) = (s0_n1124.eval x) := rfl
theorem s0_p747 (x : Nat → Bool) : add (s0_n1219.eval x) (bn369.eval x) = (s0_n1478.eval x) := merge add true true true (x 0) (bn9.eval x) (s0_n1114.eval x) (bn1.eval x) (bn3.eval x) (s0_n1124.eval x) (s0_n1097.eval x) (s0_p746 x) (s0_p445 x)
def s0_n1708 : Tree Nat := .node 1 s0_n1707 s0_n1478
theorem s0_p748 (x : Nat → Bool) : add (s0_n1220.eval x) (bn369.eval x) = (s0_n1708.eval x) := merge add true false true (x 1) (s0_n1096.eval x) (s0_n1219.eval x) (bn369.eval x) (bn369.eval x) (s0_n1707.eval x) (s0_n1478.eval x) (s0_p745 x) (s0_p747 x)
theorem s0_p749 (x : Nat → Bool) : add (bn9.eval x) (bn3.eval x) = (s0_n1095.eval x) := rfl
theorem s0_p750 (x : Nat → Bool) : add (s0_n1219.eval x) (bn371.eval x) = (s0_n1677.eval x) := merge add true true true (x 0) (bn9.eval x) (s0_n1114.eval x) (bn3.eval x) (bn0.eval x) (s0_n1095.eval x) (s0_n1114.eval x) (s0_p749 x) (s0_p367 x)
def s0_n1709 : Tree Nat := .node 1 s0_n1677 s0_n1504
theorem s0_p751 (x : Nat → Bool) : add (s0_n1221.eval x) (bn373.eval x) = (s0_n1709.eval x) := merge add true true true (x 1) (s0_n1219.eval x) (s0_n1156.eval x) (bn371.eval x) (bn372.eval x) (s0_n1677.eval x) (s0_n1504.eval x) (s0_p750 x) (s0_p453 x)
def s0_n1710 : Tree Nat := .node 2 s0_n1708 s0_n1709
theorem s0_p752 (x : Nat → Bool) : add (s0_n1222.eval x) (bn375.eval x) = (s0_n1710.eval x) := merge add true true true (x 2) (s0_n1220.eval x) (s0_n1221.eval x) (bn369.eval x) (bn373.eval x) (s0_n1708.eval x) (s0_n1709.eval x) (s0_p748 x) (s0_p751 x)
def s0_n1711 : Tree Nat := .node 1 s0_n1707 s0_n1444
theorem s0_p753 (x : Nat → Bool) : add (s0_n1160.eval x) (bn369.eval x) = (s0_n1711.eval x) := merge add true false true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn369.eval x) (bn369.eval x) (s0_n1707.eval x) (s0_n1444.eval x) (s0_p745 x) (s0_p457 x)
def s0_n1712 : Tree Nat := .node 2 s0_n1711 s0_n1509
theorem s0_p754 (x : Nat → Bool) : add (s0_n1162.eval x) (bn375.eval x) = (s0_n1712.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1161.eval x) (bn369.eval x) (bn373.eval x) (s0_n1711.eval x) (s0_n1509.eval x) (s0_p753 x) (s0_p460 x)
def s0_n1713 : Tree Nat := .node 3 s0_n1710 s0_n1712
theorem s0_p755 (x : Nat → Bool) : add (s0_n1223.eval x) (bn375.eval x) = (s0_n1713.eval x) := merge add true false true (x 3) (s0_n1222.eval x) (s0_n1162.eval x) (bn375.eval x) (bn375.eval x) (s0_n1710.eval x) (s0_n1712.eval x) (s0_p752 x) (s0_p754 x)
theorem s0_p756 (x : Nat → Bool) : add (bn117.eval x) (bn1.eval x) = (s0_n1172.eval x) := rfl
def s0_n1714 : Tree Nat := .node 0 s0_n1172 s0_n1104
theorem s0_p757 (x : Nat → Bool) : add (s0_n1224.eval x) (bn369.eval x) = (s0_n1714.eval x) := merge add true true true (x 0) (bn117.eval x) (s0_n1124.eval x) (bn1.eval x) (bn3.eval x) (s0_n1172.eval x) (s0_n1104.eval x) (s0_p756 x) (s0_p451 x)
def s0_n1715 : Tree Nat := .node 1 s0_n1714 s0_n1525
theorem s0_p758 (x : Nat → Bool) : add (s0_n1225.eval x) (bn369.eval x) = (s0_n1715.eval x) := merge add true false true (x 1) (s0_n1224.eval x) (s0_n1173.eval x) (bn369.eval x) (bn369.eval x) (s0_n1714.eval x) (s0_n1525.eval x) (s0_p757 x) (s0_p487 x)
def s0_n1716 : Tree Nat := .node 0 s0_n1124 s0_n1153
theorem s0_p759 (x : Nat → Bool) : add (s0_n1226.eval x) (bn371.eval x) = (s0_n1716.eval x) := merge add true true true (x 0) (s0_n1172.eval x) (s0_n1153.eval x) (bn3.eval x) (bn0.eval x) (s0_n1124.eval x) (s0_n1153.eval x) (s0_p489 x) (s0_p449 x)
def s0_n1717 : Tree Nat := .node 1 s0_n1716 s0_n1516
theorem s0_p760 (x : Nat → Bool) : add (s0_n1227.eval x) (bn373.eval x) = (s0_n1717.eval x) := merge add true true true (x 1) (s0_n1226.eval x) (s0_n1130.eval x) (bn371.eval x) (bn372.eval x) (s0_n1716.eval x) (s0_n1516.eval x) (s0_p759 x) (s0_p473 x)
def s0_n1718 : Tree Nat := .node 2 s0_n1715 s0_n1717
theorem s0_p761 (x : Nat → Bool) : add (s0_n1228.eval x) (bn375.eval x) = (s0_n1718.eval x) := merge add true true true (x 2) (s0_n1225.eval x) (s0_n1227.eval x) (bn369.eval x) (bn373.eval x) (s0_n1715.eval x) (s0_n1717.eval x) (s0_p758 x) (s0_p760 x)
def s0_n1719 : Tree Nat := .node 3 s0_n1718 s0_n1522
theorem s0_p762 (x : Nat → Bool) : add (s0_n1229.eval x) (bn375.eval x) = (s0_n1719.eval x) := merge add true false true (x 3) (s0_n1228.eval x) (s0_n1169.eval x) (bn375.eval x) (bn375.eval x) (s0_n1718.eval x) (s0_n1522.eval x) (s0_p761 x) (s0_p482 x)
def s0_n1720 : Tree Nat := .node 4 s0_n1713 s0_n1719
theorem s0_p763 (x : Nat → Bool) : add (s0_n1230.eval x) (bn375.eval x) = (s0_n1720.eval x) := merge add true false true (x 4) (s0_n1223.eval x) (s0_n1229.eval x) (bn375.eval x) (bn375.eval x) (s0_n1713.eval x) (s0_n1719.eval x) (s0_p755 x) (s0_p762 x)
def s0_n1721 : Tree Nat := .node 2 s0_n1715 s0_n1528
theorem s0_p764 (x : Nat → Bool) : add (s0_n1231.eval x) (bn375.eval x) = (s0_n1721.eval x) := merge add true true true (x 2) (s0_n1225.eval x) (s0_n1175.eval x) (bn369.eval x) (bn373.eval x) (s0_n1715.eval x) (s0_n1528.eval x) (s0_p758 x) (s0_p491 x)
def s0_n1722 : Tree Nat := .node 3 s0_n1721 s0_n1522
theorem s0_p765 (x : Nat → Bool) : add (s0_n1232.eval x) (bn375.eval x) = (s0_n1722.eval x) := merge add true false true (x 3) (s0_n1231.eval x) (s0_n1169.eval x) (bn375.eval x) (bn375.eval x) (s0_n1721.eval x) (s0_n1522.eval x) (s0_p764 x) (s0_p482 x)
def s0_n1723 : Tree Nat := .node 1 s0_n1541 s0_n1536
theorem s0_p766 (x : Nat → Bool) : add (s0_n1143.eval x) (bn369.eval x) = (s0_n1723.eval x) := merge add true false true (x 1) (s0_n1142.eval x) (s0_n1108.eval x) (bn369.eval x) (bn369.eval x) (s0_n1541.eval x) (s0_n1536.eval x) (s0_p510 x) (s0_p502 x)
def s0_n1724 : Tree Nat := .node 2 s0_n1723 s0_n1539
theorem s0_p767 (x : Nat → Bool) : add (s0_n1144.eval x) (bn375.eval x) = (s0_n1724.eval x) := merge add true true true (x 2) (s0_n1143.eval x) (s0_n1112.eval x) (bn369.eval x) (bn373.eval x) (s0_n1723.eval x) (s0_n1539.eval x) (s0_p766 x) (s0_p508 x)
def s0_n1725 : Tree Nat := .node 3 s0_n1724 s0_n1548
theorem s0_p768 (x : Nat → Bool) : add (s0_n1147.eval x) (bn375.eval x) = (s0_n1725.eval x) := merge add true false true (x 3) (s0_n1144.eval x) (s0_n1146.eval x) (bn375.eval x) (bn375.eval x) (s0_n1724.eval x) (s0_n1548.eval x) (s0_p767 x) (s0_p520 x)
def s0_n1726 : Tree Nat := .node 4 s0_n1722 s0_n1725
theorem s0_p769 (x : Nat → Bool) : add (s0_n1233.eval x) (bn375.eval x) = (s0_n1726.eval x) := merge add true false true (x 4) (s0_n1232.eval x) (s0_n1147.eval x) (bn375.eval x) (bn375.eval x) (s0_n1722.eval x) (s0_n1725.eval x) (s0_p765 x) (s0_p768 x)
def s0_n1727 : Tree Nat := .node 5 s0_n1720 s0_n1726
theorem s0_p770 (x : Nat → Bool) : add (s0_n1234.eval x) (bn375.eval x) = (s0_n1727.eval x) := merge add true false true (x 5) (s0_n1230.eval x) (s0_n1233.eval x) (bn375.eval x) (bn375.eval x) (s0_n1720.eval x) (s0_n1726.eval x) (s0_p763 x) (s0_p769 x)
def s0_n1728 : Tree Nat := .node 6 s0_n1706 s0_n1727
theorem s0_p771 (x : Nat → Bool) : add (s0_n1235.eval x) (bn448.eval x) = (s0_n1728.eval x) := merge add true true true (x 6) (s0_n1218.eval x) (s0_n1234.eval x) (bn447.eval x) (bn375.eval x) (s0_n1706.eval x) (s0_n1727.eval x) (s0_p744 x) (s0_p770 x)
def s0_n1729 : Tree Nat := .node 7 s0_n1690 s0_n1728
theorem s0_p772 (x : Nat → Bool) : add (s0_n1236.eval x) (bn449.eval x) = (s0_n1729.eval x) := merge add true true true (x 7) (s0_n1209.eval x) (s0_n1235.eval x) (bn439.eval x) (bn448.eval x) (s0_n1690.eval x) (s0_n1728.eval x) (s0_p726 x) (s0_p771 x)
theorem s0_p773 (x : Nat → Bool) : add (s0_n1124.eval x) (bn53.eval x) = (s0_n1095.eval x) := rfl
theorem s0_p774 (x : Nat → Bool) : add (s0_n1125.eval x) (bn385.eval x) = (s0_n1096.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1124.eval x) (bn0.eval x) (bn53.eval x) (bn0.eval x) (s0_n1095.eval x) (s0_p1 x) (s0_p773 x)
def s0_n1730 : Tree Nat := .node 1 s0_n1096 s0_n1641
theorem s0_p775 (x : Nat → Bool) : add (s0_n1129.eval x) (bn386.eval x) = (s0_n1730.eval x) := merge add true true true (x 1) (s0_n1125.eval x) (s0_n1128.eval x) (bn385.eval x) (bn337.eval x) (s0_n1096.eval x) (s0_n1641.eval x) (s0_p774 x) (s0_p652 x)
theorem s0_p776 (x : Nat → Bool) : add (s0_n1126.eval x) (bn53.eval x) = (s0_n1150.eval x) := rfl
theorem s0_p777 (x : Nat → Bool) : add (s0_n1128.eval x) (bn387.eval x) = (s0_n1662.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn53.eval x) (bn50.eval x) (s0_n1150.eval x) (s0_n1446.eval x) (s0_p776 x) (s0_p655 x)
theorem s0_p778 (x : Nat → Bool) : add (s0_n1131.eval x) (bn389.eval x) = (s0_n1663.eval x) := merge add true true true (x 1) (s0_n1128.eval x) (s0_n1130.eval x) (bn387.eval x) (bn388.eval x) (s0_n1662.eval x) (s0_n1447.eval x) (s0_p777 x) (s0_p658 x)
def s0_n1731 : Tree Nat := .node 2 s0_n1730 s0_n1663
theorem s0_p779 (x : Nat → Bool) : add (s0_n1132.eval x) (bn390.eval x) = (s0_n1731.eval x) := merge add true true true (x 2) (s0_n1129.eval x) (s0_n1131.eval x) (bn386.eval x) (bn389.eval x) (s0_n1730.eval x) (s0_n1663.eval x) (s0_p775 x) (s0_p778 x)
theorem s0_p780 (x : Nat → Bool) : add (s0_n1133.eval x) (bn385.eval x) = (s0_n1640.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1106.eval x) (bn0.eval x) (bn53.eval x) (bn0.eval x) (s0_n1126.eval x) (s0_p1 x) (s0_p529 x)
def s0_n1732 : Tree Nat := .node 1 s0_n1640 s0_n1508
theorem s0_p781 (x : Nat → Bool) : add (s0_n1135.eval x) (bn386.eval x) = (s0_n1732.eval x) := merge add true true true (x 1) (s0_n1133.eval x) (s0_n1134.eval x) (bn385.eval x) (bn337.eval x) (s0_n1640.eval x) (s0_n1508.eval x) (s0_p780 x) (s0_p662 x)
def s0_n1733 : Tree Nat := .node 0 s0_n1150 s0_n1124
theorem s0_p782 (x : Nat → Bool) : add (s0_n1134.eval x) (bn387.eval x) = (s0_n1733.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn53.eval x) (bn50.eval x) (s0_n1150.eval x) (s0_n1124.eval x) (s0_p776 x) (s0_p60 x)
def s0_n1734 : Tree Nat := .node 1 s0_n1733 s0_n1447
theorem s0_p783 (x : Nat → Bool) : add (s0_n1136.eval x) (bn389.eval x) = (s0_n1734.eval x) := merge add true true true (x 1) (s0_n1134.eval x) (s0_n1130.eval x) (bn387.eval x) (bn388.eval x) (s0_n1733.eval x) (s0_n1447.eval x) (s0_p782 x) (s0_p658 x)
def s0_n1735 : Tree Nat := .node 2 s0_n1732 s0_n1734
theorem s0_p784 (x : Nat → Bool) : add (s0_n1137.eval x) (bn390.eval x) = (s0_n1735.eval x) := merge add true true true (x 2) (s0_n1135.eval x) (s0_n1136.eval x) (bn386.eval x) (bn389.eval x) (s0_n1732.eval x) (s0_n1734.eval x) (s0_p781 x) (s0_p783 x)
def s0_n1736 : Tree Nat := .node 3 s0_n1731 s0_n1735
theorem s0_p785 (x : Nat → Bool) : add (s0_n1138.eval x) (bn390.eval x) = (s0_n1736.eval x) := merge add true false true (x 3) (s0_n1132.eval x) (s0_n1137.eval x) (bn390.eval x) (bn390.eval x) (s0_n1731.eval x) (s0_n1735.eval x) (s0_p779 x) (s0_p784 x)
def s0_n1737 : Tree Nat := .node 4 s0_n1736 s0_n1561
theorem s0_p786 (x : Nat → Bool) : add (s0_n1201.eval x) (bn390.eval x) = (s0_n1737.eval x) := merge add true false true (x 4) (s0_n1138.eval x) (s0_n1121.eval x) (bn390.eval x) (bn390.eval x) (s0_n1736.eval x) (s0_n1561.eval x) (s0_p785 x) (s0_p540 x)
def s0_n1738 : Tree Nat := .node 5 s0_n1103 s0_n1737
theorem s0_p787 (x : Nat → Bool) : add (s0_n1202.eval x) (bn450.eval x) = (s0_n1738.eval x) := merge add true true true (x 5) (s0_n1103.eval x) (s0_n1201.eval x) (bn0.eval x) (bn390.eval x) (s0_n1103.eval x) (s0_n1737.eval x) (s0_p0 x) (s0_p786 x)
theorem s0_p788 (x : Nat → Bool) : add (s0_n1151.eval x) (bn371.eval x) = (s0_n1470.eval x) := merge add true true true (x 0) (s0_n1150.eval x) (s0_n1114.eval x) (bn3.eval x) (bn0.eval x) (s0_n1446.eval x) (s0_n1114.eval x) (s0_p448 x) (s0_p367 x)
def s0_n1739 : Tree Nat := .node 1 s0_n1640 s0_n1470
theorem s0_p789 (x : Nat → Bool) : add (s0_n1152.eval x) (bn393.eval x) = (s0_n1739.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1151.eval x) (bn348.eval x) (bn371.eval x) (s0_n1640.eval x) (s0_n1470.eval x) (s0_p675 x) (s0_p788 x)
theorem s0_p790 (x : Nat → Bool) : add (s0_n1124.eval x) (bn0.eval x) = (s0_n1124.eval x) := rfl
def s0_n1740 : Tree Nat := .node 0 s0_n1124 s0_n1104
theorem s0_p791 (x : Nat → Bool) : add (s0_n1156.eval x) (bn394.eval x) = (s0_n1740.eval x) := merge add true true true (x 0) (s0_n1124.eval x) (s0_n1155.eval x) (bn0.eval x) (bn25.eval x) (s0_n1124.eval x) (s0_n1104.eval x) (s0_p790 x) (s0_p682 x)
def s0_n1741 : Tree Nat := .node 1 s0_n1643 s0_n1740
theorem s0_p792 (x : Nat → Bool) : add (s0_n1203.eval x) (bn395.eval x) = (s0_n1741.eval x) := merge add true true true (x 1) (s0_n1151.eval x) (s0_n1156.eval x) (bn351.eval x) (bn394.eval x) (s0_n1643.eval x) (s0_n1740.eval x) (s0_p680 x) (s0_p791 x)
def s0_n1742 : Tree Nat := .node 2 s0_n1739 s0_n1741
theorem s0_p793 (x : Nat → Bool) : add (s0_n1204.eval x) (bn396.eval x) = (s0_n1742.eval x) := merge add true true true (x 2) (s0_n1152.eval x) (s0_n1203.eval x) (bn393.eval x) (bn395.eval x) (s0_n1739.eval x) (s0_n1741.eval x) (s0_p789 x) (s0_p792 x)
theorem s0_p794 (x : Nat → Bool) : add (s0_n1160.eval x) (bn393.eval x) = (s0_n1732.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn348.eval x) (bn371.eval x) (s0_n1640.eval x) (s0_n1508.eval x) (s0_p675 x) (s0_p459 x)
def s0_n1743 : Tree Nat := .node 1 s0_n1662 s0_n1740
theorem s0_p795 (x : Nat → Bool) : add (s0_n1161.eval x) (bn395.eval x) = (s0_n1743.eval x) := merge add true true true (x 1) (s0_n1159.eval x) (s0_n1156.eval x) (bn351.eval x) (bn394.eval x) (s0_n1662.eval x) (s0_n1740.eval x) (s0_p691 x) (s0_p791 x)
def s0_n1744 : Tree Nat := .node 2 s0_n1732 s0_n1743
theorem s0_p796 (x : Nat → Bool) : add (s0_n1162.eval x) (bn396.eval x) = (s0_n1744.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1161.eval x) (bn393.eval x) (bn395.eval x) (s0_n1732.eval x) (s0_n1743.eval x) (s0_p794 x) (s0_p795 x)
def s0_n1745 : Tree Nat := .node 3 s0_n1742 s0_n1744
theorem s0_p797 (x : Nat → Bool) : add (s0_n1205.eval x) (bn396.eval x) = (s0_n1745.eval x) := merge add true false true (x 3) (s0_n1204.eval x) (s0_n1162.eval x) (bn396.eval x) (bn396.eval x) (s0_n1742.eval x) (s0_n1744.eval x) (s0_p793 x) (s0_p796 x)
def s0_n1746 : Tree Nat := .node 1 s0_n1133 s0_n1527
theorem s0_p798 (x : Nat → Bool) : add (s0_n1174.eval x) (bn393.eval x) = (s0_n1746.eval x) := merge add true true true (x 1) (s0_n1125.eval x) (s0_n1173.eval x) (bn348.eval x) (bn371.eval x) (s0_n1133.eval x) (s0_n1527.eval x) (s0_p382 x) (s0_p490 x)
def s0_n1747 : Tree Nat := .node 1 s0_n1660 s0_n1554
theorem s0_p799 (x : Nat → Bool) : add (s0_n1175.eval x) (bn395.eval x) = (s0_n1747.eval x) := merge add true true true (x 1) (s0_n1173.eval x) (s0_n1130.eval x) (bn351.eval x) (bn394.eval x) (s0_n1660.eval x) (s0_n1554.eval x) (s0_p699 x) (s0_p544 x)
def s0_n1748 : Tree Nat := .node 2 s0_n1746 s0_n1747
theorem s0_p800 (x : Nat → Bool) : add (s0_n1176.eval x) (bn396.eval x) = (s0_n1748.eval x) := merge add true true true (x 2) (s0_n1174.eval x) (s0_n1175.eval x) (bn393.eval x) (bn395.eval x) (s0_n1746.eval x) (s0_n1747.eval x) (s0_p798 x) (s0_p799 x)
def s0_n1749 : Tree Nat := .node 3 s0_n1748 s0_n1569
theorem s0_p801 (x : Nat → Bool) : add (s0_n1177.eval x) (bn396.eval x) = (s0_n1749.eval x) := merge add true false true (x 3) (s0_n1176.eval x) (s0_n1137.eval x) (bn396.eval x) (bn396.eval x) (s0_n1748.eval x) (s0_n1569.eval x) (s0_p800 x) (s0_p549 x)
def s0_n1750 : Tree Nat := .node 4 s0_n1745 s0_n1749
theorem s0_p802 (x : Nat → Bool) : add (s0_n1206.eval x) (bn396.eval x) = (s0_n1750.eval x) := merge add true false true (x 4) (s0_n1205.eval x) (s0_n1177.eval x) (bn396.eval x) (bn396.eval x) (s0_n1745.eval x) (s0_n1749.eval x) (s0_p797 x) (s0_p801 x)
def s0_n1751 : Tree Nat := .node 4 s0_n1749 s0_n1576
theorem s0_p803 (x : Nat → Bool) : add (s0_n1207.eval x) (bn396.eval x) = (s0_n1751.eval x) := merge add true false true (x 4) (s0_n1177.eval x) (s0_n1121.eval x) (bn396.eval x) (bn396.eval x) (s0_n1749.eval x) (s0_n1576.eval x) (s0_p801 x) (s0_p562 x)
def s0_n1752 : Tree Nat := .node 5 s0_n1750 s0_n1751
theorem s0_p804 (x : Nat → Bool) : add (s0_n1208.eval x) (bn396.eval x) = (s0_n1752.eval x) := merge add true false true (x 5) (s0_n1206.eval x) (s0_n1207.eval x) (bn396.eval x) (bn396.eval x) (s0_n1750.eval x) (s0_n1751.eval x) (s0_p802 x) (s0_p803 x)
def s0_n1753 : Tree Nat := .node 6 s0_n1738 s0_n1752
theorem s0_p805 (x : Nat → Bool) : add (s0_n1209.eval x) (bn451.eval x) = (s0_n1753.eval x) := merge add true true true (x 6) (s0_n1202.eval x) (s0_n1208.eval x) (bn450.eval x) (bn396.eval x) (s0_n1738.eval x) (s0_n1752.eval x) (s0_p787 x) (s0_p804 x)
def s0_n1754 : Tree Nat := .node 0 s0_n1150 s0_n1106
theorem s0_p806 (x : Nat → Bool) : add (s0_n1164.eval x) (bn364.eval x) = (s0_n1754.eval x) := merge add true true true (x 0) (bn3.eval x) (s0_n1124.eval x) (bn3.eval x) (bn20.eval x) (s0_n1150.eval x) (s0_n1106.eval x) (s0_p738 x) (s0_p381 x)
def s0_n1755 : Tree Nat := .node 1 s0_n1754 s0_n1515
theorem s0_p807 (x : Nat → Bool) : add (s0_n1165.eval x) (bn399.eval x) = (s0_n1755.eval x) := merge add true true true (x 1) (s0_n1164.eval x) (s0_n1128.eval x) (bn364.eval x) (bn371.eval x) (s0_n1754.eval x) (s0_n1515.eval x) (s0_p806 x) (s0_p471 x)
def s0_n1756 : Tree Nat := .node 2 s0_n1755 s0_n1565
theorem s0_p808 (x : Nat → Bool) : add (s0_n1166.eval x) (bn400.eval x) = (s0_n1756.eval x) := merge add true true true (x 2) (s0_n1165.eval x) (s0_n1131.eval x) (bn399.eval x) (bn395.eval x) (s0_n1755.eval x) (s0_n1565.eval x) (s0_p807 x) (s0_p545 x)
def s0_n1757 : Tree Nat := .node 1 s0_n1673 s0_n1492
theorem s0_p809 (x : Nat → Bool) : add (s0_n1168.eval x) (bn399.eval x) = (s0_n1757.eval x) := merge add true true true (x 1) (s0_n1167.eval x) (s0_n1134.eval x) (bn364.eval x) (bn371.eval x) (s0_n1673.eval x) (s0_n1492.eval x) (s0_p739 x) (s0_p480 x)
def s0_n1758 : Tree Nat := .node 2 s0_n1757 s0_n1568
theorem s0_p810 (x : Nat → Bool) : add (s0_n1169.eval x) (bn400.eval x) = (s0_n1758.eval x) := merge add true true true (x 2) (s0_n1168.eval x) (s0_n1136.eval x) (bn399.eval x) (bn395.eval x) (s0_n1757.eval x) (s0_n1568.eval x) (s0_p809 x) (s0_p548 x)
def s0_n1759 : Tree Nat := .node 3 s0_n1756 s0_n1758
theorem s0_p811 (x : Nat → Bool) : add (s0_n1170.eval x) (bn400.eval x) = (s0_n1759.eval x) := merge add true false true (x 3) (s0_n1166.eval x) (s0_n1169.eval x) (bn400.eval x) (bn400.eval x) (s0_n1756.eval x) (s0_n1758.eval x) (s0_p808 x) (s0_p810 x)
def s0_n1760 : Tree Nat := .node 4 s0_n1759 s0_n1582
theorem s0_p812 (x : Nat → Bool) : add (s0_n1237.eval x) (bn400.eval x) = (s0_n1760.eval x) := merge add true false true (x 4) (s0_n1170.eval x) (s0_n1147.eval x) (bn400.eval x) (bn400.eval x) (s0_n1759.eval x) (s0_n1582.eval x) (s0_p811 x) (s0_p570 x)
def s0_n1761 : Tree Nat := .node 5 s0_n1750 s0_n1760
theorem s0_p813 (x : Nat → Bool) : add (s0_n1238.eval x) (bn452.eval x) = (s0_n1761.eval x) := merge add true true true (x 5) (s0_n1206.eval x) (s0_n1237.eval x) (bn396.eval x) (bn400.eval x) (s0_n1750.eval x) (s0_n1760.eval x) (s0_p802 x) (s0_p812 x)
theorem s0_p814 (x : Nat → Bool) : add (s0_n1096.eval x) (bn404.eval x) = (s0_n1159.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn1.eval x) (bn9.eval x) (bn1.eval x) (s0_n1114.eval x) (s0_p45 x) (s0_p13 x)
def s0_n1762 : Tree Nat := .node 0 s0_n1124 s0_n1452
theorem s0_p815 (x : Nat → Bool) : add (s0_n1219.eval x) (bn404.eval x) = (s0_n1762.eval x) := merge add true true true (x 0) (bn9.eval x) (s0_n1114.eval x) (bn1.eval x) (bn9.eval x) (s0_n1124.eval x) (s0_n1452.eval x) (s0_p746 x) (s0_p574 x)
def s0_n1763 : Tree Nat := .node 1 s0_n1159 s0_n1762
theorem s0_p816 (x : Nat → Bool) : add (s0_n1220.eval x) (bn404.eval x) = (s0_n1763.eval x) := merge add true false true (x 1) (s0_n1096.eval x) (s0_n1219.eval x) (bn404.eval x) (bn404.eval x) (s0_n1159.eval x) (s0_n1762.eval x) (s0_p814 x) (s0_p815 x)
theorem s0_p817 (x : Nat → Bool) : add (bn9.eval x) (bn9.eval x) = (s0_n1446.eval x) := rfl
def s0_n1764 : Tree Nat := .node 0 s0_n1446 s0_n1456
theorem s0_p818 (x : Nat → Bool) : add (s0_n1219.eval x) (bn406.eval x) = (s0_n1764.eval x) := merge add true true true (x 0) (bn9.eval x) (s0_n1114.eval x) (bn9.eval x) (bn11.eval x) (s0_n1446.eval x) (s0_n1456.eval x) (s0_p817 x) (s0_p578 x)
def s0_n1765 : Tree Nat := .node 1 s0_n1764 s0_n1592
theorem s0_p819 (x : Nat → Bool) : add (s0_n1221.eval x) (bn408.eval x) = (s0_n1765.eval x) := merge add true true true (x 1) (s0_n1219.eval x) (s0_n1156.eval x) (bn406.eval x) (bn407.eval x) (s0_n1764.eval x) (s0_n1592.eval x) (s0_p818 x) (s0_p590 x)
def s0_n1766 : Tree Nat := .node 2 s0_n1763 s0_n1765
theorem s0_p820 (x : Nat → Bool) : add (s0_n1222.eval x) (bn410.eval x) = (s0_n1766.eval x) := merge add true true true (x 2) (s0_n1220.eval x) (s0_n1221.eval x) (bn404.eval x) (bn408.eval x) (s0_n1763.eval x) (s0_n1765.eval x) (s0_p816 x) (s0_p819 x)
def s0_n1767 : Tree Nat := .node 1 s0_n1159 s0_n1589
theorem s0_p821 (x : Nat → Bool) : add (s0_n1160.eval x) (bn404.eval x) = (s0_n1767.eval x) := merge add true false true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn404.eval x) (bn404.eval x) (s0_n1159.eval x) (s0_n1589.eval x) (s0_p814 x) (s0_p585 x)
def s0_n1768 : Tree Nat := .node 2 s0_n1767 s0_n1593
theorem s0_p822 (x : Nat → Bool) : add (s0_n1162.eval x) (bn410.eval x) = (s0_n1768.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1161.eval x) (bn404.eval x) (bn408.eval x) (s0_n1767.eval x) (s0_n1593.eval x) (s0_p821 x) (s0_p591 x)
def s0_n1769 : Tree Nat := .node 3 s0_n1766 s0_n1768
theorem s0_p823 (x : Nat → Bool) : add (s0_n1223.eval x) (bn410.eval x) = (s0_n1769.eval x) := merge add true false true (x 3) (s0_n1222.eval x) (s0_n1162.eval x) (bn410.eval x) (bn410.eval x) (s0_n1766.eval x) (s0_n1768.eval x) (s0_p820 x) (s0_p822 x)
theorem s0_p824 (x : Nat → Bool) : add (s0_n1224.eval x) (bn404.eval x) = (s0_n1173.eval x) := merge add true true true (x 0) (bn117.eval x) (s0_n1124.eval x) (bn1.eval x) (bn9.eval x) (s0_n1172.eval x) (s0_n1127.eval x) (s0_p756 x) (s0_p580 x)
def s0_n1770 : Tree Nat := .node 1 s0_n1173 s0_n1610
theorem s0_p825 (x : Nat → Bool) : add (s0_n1225.eval x) (bn404.eval x) = (s0_n1770.eval x) := merge add true false true (x 1) (s0_n1224.eval x) (s0_n1173.eval x) (bn404.eval x) (bn404.eval x) (s0_n1173.eval x) (s0_n1610.eval x) (s0_p824 x) (s0_p614 x)
def s0_n1771 : Tree Nat := .node 0 s0_n1452 s0_n1186
theorem s0_p826 (x : Nat → Bool) : add (s0_n1239.eval x) (bn407.eval x) = (s0_n1771.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1186.eval x) (bn9.eval x) (bn0.eval x) (s0_n1452.eval x) (s0_n1186.eval x) (s0_p574 x) (s0_p581 x)
def s0_n1772 : Tree Nat := .node 1 s0_n1612 s0_n1771
theorem s0_p827 (x : Nat → Bool) : add (s0_n1240.eval x) (bn408.eval x) = (s0_n1772.eval x) := merge add true true true (x 1) (s0_n1173.eval x) (s0_n1239.eval x) (bn406.eval x) (bn407.eval x) (s0_n1612.eval x) (s0_n1771.eval x) (s0_p617 x) (s0_p826 x)
def s0_n1773 : Tree Nat := .node 2 s0_n1770 s0_n1772
theorem s0_p828 (x : Nat → Bool) : add (s0_n1241.eval x) (bn410.eval x) = (s0_n1773.eval x) := merge add true true true (x 2) (s0_n1225.eval x) (s0_n1240.eval x) (bn404.eval x) (bn408.eval x) (s0_n1770.eval x) (s0_n1772.eval x) (s0_p825 x) (s0_p827 x)
def s0_n1774 : Tree Nat := .node 3 s0_n1773 s0_n1606
theorem s0_p829 (x : Nat → Bool) : add (s0_n1242.eval x) (bn410.eval x) = (s0_n1774.eval x) := merge add true false true (x 3) (s0_n1241.eval x) (s0_n1169.eval x) (bn410.eval x) (bn410.eval x) (s0_n1773.eval x) (s0_n1606.eval x) (s0_p828 x) (s0_p610 x)
def s0_n1775 : Tree Nat := .node 4 s0_n1769 s0_n1774
theorem s0_p830 (x : Nat → Bool) : add (s0_n1243.eval x) (bn410.eval x) = (s0_n1775.eval x) := merge add true false true (x 4) (s0_n1223.eval x) (s0_n1242.eval x) (bn410.eval x) (bn410.eval x) (s0_n1769.eval x) (s0_n1774.eval x) (s0_p823 x) (s0_p829 x)
def s0_n1776 : Tree Nat := .node 2 s0_n1770 s0_n1613
theorem s0_p831 (x : Nat → Bool) : add (s0_n1231.eval x) (bn410.eval x) = (s0_n1776.eval x) := merge add true true true (x 2) (s0_n1225.eval x) (s0_n1175.eval x) (bn404.eval x) (bn408.eval x) (s0_n1770.eval x) (s0_n1613.eval x) (s0_p825 x) (s0_p618 x)
def s0_n1777 : Tree Nat := .node 3 s0_n1776 s0_n1606
theorem s0_p832 (x : Nat → Bool) : add (s0_n1232.eval x) (bn410.eval x) = (s0_n1777.eval x) := merge add true false true (x 3) (s0_n1231.eval x) (s0_n1169.eval x) (bn410.eval x) (bn410.eval x) (s0_n1776.eval x) (s0_n1606.eval x) (s0_p831 x) (s0_p610 x)
def s0_n1778 : Tree Nat := .leaf (192)
theorem s0_p833 (x : Nat → Bool) : add (s0_n1115.eval x) (bn9.eval x) = (s0_n1778.eval x) := rfl
def s0_n1779 : Tree Nat := .node 0 s0_n1155 s0_n1778
theorem s0_p834 (x : Nat → Bool) : add (s0_n1116.eval x) (bn404.eval x) = (s0_n1779.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1115.eval x) (bn1.eval x) (bn9.eval x) (s0_n1155.eval x) (s0_n1778.eval x) (s0_p511 x) (s0_p833 x)
def s0_n1780 : Tree Nat := .node 1 s0_n1619 s0_n1779
theorem s0_p835 (x : Nat → Bool) : add (s0_n1145.eval x) (bn404.eval x) = (s0_n1780.eval x) := merge add true false true (x 1) (s0_n1142.eval x) (s0_n1116.eval x) (bn404.eval x) (bn404.eval x) (s0_n1619.eval x) (s0_n1779.eval x) (s0_p625 x) (s0_p834 x)
def s0_n1781 : Tree Nat := .node 2 s0_n1780 s0_n1632
theorem s0_p836 (x : Nat → Bool) : add (s0_n1146.eval x) (bn410.eval x) = (s0_n1781.eval x) := merge add true true true (x 2) (s0_n1145.eval x) (s0_n1119.eval x) (bn404.eval x) (bn408.eval x) (s0_n1780.eval x) (s0_n1632.eval x) (s0_p835 x) (s0_p641 x)
def s0_n1782 : Tree Nat := .node 3 s0_n1625 s0_n1781
theorem s0_p837 (x : Nat → Bool) : add (s0_n1147.eval x) (bn410.eval x) = (s0_n1782.eval x) := merge add true false true (x 3) (s0_n1144.eval x) (s0_n1146.eval x) (bn410.eval x) (bn410.eval x) (s0_n1625.eval x) (s0_n1781.eval x) (s0_p633 x) (s0_p836 x)
def s0_n1783 : Tree Nat := .node 4 s0_n1777 s0_n1782
theorem s0_p838 (x : Nat → Bool) : add (s0_n1233.eval x) (bn410.eval x) = (s0_n1783.eval x) := merge add true false true (x 4) (s0_n1232.eval x) (s0_n1147.eval x) (bn410.eval x) (bn410.eval x) (s0_n1777.eval x) (s0_n1782.eval x) (s0_p832 x) (s0_p837 x)
def s0_n1784 : Tree Nat := .node 5 s0_n1775 s0_n1783
theorem s0_p839 (x : Nat → Bool) : add (s0_n1244.eval x) (bn410.eval x) = (s0_n1784.eval x) := merge add true false true (x 5) (s0_n1243.eval x) (s0_n1233.eval x) (bn410.eval x) (bn410.eval x) (s0_n1775.eval x) (s0_n1783.eval x) (s0_p830 x) (s0_p838 x)
def s0_n1785 : Tree Nat := .node 6 s0_n1761 s0_n1784
theorem s0_p840 (x : Nat → Bool) : add (s0_n1245.eval x) (bn453.eval x) = (s0_n1785.eval x) := merge add true true true (x 6) (s0_n1238.eval x) (s0_n1244.eval x) (bn452.eval x) (bn410.eval x) (s0_n1761.eval x) (s0_n1784.eval x) (s0_p813 x) (s0_p839 x)
def s0_n1786 : Tree Nat := .node 7 s0_n1753 s0_n1785
theorem s0_p841 (x : Nat → Bool) : add (s0_n1246.eval x) (bn454.eval x) = (s0_n1786.eval x) := merge add true true true (x 7) (s0_n1209.eval x) (s0_n1245.eval x) (bn451.eval x) (bn453.eval x) (s0_n1753.eval x) (s0_n1785.eval x) (s0_p805 x) (s0_p840 x)
def s0_n1787 : Tree Nat := .node 8 s0_n1729 s0_n1786
theorem s0_p842 (x : Nat → Bool) : add (s0_n1247.eval x) (bn455.eval x) = (s0_n1787.eval x) := merge add true true true (x 8) (s0_n1236.eval x) (s0_n1246.eval x) (bn449.eval x) (bn454.eval x) (s0_n1729.eval x) (s0_n1786.eval x) (s0_p772 x) (s0_p841 x)
def s0_n1788 : Tree Nat := .node 9 s0_n1639 s0_n1787
theorem s0_p843 (x : Nat → Bool) : add (s0_n1248.eval x) (bn456.eval x) = (s0_n1788.eval x) := merge add true true true (x 9) (s0_n1200.eval x) (s0_n1247.eval x) (bn421.eval x) (bn455.eval x) (s0_n1639.eval x) (s0_n1787.eval x) (s0_p648 x) (s0_p842 x)
def s0_n1789 : Tree Nat := .node 4 s0_n1103 s0_n1656
theorem s0_p844 (x : Nat → Bool) : add (s0_n1122.eval x) (bn457.eval x) = (s0_n1789.eval x) := merge add true true true (x 4) (s0_n1103.eval x) (s0_n1121.eval x) (bn0.eval x) (bn423.eval x) (s0_n1103.eval x) (s0_n1656.eval x) (s0_p0 x) (s0_p672 x)
def s0_n1790 : Tree Nat := .node 5 s0_n1103 s0_n1789
theorem s0_p845 (x : Nat → Bool) : add (s0_n1123.eval x) (bn458.eval x) = (s0_n1790.eval x) := merge add true true true (x 5) (s0_n1103.eval x) (s0_n1122.eval x) (bn0.eval x) (bn457.eval x) (s0_n1103.eval x) (s0_n1789.eval x) (s0_p0 x) (s0_p844 x)
def s0_n1791 : Tree Nat := .node 6 s0_n1790 s0_n1488
theorem s0_p846 (x : Nat → Bool) : add (s0_n1141.eval x) (bn459.eval x) = (s0_n1791.eval x) := merge add true true true (x 6) (s0_n1123.eval x) (s0_n1140.eval x) (bn458.eval x) (bn362.eval x) (s0_n1790.eval x) (s0_n1488.eval x) (s0_p845 x) (s0_p427 x)
theorem s0_p847 (x : Nat → Bool) : add (s0_n1249.eval x) (bn143.eval x) = (s0_n1126.eval x) := rfl
theorem s0_p848 (x : Nat → Bool) : add (s0_n1250.eval x) (bn460.eval x) = (s0_n1641.eval x) := merge add true true true (x 0) (s0_n1249.eval x) (s0_n1127.eval x) (bn143.eval x) (bn24.eval x) (s0_n1126.eval x) (s0_n1442.eval x) (s0_p847 x) (s0_p388 x)
def s0_n1792 : Tree Nat := .node 1 s0_n1641 s0_n1466
theorem s0_p849 (x : Nat → Bool) : add (s0_n1251.eval x) (bn461.eval x) = (s0_n1792.eval x) := merge add true true true (x 1) (s0_n1250.eval x) (s0_n1130.eval x) (bn460.eval x) (bn352.eval x) (s0_n1641.eval x) (s0_n1466.eval x) (s0_p848 x) (s0_p392 x)
def s0_n1793 : Tree Nat := .node 2 s0_n1464 s0_n1792
theorem s0_p850 (x : Nat → Bool) : add (s0_n1252.eval x) (bn462.eval x) = (s0_n1793.eval x) := merge add true true true (x 2) (s0_n1129.eval x) (s0_n1251.eval x) (bn350.eval x) (bn461.eval x) (s0_n1464.eval x) (s0_n1792.eval x) (s0_p386 x) (s0_p849 x)
def s0_n1794 : Tree Nat := .node 3 s0_n1793 s0_n1472
theorem s0_p851 (x : Nat → Bool) : add (s0_n1253.eval x) (bn463.eval x) = (s0_n1794.eval x) := merge add true true true (x 3) (s0_n1252.eval x) (s0_n1137.eval x) (bn462.eval x) (bn354.eval x) (s0_n1793.eval x) (s0_n1472.eval x) (s0_p850 x) (s0_p401 x)
def s0_n1795 : Tree Nat := .node 4 s0_n1103 s0_n1794
theorem s0_p852 (x : Nat → Bool) : add (s0_n1254.eval x) (bn464.eval x) = (s0_n1795.eval x) := merge add true true true (x 4) (s0_n1103.eval x) (s0_n1253.eval x) (bn0.eval x) (bn463.eval x) (s0_n1103.eval x) (s0_n1794.eval x) (s0_p0 x) (s0_p851 x)
def s0_n1796 : Tree Nat := .node 5 s0_n1795 s0_n1500
theorem s0_p853 (x : Nat → Bool) : add (s0_n1255.eval x) (bn465.eval x) = (s0_n1796.eval x) := merge add true true true (x 5) (s0_n1254.eval x) (s0_n1148.eval x) (bn464.eval x) (bn367.eval x) (s0_n1795.eval x) (s0_n1500.eval x) (s0_p852 x) (s0_p442 x)
def s0_n1797 : Tree Nat := .node 1 s0_n1470 s0_n1504
theorem s0_p854 (x : Nat → Bool) : add (s0_n1203.eval x) (bn373.eval x) = (s0_n1797.eval x) := merge add true true true (x 1) (s0_n1151.eval x) (s0_n1156.eval x) (bn371.eval x) (bn372.eval x) (s0_n1470.eval x) (s0_n1504.eval x) (s0_p788 x) (s0_p453 x)
def s0_n1798 : Tree Nat := .node 2 s0_n1502 s0_n1797
theorem s0_p855 (x : Nat → Bool) : add (s0_n1204.eval x) (bn374.eval x) = (s0_n1798.eval x) := merge add true true true (x 2) (s0_n1152.eval x) (s0_n1203.eval x) (bn370.eval x) (bn373.eval x) (s0_n1502.eval x) (s0_n1797.eval x) (s0_p447 x) (s0_p854 x)
def s0_n1799 : Tree Nat := .node 0 s0_n1126 s0_n1153
theorem s0_p856 (x : Nat → Bool) : add (s0_n1256.eval x) (bn371.eval x) = (s0_n1799.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1153.eval x) (bn3.eval x) (bn0.eval x) (s0_n1126.eval x) (s0_n1153.eval x) (s0_p429 x) (s0_p449 x)
def s0_n1800 : Tree Nat := .node 1 s0_n1799 s0_n1504
theorem s0_p857 (x : Nat → Bool) : add (s0_n1257.eval x) (bn373.eval x) = (s0_n1800.eval x) := merge add true true true (x 1) (s0_n1256.eval x) (s0_n1156.eval x) (bn371.eval x) (bn372.eval x) (s0_n1799.eval x) (s0_n1504.eval x) (s0_p856 x) (s0_p453 x)
def s0_n1801 : Tree Nat := .node 2 s0_n1507 s0_n1800
theorem s0_p858 (x : Nat → Bool) : add (s0_n1258.eval x) (bn374.eval x) = (s0_n1801.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1257.eval x) (bn370.eval x) (bn373.eval x) (s0_n1507.eval x) (s0_n1800.eval x) (s0_p458 x) (s0_p857 x)
def s0_n1802 : Tree Nat := .node 3 s0_n1798 s0_n1801
theorem s0_p859 (x : Nat → Bool) : add (s0_n1259.eval x) (bn374.eval x) = (s0_n1802.eval x) := merge add true false true (x 3) (s0_n1204.eval x) (s0_n1258.eval x) (bn374.eval x) (bn374.eval x) (s0_n1798.eval x) (s0_n1801.eval x) (s0_p855 x) (s0_p858 x)
def s0_n1803 : Tree Nat := .node 4 s0_n1802 s0_n1523
theorem s0_p860 (x : Nat → Bool) : add (s0_n1260.eval x) (bn376.eval x) = (s0_n1803.eval x) := merge add true true true (x 4) (s0_n1259.eval x) (s0_n1170.eval x) (bn374.eval x) (bn375.eval x) (s0_n1802.eval x) (s0_n1523.eval x) (s0_p859 x) (s0_p483 x)
def s0_n1804 : Tree Nat := .node 0 s0_n1126 s0_n1107
theorem s0_p861 (x : Nat → Bool) : add (s0_n1261.eval x) (bn163.eval x) = (s0_n1804.eval x) := merge add true true true (x 0) (s0_n1249.eval x) (s0_n1107.eval x) (bn143.eval x) (bn0.eval x) (s0_n1126.eval x) (s0_n1107.eval x) (s0_p847 x) (s0_p504 x)
def s0_n1805 : Tree Nat := .node 1 s0_n1804 s0_n1538
theorem s0_p862 (x : Nat → Bool) : add (s0_n1262.eval x) (bn466.eval x) = (s0_n1805.eval x) := merge add true true true (x 1) (s0_n1261.eval x) (s0_n1111.eval x) (bn163.eval x) (bn372.eval x) (s0_n1804.eval x) (s0_n1538.eval x) (s0_p861 x) (s0_p507 x)
def s0_n1806 : Tree Nat := .node 2 s0_n1723 s0_n1805
theorem s0_p863 (x : Nat → Bool) : add (s0_n1263.eval x) (bn467.eval x) = (s0_n1806.eval x) := merge add true true true (x 2) (s0_n1143.eval x) (s0_n1262.eval x) (bn369.eval x) (bn466.eval x) (s0_n1723.eval x) (s0_n1805.eval x) (s0_p766 x) (s0_p862 x)
def s0_n1807 : Tree Nat := .node 3 s0_n1806 s0_n1548
theorem s0_p864 (x : Nat → Bool) : add (s0_n1264.eval x) (bn468.eval x) = (s0_n1807.eval x) := merge add true true true (x 3) (s0_n1263.eval x) (s0_n1146.eval x) (bn467.eval x) (bn375.eval x) (s0_n1806.eval x) (s0_n1548.eval x) (s0_p863 x) (s0_p520 x)
def s0_n1808 : Tree Nat := .node 4 s0_n1533 s0_n1807
theorem s0_p865 (x : Nat → Bool) : add (s0_n1265.eval x) (bn469.eval x) = (s0_n1808.eval x) := merge add true true true (x 4) (s0_n1177.eval x) (s0_n1264.eval x) (bn374.eval x) (bn468.eval x) (s0_n1533.eval x) (s0_n1807.eval x) (s0_p496 x) (s0_p864 x)
def s0_n1809 : Tree Nat := .node 5 s0_n1803 s0_n1808
theorem s0_p866 (x : Nat → Bool) : add (s0_n1266.eval x) (bn470.eval x) = (s0_n1809.eval x) := merge add true true true (x 5) (s0_n1260.eval x) (s0_n1265.eval x) (bn376.eval x) (bn469.eval x) (s0_n1803.eval x) (s0_n1808.eval x) (s0_p860 x) (s0_p865 x)
def s0_n1810 : Tree Nat := .node 6 s0_n1796 s0_n1809
theorem s0_p867 (x : Nat → Bool) : add (s0_n1267.eval x) (bn471.eval x) = (s0_n1810.eval x) := merge add true true true (x 6) (s0_n1255.eval x) (s0_n1266.eval x) (bn465.eval x) (bn470.eval x) (s0_n1796.eval x) (s0_n1809.eval x) (s0_p853 x) (s0_p866 x)
def s0_n1811 : Tree Nat := .node 7 s0_n1791 s0_n1810
theorem s0_p868 (x : Nat → Bool) : add (s0_n1268.eval x) (bn472.eval x) = (s0_n1811.eval x) := merge add true true true (x 7) (s0_n1141.eval x) (s0_n1267.eval x) (bn459.eval x) (bn471.eval x) (s0_n1791.eval x) (s0_n1810.eval x) (s0_p846 x) (s0_p867 x)
def s0_n1812 : Tree Nat := .node 1 s0_n1512 s0_n1449
theorem s0_p869 (x : Nat → Bool) : add (s0_n1112.eval x) (bn473.eval x) = (s0_n1812.eval x) := merge add true true true (x 1) (s0_n1108.eval x) (s0_n1111.eval x) (bn387.eval x) (bn340.eval x) (s0_n1512.eval x) (s0_n1449.eval x) (s0_p530 x) (s0_p364 x)
def s0_n1813 : Tree Nat := .node 2 s0_n1507 s0_n1812
theorem s0_p870 (x : Nat → Bool) : add (s0_n1113.eval x) (bn474.eval x) = (s0_n1813.eval x) := merge add true true true (x 2) (s0_n1109.eval x) (s0_n1112.eval x) (bn386.eval x) (bn473.eval x) (s0_n1507.eval x) (s0_n1812.eval x) (s0_p528 x) (s0_p869 x)
def s0_n1814 : Tree Nat := .node 1 s0_n1527 s0_n1457
theorem s0_p871 (x : Nat → Bool) : add (s0_n1119.eval x) (bn475.eval x) = (s0_n1814.eval x) := merge add true true true (x 1) (s0_n1116.eval x) (s0_n1118.eval x) (bn387.eval x) (bn133.eval x) (s0_n1527.eval x) (s0_n1457.eval x) (s0_p536 x) (s0_p375 x)
def s0_n1815 : Tree Nat := .node 2 s0_n1557 s0_n1814
theorem s0_p872 (x : Nat → Bool) : add (s0_n1120.eval x) (bn476.eval x) = (s0_n1815.eval x) := merge add true true true (x 2) (s0_n1117.eval x) (s0_n1119.eval x) (bn386.eval x) (bn475.eval x) (s0_n1557.eval x) (s0_n1814.eval x) (s0_p534 x) (s0_p871 x)
def s0_n1816 : Tree Nat := .node 3 s0_n1813 s0_n1815
theorem s0_p873 (x : Nat → Bool) : add (s0_n1121.eval x) (bn477.eval x) = (s0_n1816.eval x) := merge add true true true (x 3) (s0_n1113.eval x) (s0_n1120.eval x) (bn474.eval x) (bn476.eval x) (s0_n1813.eval x) (s0_n1815.eval x) (s0_p870 x) (s0_p872 x)
def s0_n1817 : Tree Nat := .node 4 s0_n1103 s0_n1816
theorem s0_p874 (x : Nat → Bool) : add (s0_n1122.eval x) (bn478.eval x) = (s0_n1817.eval x) := merge add true true true (x 4) (s0_n1103.eval x) (s0_n1121.eval x) (bn0.eval x) (bn477.eval x) (s0_n1103.eval x) (s0_n1816.eval x) (s0_p0 x) (s0_p873 x)
def s0_n1818 : Tree Nat := .node 5 s0_n1103 s0_n1817
theorem s0_p875 (x : Nat → Bool) : add (s0_n1123.eval x) (bn479.eval x) = (s0_n1818.eval x) := merge add true true true (x 5) (s0_n1103.eval x) (s0_n1122.eval x) (bn0.eval x) (bn478.eval x) (s0_n1103.eval x) (s0_n1817.eval x) (s0_p0 x) (s0_p874 x)
def s0_n1819 : Tree Nat := .node 6 s0_n1818 s0_n1578
theorem s0_p876 (x : Nat → Bool) : add (s0_n1141.eval x) (bn480.eval x) = (s0_n1819.eval x) := merge add true true true (x 6) (s0_n1123.eval x) (s0_n1140.eval x) (bn479.eval x) (bn397.eval x) (s0_n1818.eval x) (s0_n1578.eval x) (s0_p875 x) (s0_p564 x)
theorem s0_p877 (x : Nat → Bool) : add (s0_n1269.eval x) (bn460.eval x) = (s0_n1508.eval x) := merge add true true true (x 0) (s0_n1249.eval x) (s0_n1097.eval x) (bn143.eval x) (bn24.eval x) (s0_n1126.eval x) (s0_n1114.eval x) (s0_p847 x) (s0_p31 x)
def s0_n1820 : Tree Nat := .node 1 s0_n1508 s0_n1554
theorem s0_p878 (x : Nat → Bool) : add (s0_n1270.eval x) (bn481.eval x) = (s0_n1820.eval x) := merge add true true true (x 1) (s0_n1269.eval x) (s0_n1130.eval x) (bn460.eval x) (bn394.eval x) (s0_n1508.eval x) (s0_n1554.eval x) (s0_p877 x) (s0_p544 x)
def s0_n1821 : Tree Nat := .node 2 s0_n1567 s0_n1820
theorem s0_p879 (x : Nat → Bool) : add (s0_n1271.eval x) (bn482.eval x) = (s0_n1821.eval x) := merge add true true true (x 2) (s0_n1135.eval x) (s0_n1270.eval x) (bn393.eval x) (bn481.eval x) (s0_n1567.eval x) (s0_n1820.eval x) (s0_p547 x) (s0_p878 x)
def s0_n1822 : Tree Nat := .node 3 s0_n1566 s0_n1821
theorem s0_p880 (x : Nat → Bool) : add (s0_n1272.eval x) (bn483.eval x) = (s0_n1822.eval x) := merge add true true true (x 3) (s0_n1132.eval x) (s0_n1271.eval x) (bn396.eval x) (bn482.eval x) (s0_n1566.eval x) (s0_n1821.eval x) (s0_p546 x) (s0_p879 x)
def s0_n1823 : Tree Nat := .node 4 s0_n1103 s0_n1822
theorem s0_p881 (x : Nat → Bool) : add (s0_n1273.eval x) (bn484.eval x) = (s0_n1823.eval x) := merge add true true true (x 4) (s0_n1103.eval x) (s0_n1272.eval x) (bn0.eval x) (bn483.eval x) (s0_n1103.eval x) (s0_n1822.eval x) (s0_p0 x) (s0_p880 x)
def s0_n1824 : Tree Nat := .node 5 s0_n1823 s0_n1583
theorem s0_p882 (x : Nat → Bool) : add (s0_n1274.eval x) (bn485.eval x) = (s0_n1824.eval x) := merge add true true true (x 5) (s0_n1273.eval x) (s0_n1148.eval x) (bn484.eval x) (bn401.eval x) (s0_n1823.eval x) (s0_n1583.eval x) (s0_p881 x) (s0_p571 x)
def s0_n1825 : Tree Nat := .node 1 s0_n1541 s0_n1592
theorem s0_p883 (x : Nat → Bool) : add (s0_n1203.eval x) (bn408.eval x) = (s0_n1825.eval x) := merge add true true true (x 1) (s0_n1151.eval x) (s0_n1156.eval x) (bn406.eval x) (bn407.eval x) (s0_n1541.eval x) (s0_n1592.eval x) (s0_p579 x) (s0_p590 x)
def s0_n1826 : Tree Nat := .node 2 s0_n1585 s0_n1825
theorem s0_p884 (x : Nat → Bool) : add (s0_n1204.eval x) (bn409.eval x) = (s0_n1826.eval x) := merge add true true true (x 2) (s0_n1152.eval x) (s0_n1203.eval x) (bn405.eval x) (bn408.eval x) (s0_n1585.eval x) (s0_n1825.eval x) (s0_p576 x) (s0_p883 x)
def s0_n1827 : Tree Nat := .node 1 s0_n1591 s0_n1586
theorem s0_p885 (x : Nat → Bool) : add (s0_n1275.eval x) (bn408.eval x) = (s0_n1827.eval x) := merge add true true true (x 1) (s0_n1159.eval x) (s0_n1187.eval x) (bn406.eval x) (bn407.eval x) (s0_n1591.eval x) (s0_n1586.eval x) (s0_p588 x) (s0_p582 x)
def s0_n1828 : Tree Nat := .node 2 s0_n1590 s0_n1827
theorem s0_p886 (x : Nat → Bool) : add (s0_n1276.eval x) (bn409.eval x) = (s0_n1828.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1275.eval x) (bn405.eval x) (bn408.eval x) (s0_n1590.eval x) (s0_n1827.eval x) (s0_p586 x) (s0_p885 x)
def s0_n1829 : Tree Nat := .node 3 s0_n1826 s0_n1828
theorem s0_p887 (x : Nat → Bool) : add (s0_n1277.eval x) (bn409.eval x) = (s0_n1829.eval x) := merge add true false true (x 3) (s0_n1204.eval x) (s0_n1276.eval x) (bn409.eval x) (bn409.eval x) (s0_n1826.eval x) (s0_n1828.eval x) (s0_p884 x) (s0_p886 x)
def s0_n1830 : Tree Nat := .node 4 s0_n1829 s0_n1607
theorem s0_p888 (x : Nat → Bool) : add (s0_n1278.eval x) (bn411.eval x) = (s0_n1830.eval x) := merge add true true true (x 4) (s0_n1277.eval x) (s0_n1170.eval x) (bn409.eval x) (bn410.eval x) (s0_n1829.eval x) (s0_n1607.eval x) (s0_p887 x) (s0_p611 x)
def s0_n1831 : Tree Nat := .node 0 s0_n1126 s0_n1629
theorem s0_p889 (x : Nat → Bool) : add (s0_n1279.eval x) (bn486.eval x) = (s0_n1831.eval x) := merge add true true true (x 0) (s0_n1249.eval x) (s0_n1115.eval x) (bn143.eval x) (bn11.eval x) (s0_n1126.eval x) (s0_n1629.eval x) (s0_p847 x) (s0_p637 x)
def s0_n1832 : Tree Nat := .node 1 s0_n1831 s0_n1631
theorem s0_p890 (x : Nat → Bool) : add (s0_n1280.eval x) (bn487.eval x) = (s0_n1832.eval x) := merge add true true true (x 1) (s0_n1279.eval x) (s0_n1118.eval x) (bn486.eval x) (bn407.eval x) (s0_n1831.eval x) (s0_n1631.eval x) (s0_p889 x) (s0_p640 x)
def s0_n1833 : Tree Nat := .node 2 s0_n1780 s0_n1832
theorem s0_p891 (x : Nat → Bool) : add (s0_n1281.eval x) (bn488.eval x) = (s0_n1833.eval x) := merge add true true true (x 2) (s0_n1145.eval x) (s0_n1280.eval x) (bn404.eval x) (bn487.eval x) (s0_n1780.eval x) (s0_n1832.eval x) (s0_p835 x) (s0_p890 x)
def s0_n1834 : Tree Nat := .node 3 s0_n1625 s0_n1833
theorem s0_p892 (x : Nat → Bool) : add (s0_n1282.eval x) (bn489.eval x) = (s0_n1834.eval x) := merge add true true true (x 3) (s0_n1144.eval x) (s0_n1281.eval x) (bn410.eval x) (bn488.eval x) (s0_n1625.eval x) (s0_n1833.eval x) (s0_p633 x) (s0_p891 x)
def s0_n1835 : Tree Nat := .node 4 s0_n1618 s0_n1834
theorem s0_p893 (x : Nat → Bool) : add (s0_n1283.eval x) (bn490.eval x) = (s0_n1835.eval x) := merge add true true true (x 4) (s0_n1177.eval x) (s0_n1282.eval x) (bn409.eval x) (bn489.eval x) (s0_n1618.eval x) (s0_n1834.eval x) (s0_p623 x) (s0_p892 x)
def s0_n1836 : Tree Nat := .node 5 s0_n1830 s0_n1835
theorem s0_p894 (x : Nat → Bool) : add (s0_n1284.eval x) (bn491.eval x) = (s0_n1836.eval x) := merge add true true true (x 5) (s0_n1278.eval x) (s0_n1283.eval x) (bn411.eval x) (bn490.eval x) (s0_n1830.eval x) (s0_n1835.eval x) (s0_p888 x) (s0_p893 x)
def s0_n1837 : Tree Nat := .node 6 s0_n1824 s0_n1836
theorem s0_p895 (x : Nat → Bool) : add (s0_n1285.eval x) (bn492.eval x) = (s0_n1837.eval x) := merge add true true true (x 6) (s0_n1274.eval x) (s0_n1284.eval x) (bn485.eval x) (bn491.eval x) (s0_n1824.eval x) (s0_n1836.eval x) (s0_p882 x) (s0_p894 x)
def s0_n1838 : Tree Nat := .node 7 s0_n1819 s0_n1837
theorem s0_p896 (x : Nat → Bool) : add (s0_n1286.eval x) (bn493.eval x) = (s0_n1838.eval x) := merge add true true true (x 7) (s0_n1141.eval x) (s0_n1285.eval x) (bn480.eval x) (bn492.eval x) (s0_n1819.eval x) (s0_n1837.eval x) (s0_p876 x) (s0_p895 x)
def s0_n1839 : Tree Nat := .node 8 s0_n1811 s0_n1838
theorem s0_p897 (x : Nat → Bool) : add (s0_n1287.eval x) (bn494.eval x) = (s0_n1839.eval x) := merge add true true true (x 8) (s0_n1268.eval x) (s0_n1286.eval x) (bn472.eval x) (bn493.eval x) (s0_n1811.eval x) (s0_n1838.eval x) (s0_p868 x) (s0_p896 x)
def s0_n1840 : Tree Nat := .node 4 s0_n1680 s0_n1486
theorem s0_p898 (x : Nat → Bool) : add (s0_n1207.eval x) (bn360.eval x) = (s0_n1840.eval x) := merge add true false true (x 4) (s0_n1177.eval x) (s0_n1121.eval x) (bn360.eval x) (bn360.eval x) (s0_n1680.eval x) (s0_n1486.eval x) (s0_p716 x) (s0_p425 x)
def s0_n1841 : Tree Nat := .node 5 s0_n1694 s0_n1840
theorem s0_p899 (x : Nat → Bool) : add (s0_n1208.eval x) (bn495.eval x) = (s0_n1841.eval x) := merge add true true true (x 5) (s0_n1206.eval x) (s0_n1207.eval x) (bn354.eval x) (bn360.eval x) (s0_n1694.eval x) (s0_n1840.eval x) (s0_p730 x) (s0_p898 x)
def s0_n1842 : Tree Nat := .node 6 s0_n1658 s0_n1841
theorem s0_p900 (x : Nat → Bool) : add (s0_n1209.eval x) (bn496.eval x) = (s0_n1842.eval x) := merge add true true true (x 6) (s0_n1202.eval x) (s0_n1208.eval x) (bn424.eval x) (bn495.eval x) (s0_n1658.eval x) (s0_n1841.eval x) (s0_p674 x) (s0_p899 x)
def s0_n1843 : Tree Nat := .node 1 s0_n1754 s0_n1463
theorem s0_p901 (x : Nat → Bool) : add (s0_n1165.eval x) (bn365.eval x) = (s0_n1843.eval x) := merge add true true true (x 1) (s0_n1164.eval x) (s0_n1128.eval x) (bn364.eval x) (bn349.eval x) (s0_n1754.eval x) (s0_n1463.eval x) (s0_p806 x) (s0_p385 x)
def s0_n1844 : Tree Nat := .node 2 s0_n1843 s0_n1467
theorem s0_p902 (x : Nat → Bool) : add (s0_n1166.eval x) (bn366.eval x) = (s0_n1844.eval x) := merge add true true true (x 2) (s0_n1165.eval x) (s0_n1131.eval x) (bn365.eval x) (bn353.eval x) (s0_n1843.eval x) (s0_n1467.eval x) (s0_p901 x) (s0_p393 x)
def s0_n1845 : Tree Nat := .node 3 s0_n1844 s0_n1703
theorem s0_p903 (x : Nat → Bool) : add (s0_n1170.eval x) (bn366.eval x) = (s0_n1845.eval x) := merge add true false true (x 3) (s0_n1166.eval x) (s0_n1169.eval x) (bn366.eval x) (bn366.eval x) (s0_n1844.eval x) (s0_n1703.eval x) (s0_p902 x) (s0_p741 x)
def s0_n1846 : Tree Nat := .node 4 s0_n1845 s0_n1499
theorem s0_p904 (x : Nat → Bool) : add (s0_n1237.eval x) (bn366.eval x) = (s0_n1846.eval x) := merge add true false true (x 4) (s0_n1170.eval x) (s0_n1147.eval x) (bn366.eval x) (bn366.eval x) (s0_n1845.eval x) (s0_n1499.eval x) (s0_p903 x) (s0_p441 x)
def s0_n1847 : Tree Nat := .node 5 s0_n1694 s0_n1846
theorem s0_p905 (x : Nat → Bool) : add (s0_n1238.eval x) (bn497.eval x) = (s0_n1847.eval x) := merge add true true true (x 5) (s0_n1206.eval x) (s0_n1237.eval x) (bn354.eval x) (bn366.eval x) (s0_n1694.eval x) (s0_n1846.eval x) (s0_p730 x) (s0_p904 x)
def s0_n1848 : Tree Nat := .node 4 s0_n1713 s0_n1722
theorem s0_p906 (x : Nat → Bool) : add (s0_n1288.eval x) (bn375.eval x) = (s0_n1848.eval x) := merge add true false true (x 4) (s0_n1223.eval x) (s0_n1232.eval x) (bn375.eval x) (bn375.eval x) (s0_n1713.eval x) (s0_n1722.eval x) (s0_p755 x) (s0_p765 x)
def s0_n1849 : Tree Nat := .node 5 s0_n1848 s0_n1726
theorem s0_p907 (x : Nat → Bool) : add (s0_n1289.eval x) (bn375.eval x) = (s0_n1849.eval x) := merge add true false true (x 5) (s0_n1288.eval x) (s0_n1233.eval x) (bn375.eval x) (bn375.eval x) (s0_n1848.eval x) (s0_n1726.eval x) (s0_p906 x) (s0_p769 x)
def s0_n1850 : Tree Nat := .node 6 s0_n1847 s0_n1849
theorem s0_p908 (x : Nat → Bool) : add (s0_n1290.eval x) (bn498.eval x) = (s0_n1850.eval x) := merge add true true true (x 6) (s0_n1238.eval x) (s0_n1289.eval x) (bn497.eval x) (bn375.eval x) (s0_n1847.eval x) (s0_n1849.eval x) (s0_p905 x) (s0_p907 x)
def s0_n1851 : Tree Nat := .node 7 s0_n1842 s0_n1850
theorem s0_p909 (x : Nat → Bool) : add (s0_n1291.eval x) (bn499.eval x) = (s0_n1851.eval x) := merge add true true true (x 7) (s0_n1209.eval x) (s0_n1290.eval x) (bn496.eval x) (bn498.eval x) (s0_n1842.eval x) (s0_n1850.eval x) (s0_p900 x) (s0_p908 x)
def s0_n1852 : Tree Nat := .node 1 s0_n1659 s0_n1508
theorem s0_p910 (x : Nat → Bool) : add (s0_n1160.eval x) (bn500.eval x) = (s0_n1852.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn425.eval x) (bn371.eval x) (s0_n1659.eval x) (s0_n1508.eval x) (s0_p686 x) (s0_p459 x)
def s0_n1853 : Tree Nat := .node 2 s0_n1852 s0_n1743
theorem s0_p911 (x : Nat → Bool) : add (s0_n1162.eval x) (bn501.eval x) = (s0_n1853.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1161.eval x) (bn500.eval x) (bn395.eval x) (s0_n1852.eval x) (s0_n1743.eval x) (s0_p910 x) (s0_p795 x)
def s0_n1854 : Tree Nat := .node 3 s0_n1742 s0_n1853
theorem s0_p912 (x : Nat → Bool) : add (s0_n1205.eval x) (bn502.eval x) = (s0_n1854.eval x) := merge add true true true (x 3) (s0_n1204.eval x) (s0_n1162.eval x) (bn396.eval x) (bn501.eval x) (s0_n1742.eval x) (s0_n1853.eval x) (s0_p793 x) (s0_p911 x)
def s0_n1855 : Tree Nat := .node 4 s0_n1854 s0_n1749
theorem s0_p913 (x : Nat → Bool) : add (s0_n1206.eval x) (bn503.eval x) = (s0_n1855.eval x) := merge add true true true (x 4) (s0_n1205.eval x) (s0_n1177.eval x) (bn502.eval x) (bn396.eval x) (s0_n1854.eval x) (s0_n1749.eval x) (s0_p912 x) (s0_p801 x)
def s0_n1856 : Tree Nat := .node 0 s0_n1110 s0_n1186
theorem s0_p914 (x : Nat → Bool) : add (s0_n1118.eval x) (bn266.eval x) = (s0_n1856.eval x) := merge add true true true (x 0) (s0_n1110.eval x) (s0_n1100.eval x) (bn0.eval x) (bn79.eval x) (s0_n1110.eval x) (s0_n1186.eval x) (s0_p558 x) (s0_p95 x)
def s0_n1857 : Tree Nat := .node 1 s0_n1496 s0_n1856
theorem s0_p915 (x : Nat → Bool) : add (s0_n1119.eval x) (bn504.eval x) = (s0_n1857.eval x) := merge add true true true (x 1) (s0_n1116.eval x) (s0_n1118.eval x) (bn351.eval x) (bn266.eval x) (s0_n1496.eval x) (s0_n1856.eval x) (s0_p438 x) (s0_p914 x)
def s0_n1858 : Tree Nat := .node 2 s0_n1572 s0_n1857
theorem s0_p916 (x : Nat → Bool) : add (s0_n1120.eval x) (bn505.eval x) = (s0_n1858.eval x) := merge add true true true (x 2) (s0_n1117.eval x) (s0_n1119.eval x) (bn393.eval x) (bn504.eval x) (s0_n1572.eval x) (s0_n1857.eval x) (s0_p557 x) (s0_p915 x)
def s0_n1859 : Tree Nat := .node 3 s0_n1532 s0_n1858
theorem s0_p917 (x : Nat → Bool) : add (s0_n1121.eval x) (bn506.eval x) = (s0_n1859.eval x) := merge add true true true (x 3) (s0_n1113.eval x) (s0_n1120.eval x) (bn396.eval x) (bn505.eval x) (s0_n1532.eval x) (s0_n1858.eval x) (s0_p556 x) (s0_p916 x)
def s0_n1860 : Tree Nat := .node 4 s0_n1749 s0_n1859
theorem s0_p918 (x : Nat → Bool) : add (s0_n1207.eval x) (bn507.eval x) = (s0_n1860.eval x) := merge add true true true (x 4) (s0_n1177.eval x) (s0_n1121.eval x) (bn396.eval x) (bn506.eval x) (s0_n1749.eval x) (s0_n1859.eval x) (s0_p801 x) (s0_p917 x)
def s0_n1861 : Tree Nat := .node 5 s0_n1855 s0_n1860
theorem s0_p919 (x : Nat → Bool) : add (s0_n1208.eval x) (bn508.eval x) = (s0_n1861.eval x) := merge add true true true (x 5) (s0_n1206.eval x) (s0_n1207.eval x) (bn503.eval x) (bn507.eval x) (s0_n1855.eval x) (s0_n1860.eval x) (s0_p913 x) (s0_p918 x)
def s0_n1862 : Tree Nat := .node 6 s0_n1738 s0_n1861
theorem s0_p920 (x : Nat → Bool) : add (s0_n1209.eval x) (bn509.eval x) = (s0_n1862.eval x) := merge add true true true (x 6) (s0_n1202.eval x) (s0_n1208.eval x) (bn450.eval x) (bn508.eval x) (s0_n1738.eval x) (s0_n1861.eval x) (s0_p787 x) (s0_p919 x)
def s0_n1863 : Tree Nat := .node 0 s0_n1695 s0_n1442
theorem s0_p921 (x : Nat → Bool) : add (s0_n1292.eval x) (bn440.eval x) = (s0_n1863.eval x) := merge add true true true (x 0) (bn103.eval x) (s0_n1106.eval x) (bn103.eval x) (bn20.eval x) (s0_n1695.eval x) (s0_n1442.eval x) (s0_p731 x) (s0_p395 x)
def s0_n1864 : Tree Nat := .node 1 s0_n1863 s0_n1492
theorem s0_p922 (x : Nat → Bool) : add (s0_n1293.eval x) (bn510.eval x) = (s0_n1864.eval x) := merge add true true true (x 1) (s0_n1292.eval x) (s0_n1134.eval x) (bn440.eval x) (bn371.eval x) (s0_n1863.eval x) (s0_n1492.eval x) (s0_p921 x) (s0_p480 x)
def s0_n1865 : Tree Nat := .node 0 s0_n1114 s0_n1698
theorem s0_p923 (x : Nat → Bool) : add (s0_n1213.eval x) (bn248.eval x) = (s0_n1865.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1212.eval x) (bn0.eval x) (bn106.eval x) (s0_n1114.eval x) (s0_n1698.eval x) (s0_p367 x) (s0_p734 x)
def s0_n1866 : Tree Nat := .node 1 s0_n1470 s0_n1865
theorem s0_p924 (x : Nat → Bool) : add (s0_n1294.eval x) (bn511.eval x) = (s0_n1866.eval x) := merge add true true true (x 1) (s0_n1134.eval x) (s0_n1213.eval x) (bn351.eval x) (bn248.eval x) (s0_n1470.eval x) (s0_n1865.eval x) (s0_p399 x) (s0_p923 x)
def s0_n1867 : Tree Nat := .node 2 s0_n1864 s0_n1866
theorem s0_p925 (x : Nat → Bool) : add (s0_n1295.eval x) (bn512.eval x) = (s0_n1867.eval x) := merge add true true true (x 2) (s0_n1293.eval x) (s0_n1294.eval x) (bn510.eval x) (bn511.eval x) (s0_n1864.eval x) (s0_n1866.eval x) (s0_p922 x) (s0_p924 x)
def s0_n1868 : Tree Nat := .node 3 s0_n1756 s0_n1867
theorem s0_p926 (x : Nat → Bool) : add (s0_n1296.eval x) (bn513.eval x) = (s0_n1868.eval x) := merge add true true true (x 3) (s0_n1166.eval x) (s0_n1295.eval x) (bn400.eval x) (bn512.eval x) (s0_n1756.eval x) (s0_n1867.eval x) (s0_p808 x) (s0_p925 x)
def s0_n1869 : Tree Nat := .node 4 s0_n1868 s0_n1582
theorem s0_p927 (x : Nat → Bool) : add (s0_n1297.eval x) (bn514.eval x) = (s0_n1869.eval x) := merge add true true true (x 4) (s0_n1296.eval x) (s0_n1147.eval x) (bn513.eval x) (bn400.eval x) (s0_n1868.eval x) (s0_n1582.eval x) (s0_p926 x) (s0_p570 x)
def s0_n1870 : Tree Nat := .node 5 s0_n1750 s0_n1869
theorem s0_p928 (x : Nat → Bool) : add (s0_n1298.eval x) (bn515.eval x) = (s0_n1870.eval x) := merge add true true true (x 5) (s0_n1206.eval x) (s0_n1297.eval x) (bn396.eval x) (bn514.eval x) (s0_n1750.eval x) (s0_n1869.eval x) (s0_p802 x) (s0_p927 x)
def s0_n1871 : Tree Nat := .node 1 s0_n1604 s0_n1771
theorem s0_p929 (x : Nat → Bool) : add (s0_n1299.eval x) (bn408.eval x) = (s0_n1871.eval x) := merge add true true true (x 1) (s0_n1134.eval x) (s0_n1239.eval x) (bn406.eval x) (bn407.eval x) (s0_n1604.eval x) (s0_n1771.eval x) (s0_p608 x) (s0_p826 x)
def s0_n1872 : Tree Nat := .node 2 s0_n1603 s0_n1871
theorem s0_p930 (x : Nat → Bool) : add (s0_n1300.eval x) (bn410.eval x) = (s0_n1872.eval x) := merge add true true true (x 2) (s0_n1168.eval x) (s0_n1299.eval x) (bn404.eval x) (bn408.eval x) (s0_n1603.eval x) (s0_n1871.eval x) (s0_p607 x) (s0_p929 x)
def s0_n1873 : Tree Nat := .node 3 s0_n1776 s0_n1872
theorem s0_p931 (x : Nat → Bool) : add (s0_n1301.eval x) (bn410.eval x) = (s0_n1873.eval x) := merge add true false true (x 3) (s0_n1231.eval x) (s0_n1300.eval x) (bn410.eval x) (bn410.eval x) (s0_n1776.eval x) (s0_n1872.eval x) (s0_p831 x) (s0_p930 x)
def s0_n1874 : Tree Nat := .node 4 s0_n1769 s0_n1873
theorem s0_p932 (x : Nat → Bool) : add (s0_n1302.eval x) (bn410.eval x) = (s0_n1874.eval x) := merge add true false true (x 4) (s0_n1223.eval x) (s0_n1301.eval x) (bn410.eval x) (bn410.eval x) (s0_n1769.eval x) (s0_n1873.eval x) (s0_p823 x) (s0_p931 x)
def s0_n1875 : Tree Nat := .node 5 s0_n1874 s0_n1783
theorem s0_p933 (x : Nat → Bool) : add (s0_n1303.eval x) (bn410.eval x) = (s0_n1875.eval x) := merge add true false true (x 5) (s0_n1302.eval x) (s0_n1233.eval x) (bn410.eval x) (bn410.eval x) (s0_n1874.eval x) (s0_n1783.eval x) (s0_p932 x) (s0_p838 x)
def s0_n1876 : Tree Nat := .node 6 s0_n1870 s0_n1875
theorem s0_p934 (x : Nat → Bool) : add (s0_n1304.eval x) (bn516.eval x) = (s0_n1876.eval x) := merge add true true true (x 6) (s0_n1298.eval x) (s0_n1303.eval x) (bn515.eval x) (bn410.eval x) (s0_n1870.eval x) (s0_n1875.eval x) (s0_p928 x) (s0_p933 x)
def s0_n1877 : Tree Nat := .node 7 s0_n1862 s0_n1876
theorem s0_p935 (x : Nat → Bool) : add (s0_n1305.eval x) (bn517.eval x) = (s0_n1877.eval x) := merge add true true true (x 7) (s0_n1209.eval x) (s0_n1304.eval x) (bn509.eval x) (bn516.eval x) (s0_n1862.eval x) (s0_n1876.eval x) (s0_p920 x) (s0_p934 x)
def s0_n1878 : Tree Nat := .node 8 s0_n1851 s0_n1877
theorem s0_p936 (x : Nat → Bool) : add (s0_n1306.eval x) (bn518.eval x) = (s0_n1878.eval x) := merge add true true true (x 8) (s0_n1291.eval x) (s0_n1305.eval x) (bn499.eval x) (bn517.eval x) (s0_n1851.eval x) (s0_n1877.eval x) (s0_p909 x) (s0_p935 x)
def s0_n1879 : Tree Nat := .node 9 s0_n1839 s0_n1878
theorem s0_p937 (x : Nat → Bool) : add (s0_n1307.eval x) (bn519.eval x) = (s0_n1879.eval x) := merge add true true true (x 9) (s0_n1287.eval x) (s0_n1306.eval x) (bn494.eval x) (bn518.eval x) (s0_n1839.eval x) (s0_n1878.eval x) (s0_p897 x) (s0_p936 x)
def s0_n1880 : Tree Nat := .node 10 s0_n1788 s0_n1879
theorem s0_p938 (x : Nat → Bool) : add (s0_n1308.eval x) (bn520.eval x) = (s0_n1880.eval x) := merge add true true true (x 10) (s0_n1248.eval x) (s0_n1307.eval x) (bn456.eval x) (bn519.eval x) (s0_n1788.eval x) (s0_n1879.eval x) (s0_p843 x) (s0_p937 x)
def s0_n1881 : Tree Nat := .node 4 s0_n1103 s0_n1651
theorem s0_p939 (x : Nat → Bool) : add (s0_n1139.eval x) (bn457.eval x) = (s0_n1881.eval x) := merge add true true true (x 4) (s0_n1103.eval x) (s0_n1138.eval x) (bn0.eval x) (bn423.eval x) (s0_n1103.eval x) (s0_n1651.eval x) (s0_p0 x) (s0_p667 x)
theorem s0_p940 (x : Nat → Bool) : add (bn1.eval x) (bn0.eval x) = (bn1.eval x) := rfl
theorem s0_p941 (x : Nat → Bool) : add (s0_n1104.eval x) (bn24.eval x) = (s0_n1124.eval x) := rfl
def s0_n1882 : Tree Nat := .node 0 bn1 s0_n1124
theorem s0_p942 (x : Nat → Bool) : add (s0_n1142.eval x) (bn337.eval x) = (s0_n1882.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1104.eval x) (bn0.eval x) (bn24.eval x) (bn1.eval x) (s0_n1124.eval x) (s0_p940 x) (s0_p941 x)
def s0_n1883 : Tree Nat := .node 1 s0_n1882 s0_n1444
theorem s0_p943 (x : Nat → Bool) : add (s0_n1143.eval x) (bn337.eval x) = (s0_n1883.eval x) := merge add true false true (x 1) (s0_n1142.eval x) (s0_n1108.eval x) (bn337.eval x) (bn337.eval x) (s0_n1882.eval x) (s0_n1444.eval x) (s0_p942 x) (s0_p358 x)
theorem s0_p944 (x : Nat → Bool) : add (s0_n1106.eval x) (bn24.eval x) = (s0_n1095.eval x) := rfl
def s0_n1884 : Tree Nat := .node 0 s0_n1095 s0_n1104
theorem s0_p945 (x : Nat → Bool) : add (s0_n1108.eval x) (bn388.eval x) = (s0_n1884.eval x) := merge add true true true (x 0) (s0_n1106.eval x) (s0_n1107.eval x) (bn24.eval x) (bn50.eval x) (s0_n1095.eval x) (s0_n1104.eval x) (s0_p944 x) (s0_p361 x)
def s0_n1885 : Tree Nat := .node 1 s0_n1884 s0_n1554
theorem s0_p946 (x : Nat → Bool) : add (s0_n1112.eval x) (bn388.eval x) = (s0_n1885.eval x) := merge add true false true (x 1) (s0_n1108.eval x) (s0_n1111.eval x) (bn388.eval x) (bn388.eval x) (s0_n1884.eval x) (s0_n1554.eval x) (s0_p945 x) (s0_p531 x)
def s0_n1886 : Tree Nat := .node 2 s0_n1883 s0_n1885
theorem s0_p947 (x : Nat → Bool) : add (s0_n1144.eval x) (bn521.eval x) = (s0_n1886.eval x) := merge add true true true (x 2) (s0_n1143.eval x) (s0_n1112.eval x) (bn337.eval x) (bn388.eval x) (s0_n1883.eval x) (s0_n1885.eval x) (s0_p943 x) (s0_p946 x)
def s0_n1887 : Tree Nat := .node 1 s0_n1882 s0_n1453
theorem s0_p948 (x : Nat → Bool) : add (s0_n1145.eval x) (bn337.eval x) = (s0_n1887.eval x) := merge add true false true (x 1) (s0_n1142.eval x) (s0_n1116.eval x) (bn337.eval x) (bn337.eval x) (s0_n1882.eval x) (s0_n1453.eval x) (s0_p942 x) (s0_p369 x)
def s0_n1888 : Tree Nat := .node 0 s0_n1446 s0_n1127
theorem s0_p949 (x : Nat → Bool) : add (s0_n1116.eval x) (bn388.eval x) = (s0_n1888.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1115.eval x) (bn24.eval x) (bn50.eval x) (s0_n1446.eval x) (s0_n1127.eval x) (s0_p657 x) (s0_p372 x)
def s0_n1889 : Tree Nat := .node 1 s0_n1888 s0_n1558
theorem s0_p950 (x : Nat → Bool) : add (s0_n1119.eval x) (bn388.eval x) = (s0_n1889.eval x) := merge add true false true (x 1) (s0_n1116.eval x) (s0_n1118.eval x) (bn388.eval x) (bn388.eval x) (s0_n1888.eval x) (s0_n1558.eval x) (s0_p949 x) (s0_p537 x)
def s0_n1890 : Tree Nat := .node 2 s0_n1887 s0_n1889
theorem s0_p951 (x : Nat → Bool) : add (s0_n1146.eval x) (bn521.eval x) = (s0_n1890.eval x) := merge add true true true (x 2) (s0_n1145.eval x) (s0_n1119.eval x) (bn337.eval x) (bn388.eval x) (s0_n1887.eval x) (s0_n1889.eval x) (s0_p948 x) (s0_p950 x)
def s0_n1891 : Tree Nat := .node 3 s0_n1886 s0_n1890
theorem s0_p952 (x : Nat → Bool) : add (s0_n1147.eval x) (bn521.eval x) = (s0_n1891.eval x) := merge add true false true (x 3) (s0_n1144.eval x) (s0_n1146.eval x) (bn521.eval x) (bn521.eval x) (s0_n1886.eval x) (s0_n1890.eval x) (s0_p947 x) (s0_p951 x)
def s0_n1892 : Tree Nat := .node 4 s0_n1651 s0_n1891
theorem s0_p953 (x : Nat → Bool) : add (s0_n1148.eval x) (bn522.eval x) = (s0_n1892.eval x) := merge add true true true (x 4) (s0_n1138.eval x) (s0_n1147.eval x) (bn423.eval x) (bn521.eval x) (s0_n1651.eval x) (s0_n1891.eval x) (s0_p667 x) (s0_p952 x)
def s0_n1893 : Tree Nat := .node 5 s0_n1881 s0_n1892
theorem s0_p954 (x : Nat → Bool) : add (s0_n1149.eval x) (bn523.eval x) = (s0_n1893.eval x) := merge add true true true (x 5) (s0_n1139.eval x) (s0_n1148.eval x) (bn457.eval x) (bn522.eval x) (s0_n1881.eval x) (s0_n1892.eval x) (s0_p939 x) (s0_p953 x)
def s0_n1894 : Tree Nat := .node 4 s0_n1693 s0_n1704
theorem s0_p955 (x : Nat → Bool) : add (s0_n1309.eval x) (bn524.eval x) = (s0_n1894.eval x) := merge add true true true (x 4) (s0_n1205.eval x) (s0_n1216.eval x) (bn354.eval x) (bn445.eval x) (s0_n1693.eval x) (s0_n1704.eval x) (s0_p729 x) (s0_p742 x)
theorem s0_p956 (x : Nat → Bool) : add (bn1.eval x) (bn117.eval x) = (s0_n1172.eval x) := rfl
def s0_n1895 : Tree Nat := .node 0 s0_n1172 s0_n1114
theorem s0_p957 (x : Nat → Bool) : add (s0_n1142.eval x) (bn525.eval x) = (s0_n1895.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1104.eval x) (bn117.eval x) (bn21.eval x) (s0_n1172.eval x) (s0_n1114.eval x) (s0_p956 x) (s0_p404 x)
def s0_n1896 : Tree Nat := .node 1 s0_n1895 s0_n1476
theorem s0_p958 (x : Nat → Bool) : add (s0_n1143.eval x) (bn526.eval x) = (s0_n1896.eval x) := merge add true true true (x 1) (s0_n1142.eval x) (s0_n1108.eval x) (bn525.eval x) (bn349.eval x) (s0_n1895.eval x) (s0_n1476.eval x) (s0_p957 x) (s0_p408 x)
def s0_n1897 : Tree Nat := .node 2 s0_n1896 s0_n1479
theorem s0_p959 (x : Nat → Bool) : add (s0_n1144.eval x) (bn527.eval x) = (s0_n1897.eval x) := merge add true true true (x 2) (s0_n1143.eval x) (s0_n1112.eval x) (bn526.eval x) (bn359.eval x) (s0_n1896.eval x) (s0_n1479.eval x) (s0_p958 x) (s0_p414 x)
def s0_n1898 : Tree Nat := .node 1 s0_n1895 s0_n1481
theorem s0_p960 (x : Nat → Bool) : add (s0_n1145.eval x) (bn526.eval x) = (s0_n1898.eval x) := merge add true true true (x 1) (s0_n1142.eval x) (s0_n1116.eval x) (bn525.eval x) (bn349.eval x) (s0_n1895.eval x) (s0_n1481.eval x) (s0_p957 x) (s0_p418 x)
def s0_n1899 : Tree Nat := .node 2 s0_n1898 s0_n1484
theorem s0_p961 (x : Nat → Bool) : add (s0_n1146.eval x) (bn527.eval x) = (s0_n1899.eval x) := merge add true true true (x 2) (s0_n1145.eval x) (s0_n1119.eval x) (bn526.eval x) (bn359.eval x) (s0_n1898.eval x) (s0_n1484.eval x) (s0_p960 x) (s0_p423 x)
def s0_n1900 : Tree Nat := .node 3 s0_n1897 s0_n1899
theorem s0_p962 (x : Nat → Bool) : add (s0_n1147.eval x) (bn527.eval x) = (s0_n1900.eval x) := merge add true false true (x 3) (s0_n1144.eval x) (s0_n1146.eval x) (bn527.eval x) (bn527.eval x) (s0_n1897.eval x) (s0_n1899.eval x) (s0_p959 x) (s0_p961 x)
def s0_n1901 : Tree Nat := .node 4 s0_n1680 s0_n1900
theorem s0_p963 (x : Nat → Bool) : add (s0_n1310.eval x) (bn528.eval x) = (s0_n1901.eval x) := merge add true true true (x 4) (s0_n1177.eval x) (s0_n1147.eval x) (bn360.eval x) (bn527.eval x) (s0_n1680.eval x) (s0_n1900.eval x) (s0_p716 x) (s0_p962 x)
def s0_n1902 : Tree Nat := .node 5 s0_n1894 s0_n1901
theorem s0_p964 (x : Nat → Bool) : add (s0_n1311.eval x) (bn529.eval x) = (s0_n1902.eval x) := merge add true true true (x 5) (s0_n1309.eval x) (s0_n1310.eval x) (bn524.eval x) (bn528.eval x) (s0_n1894.eval x) (s0_n1901.eval x) (s0_p955 x) (s0_p963 x)
def s0_n1903 : Tree Nat := .node 6 s0_n1893 s0_n1902
theorem s0_p965 (x : Nat → Bool) : add (s0_n1312.eval x) (bn530.eval x) = (s0_n1903.eval x) := merge add true true true (x 6) (s0_n1149.eval x) (s0_n1311.eval x) (bn523.eval x) (bn529.eval x) (s0_n1893.eval x) (s0_n1902.eval x) (s0_p954 x) (s0_p964 x)
def s0_n1904 : Tree Nat := .node 1 s0_n1646 s0_n1463
theorem s0_p966 (x : Nat → Bool) : add (s0_n1129.eval x) (bn357.eval x) = (s0_n1904.eval x) := merge add true true true (x 1) (s0_n1125.eval x) (s0_n1128.eval x) (bn356.eval x) (bn349.eval x) (s0_n1646.eval x) (s0_n1463.eval x) (s0_p704 x) (s0_p385 x)
theorem s0_p967 (x : Nat → Bool) : add (s0_n1128.eval x) (bn358.eval x) = (s0_n1660.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn21.eval x) (bn24.eval x) (s0_n1095.eval x) (s0_n1442.eval x) (s0_p712 x) (s0_p388 x)
theorem s0_p968 (x : Nat → Bool) : add (s0_n1131.eval x) (bn359.eval x) = (s0_n1668.eval x) := merge add true true true (x 1) (s0_n1128.eval x) (s0_n1130.eval x) (bn358.eval x) (bn352.eval x) (s0_n1660.eval x) (s0_n1466.eval x) (s0_p967 x) (s0_p392 x)
def s0_n1905 : Tree Nat := .node 2 s0_n1904 s0_n1668
theorem s0_p969 (x : Nat → Bool) : add (s0_n1132.eval x) (bn360.eval x) = (s0_n1905.eval x) := merge add true true true (x 2) (s0_n1129.eval x) (s0_n1131.eval x) (bn357.eval x) (bn359.eval x) (s0_n1904.eval x) (s0_n1668.eval x) (s0_p966 x) (s0_p968 x)
def s0_n1906 : Tree Nat := .node 3 s0_n1905 s0_n1679
theorem s0_p970 (x : Nat → Bool) : add (s0_n1138.eval x) (bn360.eval x) = (s0_n1906.eval x) := merge add true false true (x 3) (s0_n1132.eval x) (s0_n1137.eval x) (bn360.eval x) (bn360.eval x) (s0_n1905.eval x) (s0_n1679.eval x) (s0_p969 x) (s0_p715 x)
def s0_n1907 : Tree Nat := .node 4 s0_n1103 s0_n1906
theorem s0_p971 (x : Nat → Bool) : add (s0_n1139.eval x) (bn361.eval x) = (s0_n1907.eval x) := merge add true true true (x 4) (s0_n1103.eval x) (s0_n1138.eval x) (bn0.eval x) (bn360.eval x) (s0_n1103.eval x) (s0_n1906.eval x) (s0_p0 x) (s0_p970 x)
def s0_n1908 : Tree Nat := .node 2 s0_n1896 s0_n1682
theorem s0_p972 (x : Nat → Bool) : add (s0_n1144.eval x) (bn531.eval x) = (s0_n1908.eval x) := merge add true true true (x 2) (s0_n1143.eval x) (s0_n1112.eval x) (bn526.eval x) (bn431.eval x) (s0_n1896.eval x) (s0_n1682.eval x) (s0_p958 x) (s0_p718 x)
def s0_n1909 : Tree Nat := .node 2 s0_n1898 s0_n1685
theorem s0_p973 (x : Nat → Bool) : add (s0_n1146.eval x) (bn532.eval x) = (s0_n1909.eval x) := merge add true true true (x 2) (s0_n1145.eval x) (s0_n1119.eval x) (bn526.eval x) (bn434.eval x) (s0_n1898.eval x) (s0_n1685.eval x) (s0_p960 x) (s0_p721 x)
def s0_n1910 : Tree Nat := .node 3 s0_n1908 s0_n1909
theorem s0_p974 (x : Nat → Bool) : add (s0_n1147.eval x) (bn533.eval x) = (s0_n1910.eval x) := merge add true true true (x 3) (s0_n1144.eval x) (s0_n1146.eval x) (bn531.eval x) (bn532.eval x) (s0_n1908.eval x) (s0_n1909.eval x) (s0_p972 x) (s0_p973 x)
def s0_n1911 : Tree Nat := .node 4 s0_n1906 s0_n1910
theorem s0_p975 (x : Nat → Bool) : add (s0_n1148.eval x) (bn534.eval x) = (s0_n1911.eval x) := merge add true true true (x 4) (s0_n1138.eval x) (s0_n1147.eval x) (bn360.eval x) (bn533.eval x) (s0_n1906.eval x) (s0_n1910.eval x) (s0_p970 x) (s0_p974 x)
def s0_n1912 : Tree Nat := .node 5 s0_n1907 s0_n1911
theorem s0_p976 (x : Nat → Bool) : add (s0_n1149.eval x) (bn535.eval x) = (s0_n1912.eval x) := merge add true true true (x 5) (s0_n1139.eval x) (s0_n1148.eval x) (bn361.eval x) (bn534.eval x) (s0_n1907.eval x) (s0_n1911.eval x) (s0_p971 x) (s0_p975 x)
def s0_n1913 : Tree Nat := .node 3 s0_n1798 s0_n1510
theorem s0_p977 (x : Nat → Bool) : add (s0_n1205.eval x) (bn374.eval x) = (s0_n1913.eval x) := merge add true false true (x 3) (s0_n1204.eval x) (s0_n1162.eval x) (bn374.eval x) (bn374.eval x) (s0_n1798.eval x) (s0_n1510.eval x) (s0_p855 x) (s0_p461 x)
def s0_n1914 : Tree Nat := .node 4 s0_n1913 s0_n1523
theorem s0_p978 (x : Nat → Bool) : add (s0_n1313.eval x) (bn376.eval x) = (s0_n1914.eval x) := merge add true true true (x 4) (s0_n1205.eval x) (s0_n1170.eval x) (bn374.eval x) (bn375.eval x) (s0_n1913.eval x) (s0_n1523.eval x) (s0_p977 x) (s0_p483 x)
def s0_n1915 : Tree Nat := .node 2 s0_n1526 s0_n1717
theorem s0_p979 (x : Nat → Bool) : add (s0_n1314.eval x) (bn374.eval x) = (s0_n1915.eval x) := merge add true true true (x 2) (s0_n1174.eval x) (s0_n1227.eval x) (bn370.eval x) (bn373.eval x) (s0_n1526.eval x) (s0_n1717.eval x) (s0_p488 x) (s0_p760 x)
def s0_n1916 : Tree Nat := .node 3 s0_n1915 s0_n1532
theorem s0_p980 (x : Nat → Bool) : add (s0_n1315.eval x) (bn374.eval x) = (s0_n1916.eval x) := merge add true false true (x 3) (s0_n1314.eval x) (s0_n1137.eval x) (bn374.eval x) (bn374.eval x) (s0_n1915.eval x) (s0_n1532.eval x) (s0_p979 x) (s0_p495 x)
def s0_n1917 : Tree Nat := .node 4 s0_n1916 s0_n1725
theorem s0_p981 (x : Nat → Bool) : add (s0_n1316.eval x) (bn376.eval x) = (s0_n1917.eval x) := merge add true true true (x 4) (s0_n1315.eval x) (s0_n1147.eval x) (bn374.eval x) (bn375.eval x) (s0_n1916.eval x) (s0_n1725.eval x) (s0_p980 x) (s0_p768 x)
def s0_n1918 : Tree Nat := .node 5 s0_n1914 s0_n1917
theorem s0_p982 (x : Nat → Bool) : add (s0_n1317.eval x) (bn376.eval x) = (s0_n1918.eval x) := merge add true false true (x 5) (s0_n1313.eval x) (s0_n1316.eval x) (bn376.eval x) (bn376.eval x) (s0_n1914.eval x) (s0_n1917.eval x) (s0_p978 x) (s0_p981 x)
def s0_n1919 : Tree Nat := .node 6 s0_n1912 s0_n1918
theorem s0_p983 (x : Nat → Bool) : add (s0_n1318.eval x) (bn536.eval x) = (s0_n1919.eval x) := merge add true true true (x 6) (s0_n1149.eval x) (s0_n1317.eval x) (bn535.eval x) (bn376.eval x) (s0_n1912.eval x) (s0_n1918.eval x) (s0_p976 x) (s0_p982 x)
def s0_n1920 : Tree Nat := .node 7 s0_n1903 s0_n1919
theorem s0_p984 (x : Nat → Bool) : add (s0_n1319.eval x) (bn537.eval x) = (s0_n1920.eval x) := merge add true true true (x 7) (s0_n1312.eval x) (s0_n1318.eval x) (bn530.eval x) (bn536.eval x) (s0_n1903.eval x) (s0_n1919.eval x) (s0_p965 x) (s0_p983 x)
def s0_n1921 : Tree Nat := .node 4 s0_n1103 s0_n1736
theorem s0_p985 (x : Nat → Bool) : add (s0_n1139.eval x) (bn391.eval x) = (s0_n1921.eval x) := merge add true true true (x 4) (s0_n1103.eval x) (s0_n1138.eval x) (bn0.eval x) (bn390.eval x) (s0_n1103.eval x) (s0_n1736.eval x) (s0_p0 x) (s0_p785 x)
theorem s0_p986 (x : Nat → Bool) : add (s0_n1249.eval x) (bn0.eval x) = (s0_n1249.eval x) := rfl
def s0_n1922 : Tree Nat := .node 0 s0_n1249 s0_n1442
theorem s0_p987 (x : Nat → Bool) : add (s0_n1250.eval x) (bn337.eval x) = (s0_n1922.eval x) := merge add true true true (x 0) (s0_n1249.eval x) (s0_n1127.eval x) (bn0.eval x) (bn24.eval x) (s0_n1249.eval x) (s0_n1442.eval x) (s0_p986 x) (s0_p388 x)
def s0_n1923 : Tree Nat := .node 1 s0_n1096 s0_n1922
theorem s0_p988 (x : Nat → Bool) : add (s0_n1320.eval x) (bn386.eval x) = (s0_n1923.eval x) := merge add true true true (x 1) (s0_n1125.eval x) (s0_n1250.eval x) (bn385.eval x) (bn337.eval x) (s0_n1096.eval x) (s0_n1922.eval x) (s0_p774 x) (s0_p987 x)
def s0_n1924 : Tree Nat := .node 2 s0_n1923 s0_n1663
theorem s0_p989 (x : Nat → Bool) : add (s0_n1321.eval x) (bn390.eval x) = (s0_n1924.eval x) := merge add true true true (x 2) (s0_n1320.eval x) (s0_n1131.eval x) (bn386.eval x) (bn389.eval x) (s0_n1923.eval x) (s0_n1663.eval x) (s0_p988 x) (s0_p778 x)
def s0_n1925 : Tree Nat := .node 3 s0_n1924 s0_n1735
theorem s0_p990 (x : Nat → Bool) : add (s0_n1322.eval x) (bn390.eval x) = (s0_n1925.eval x) := merge add true false true (x 3) (s0_n1321.eval x) (s0_n1137.eval x) (bn390.eval x) (bn390.eval x) (s0_n1924.eval x) (s0_n1735.eval x) (s0_p989 x) (s0_p784 x)
theorem s0_p991 (x : Nat → Bool) : add (s0_n1142.eval x) (bn385.eval x) = (s0_n1707.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1104.eval x) (bn0.eval x) (bn53.eval x) (bn1.eval x) (s0_n1106.eval x) (s0_p940 x) (s0_p526 x)
theorem s0_p992 (x : Nat → Bool) : add (s0_n1143.eval x) (bn386.eval x) = (s0_n1711.eval x) := merge add true true true (x 1) (s0_n1142.eval x) (s0_n1108.eval x) (bn385.eval x) (bn337.eval x) (s0_n1707.eval x) (s0_n1444.eval x) (s0_p991 x) (s0_p358 x)
def s0_n1926 : Tree Nat := .node 2 s0_n1711 s0_n1555
theorem s0_p993 (x : Nat → Bool) : add (s0_n1144.eval x) (bn390.eval x) = (s0_n1926.eval x) := merge add true true true (x 2) (s0_n1143.eval x) (s0_n1112.eval x) (bn386.eval x) (bn389.eval x) (s0_n1711.eval x) (s0_n1555.eval x) (s0_p992 x) (s0_p532 x)
def s0_n1927 : Tree Nat := .node 1 s0_n1707 s0_n1453
theorem s0_p994 (x : Nat → Bool) : add (s0_n1145.eval x) (bn386.eval x) = (s0_n1927.eval x) := merge add true true true (x 1) (s0_n1142.eval x) (s0_n1116.eval x) (bn385.eval x) (bn337.eval x) (s0_n1707.eval x) (s0_n1453.eval x) (s0_p991 x) (s0_p369 x)
def s0_n1928 : Tree Nat := .node 2 s0_n1927 s0_n1559
theorem s0_p995 (x : Nat → Bool) : add (s0_n1146.eval x) (bn390.eval x) = (s0_n1928.eval x) := merge add true true true (x 2) (s0_n1145.eval x) (s0_n1119.eval x) (bn386.eval x) (bn389.eval x) (s0_n1927.eval x) (s0_n1559.eval x) (s0_p994 x) (s0_p538 x)
def s0_n1929 : Tree Nat := .node 3 s0_n1926 s0_n1928
theorem s0_p996 (x : Nat → Bool) : add (s0_n1147.eval x) (bn390.eval x) = (s0_n1929.eval x) := merge add true false true (x 3) (s0_n1144.eval x) (s0_n1146.eval x) (bn390.eval x) (bn390.eval x) (s0_n1926.eval x) (s0_n1928.eval x) (s0_p993 x) (s0_p995 x)
def s0_n1930 : Tree Nat := .node 4 s0_n1925 s0_n1929
theorem s0_p997 (x : Nat → Bool) : add (s0_n1323.eval x) (bn390.eval x) = (s0_n1930.eval x) := merge add true false true (x 4) (s0_n1322.eval x) (s0_n1147.eval x) (bn390.eval x) (bn390.eval x) (s0_n1925.eval x) (s0_n1929.eval x) (s0_p990 x) (s0_p996 x)
def s0_n1931 : Tree Nat := .node 5 s0_n1921 s0_n1930
theorem s0_p998 (x : Nat → Bool) : add (s0_n1324.eval x) (bn538.eval x) = (s0_n1931.eval x) := merge add true true true (x 5) (s0_n1139.eval x) (s0_n1323.eval x) (bn391.eval x) (bn390.eval x) (s0_n1921.eval x) (s0_n1930.eval x) (s0_p985 x) (s0_p997 x)
def s0_n1932 : Tree Nat := .node 4 s0_n1745 s0_n1759
theorem s0_p999 (x : Nat → Bool) : add (s0_n1313.eval x) (bn401.eval x) = (s0_n1932.eval x) := merge add true true true (x 4) (s0_n1205.eval x) (s0_n1170.eval x) (bn396.eval x) (bn400.eval x) (s0_n1745.eval x) (s0_n1759.eval x) (s0_p797 x) (s0_p811 x)
def s0_n1933 : Tree Nat := .node 4 s0_n1749 s0_n1582
theorem s0_p1000 (x : Nat → Bool) : add (s0_n1310.eval x) (bn401.eval x) = (s0_n1933.eval x) := merge add true true true (x 4) (s0_n1177.eval x) (s0_n1147.eval x) (bn396.eval x) (bn400.eval x) (s0_n1749.eval x) (s0_n1582.eval x) (s0_p801 x) (s0_p570 x)
def s0_n1934 : Tree Nat := .node 5 s0_n1932 s0_n1933
theorem s0_p1001 (x : Nat → Bool) : add (s0_n1325.eval x) (bn401.eval x) = (s0_n1934.eval x) := merge add true false true (x 5) (s0_n1313.eval x) (s0_n1310.eval x) (bn401.eval x) (bn401.eval x) (s0_n1932.eval x) (s0_n1933.eval x) (s0_p999 x) (s0_p1000 x)
def s0_n1935 : Tree Nat := .node 6 s0_n1931 s0_n1934
theorem s0_p1002 (x : Nat → Bool) : add (s0_n1326.eval x) (bn539.eval x) = (s0_n1935.eval x) := merge add true true true (x 6) (s0_n1324.eval x) (s0_n1325.eval x) (bn538.eval x) (bn401.eval x) (s0_n1931.eval x) (s0_n1934.eval x) (s0_p998 x) (s0_p1001 x)
def s0_n1936 : Tree Nat := .node 3 s0_n1826 s0_n1594
theorem s0_p1003 (x : Nat → Bool) : add (s0_n1205.eval x) (bn409.eval x) = (s0_n1936.eval x) := merge add true false true (x 3) (s0_n1204.eval x) (s0_n1162.eval x) (bn409.eval x) (bn409.eval x) (s0_n1826.eval x) (s0_n1594.eval x) (s0_p884 x) (s0_p592 x)
def s0_n1937 : Tree Nat := .node 4 s0_n1936 s0_n1607
theorem s0_p1004 (x : Nat → Bool) : add (s0_n1313.eval x) (bn411.eval x) = (s0_n1937.eval x) := merge add true true true (x 4) (s0_n1205.eval x) (s0_n1170.eval x) (bn409.eval x) (bn410.eval x) (s0_n1936.eval x) (s0_n1607.eval x) (s0_p1003 x) (s0_p611 x)
def s0_n1938 : Tree Nat := .node 2 s0_n1611 s0_n1772
theorem s0_p1005 (x : Nat → Bool) : add (s0_n1327.eval x) (bn409.eval x) = (s0_n1938.eval x) := merge add true true true (x 2) (s0_n1174.eval x) (s0_n1240.eval x) (bn405.eval x) (bn408.eval x) (s0_n1611.eval x) (s0_n1772.eval x) (s0_p615 x) (s0_p827 x)
def s0_n1939 : Tree Nat := .node 3 s0_n1938 s0_n1617
theorem s0_p1006 (x : Nat → Bool) : add (s0_n1328.eval x) (bn409.eval x) = (s0_n1939.eval x) := merge add true false true (x 3) (s0_n1327.eval x) (s0_n1137.eval x) (bn409.eval x) (bn409.eval x) (s0_n1938.eval x) (s0_n1617.eval x) (s0_p1005 x) (s0_p622 x)
def s0_n1940 : Tree Nat := .node 4 s0_n1939 s0_n1782
theorem s0_p1007 (x : Nat → Bool) : add (s0_n1329.eval x) (bn411.eval x) = (s0_n1940.eval x) := merge add true true true (x 4) (s0_n1328.eval x) (s0_n1147.eval x) (bn409.eval x) (bn410.eval x) (s0_n1939.eval x) (s0_n1782.eval x) (s0_p1006 x) (s0_p837 x)
def s0_n1941 : Tree Nat := .node 5 s0_n1937 s0_n1940
theorem s0_p1008 (x : Nat → Bool) : add (s0_n1330.eval x) (bn411.eval x) = (s0_n1941.eval x) := merge add true false true (x 5) (s0_n1313.eval x) (s0_n1329.eval x) (bn411.eval x) (bn411.eval x) (s0_n1937.eval x) (s0_n1940.eval x) (s0_p1004 x) (s0_p1007 x)
def s0_n1942 : Tree Nat := .node 6 s0_n1584 s0_n1941
theorem s0_p1009 (x : Nat → Bool) : add (s0_n1331.eval x) (bn540.eval x) = (s0_n1942.eval x) := merge add true true true (x 6) (s0_n1149.eval x) (s0_n1330.eval x) (bn402.eval x) (bn411.eval x) (s0_n1584.eval x) (s0_n1941.eval x) (s0_p572 x) (s0_p1008 x)
def s0_n1943 : Tree Nat := .node 7 s0_n1935 s0_n1942
theorem s0_p1010 (x : Nat → Bool) : add (s0_n1332.eval x) (bn541.eval x) = (s0_n1943.eval x) := merge add true true true (x 7) (s0_n1326.eval x) (s0_n1331.eval x) (bn539.eval x) (bn540.eval x) (s0_n1935.eval x) (s0_n1942.eval x) (s0_p1002 x) (s0_p1009 x)
def s0_n1944 : Tree Nat := .node 8 s0_n1920 s0_n1943
theorem s0_p1011 (x : Nat → Bool) : add (s0_n1333.eval x) (bn542.eval x) = (s0_n1944.eval x) := merge add true true true (x 8) (s0_n1319.eval x) (s0_n1332.eval x) (bn537.eval x) (bn541.eval x) (s0_n1920.eval x) (s0_n1943.eval x) (s0_p984 x) (s0_p1010 x)
def s0_n1945 : Tree Nat := .node 0 bn0 s0_n1150
theorem s0_p1012 (x : Nat → Bool) : add (s0_n1096.eval x) (bn336.eval x) = (s0_n1945.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn0.eval x) (bn45.eval x) (bn0.eval x) (s0_n1150.eval x) (s0_p1 x) (s0_p55 x)
theorem s0_p1013 (x : Nat → Bool) : add (s0_n1150.eval x) (bn0.eval x) = (s0_n1150.eval x) := rfl
theorem s0_p1014 (x : Nat → Bool) : add (s0_n1153.eval x) (bn48.eval x) = (s0_n1126.eval x) := rfl
def s0_n1946 : Tree Nat := .node 0 s0_n1150 s0_n1126
theorem s0_p1015 (x : Nat → Bool) : add (s0_n1154.eval x) (bn543.eval x) = (s0_n1946.eval x) := merge add true true true (x 0) (s0_n1150.eval x) (s0_n1153.eval x) (bn0.eval x) (bn48.eval x) (s0_n1150.eval x) (s0_n1126.eval x) (s0_p1013 x) (s0_p1014 x)
def s0_n1947 : Tree Nat := .node 1 s0_n1945 s0_n1946
theorem s0_p1016 (x : Nat → Bool) : add (s0_n1334.eval x) (bn544.eval x) = (s0_n1947.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1154.eval x) (bn336.eval x) (bn543.eval x) (s0_n1945.eval x) (s0_n1946.eval x) (s0_p1012 x) (s0_p1015 x)
theorem s0_p1017 (x : Nat → Bool) : add (s0_n1150.eval x) (bn45.eval x) = (bn9.eval x) := rfl
theorem s0_p1018 (x : Nat → Bool) : add (s0_n1114.eval x) (bn50.eval x) = (s0_n1172.eval x) := rfl
def s0_n1948 : Tree Nat := .node 0 bn9 s0_n1172
theorem s0_p1019 (x : Nat → Bool) : add (s0_n1151.eval x) (bn339.eval x) = (s0_n1948.eval x) := merge add true true true (x 0) (s0_n1150.eval x) (s0_n1114.eval x) (bn45.eval x) (bn50.eval x) (bn9.eval x) (s0_n1172.eval x) (s0_p1017 x) (s0_p1018 x)
theorem s0_p1020 (x : Nat → Bool) : add (s0_n1124.eval x) (bn24.eval x) = (s0_n1172.eval x) := rfl
theorem s0_p1021 (x : Nat → Bool) : add (s0_n1155.eval x) (bn50.eval x) = (s0_n1114.eval x) := rfl
theorem s0_p1022 (x : Nat → Bool) : add (s0_n1156.eval x) (bn388.eval x) = (s0_n1895.eval x) := merge add true true true (x 0) (s0_n1124.eval x) (s0_n1155.eval x) (bn24.eval x) (bn50.eval x) (s0_n1172.eval x) (s0_n1114.eval x) (s0_p1020 x) (s0_p1021 x)
def s0_n1949 : Tree Nat := .node 1 s0_n1948 s0_n1895
theorem s0_p1023 (x : Nat → Bool) : add (s0_n1203.eval x) (bn422.eval x) = (s0_n1949.eval x) := merge add true true true (x 1) (s0_n1151.eval x) (s0_n1156.eval x) (bn339.eval x) (bn388.eval x) (s0_n1948.eval x) (s0_n1895.eval x) (s0_p1019 x) (s0_p1022 x)
def s0_n1950 : Tree Nat := .node 2 s0_n1947 s0_n1949
theorem s0_p1024 (x : Nat → Bool) : add (s0_n1335.eval x) (bn545.eval x) = (s0_n1950.eval x) := merge add true true true (x 2) (s0_n1334.eval x) (s0_n1203.eval x) (bn544.eval x) (bn422.eval x) (s0_n1947.eval x) (s0_n1949.eval x) (s0_p1016 x) (s0_p1023 x)
def s0_n1951 : Tree Nat := .node 0 bn1 s0_n1446
theorem s0_p1025 (x : Nat → Bool) : add (s0_n1159.eval x) (bn337.eval x) = (s0_n1951.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1114.eval x) (bn0.eval x) (bn24.eval x) (bn1.eval x) (s0_n1446.eval x) (s0_p940 x) (s0_p657 x)
def s0_n1952 : Tree Nat := .node 1 s0_n1945 s0_n1951
theorem s0_p1026 (x : Nat → Bool) : add (s0_n1160.eval x) (bn338.eval x) = (s0_n1952.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn336.eval x) (bn337.eval x) (s0_n1945.eval x) (s0_n1951.eval x) (s0_p1012 x) (s0_p1025 x)
theorem s0_p1027 (x : Nat → Bool) : add (bn1.eval x) (bn45.eval x) = (bn11.eval x) := rfl
def s0_n1953 : Tree Nat := .node 0 bn11 s0_n1172
theorem s0_p1028 (x : Nat → Bool) : add (s0_n1159.eval x) (bn339.eval x) = (s0_n1953.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1114.eval x) (bn45.eval x) (bn50.eval x) (bn11.eval x) (s0_n1172.eval x) (s0_p1027 x) (s0_p1018 x)
def s0_n1954 : Tree Nat := .node 1 s0_n1953 s0_n1895
theorem s0_p1029 (x : Nat → Bool) : add (s0_n1161.eval x) (bn422.eval x) = (s0_n1954.eval x) := merge add true true true (x 1) (s0_n1159.eval x) (s0_n1156.eval x) (bn339.eval x) (bn388.eval x) (s0_n1953.eval x) (s0_n1895.eval x) (s0_p1028 x) (s0_p1022 x)
def s0_n1955 : Tree Nat := .node 2 s0_n1952 s0_n1954
theorem s0_p1030 (x : Nat → Bool) : add (s0_n1162.eval x) (bn423.eval x) = (s0_n1955.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1161.eval x) (bn338.eval x) (bn422.eval x) (s0_n1952.eval x) (s0_n1954.eval x) (s0_p1026 x) (s0_p1029 x)
def s0_n1956 : Tree Nat := .node 3 s0_n1950 s0_n1955
theorem s0_p1031 (x : Nat → Bool) : add (s0_n1336.eval x) (bn546.eval x) = (s0_n1956.eval x) := merge add true true true (x 3) (s0_n1335.eval x) (s0_n1162.eval x) (bn545.eval x) (bn423.eval x) (s0_n1950.eval x) (s0_n1955.eval x) (s0_p1024 x) (s0_p1030 x)
theorem s0_p1032 (x : Nat → Bool) : add (s0_n1172.eval x) (bn0.eval x) = (s0_n1172.eval x) := rfl
def s0_n1957 : Tree Nat := .node 0 s0_n1172 s0_n1442
theorem s0_p1033 (x : Nat → Bool) : add (s0_n1173.eval x) (bn337.eval x) = (s0_n1957.eval x) := merge add true true true (x 0) (s0_n1172.eval x) (s0_n1127.eval x) (bn0.eval x) (bn24.eval x) (s0_n1172.eval x) (s0_n1442.eval x) (s0_p1032 x) (s0_p388 x)
def s0_n1958 : Tree Nat := .node 1 s0_n1640 s0_n1957
theorem s0_p1034 (x : Nat → Bool) : add (s0_n1174.eval x) (bn338.eval x) = (s0_n1958.eval x) := merge add true true true (x 1) (s0_n1125.eval x) (s0_n1173.eval x) (bn336.eval x) (bn337.eval x) (s0_n1640.eval x) (s0_n1957.eval x) (s0_p650 x) (s0_p1033 x)
theorem s0_p1035 (x : Nat → Bool) : add (s0_n1172.eval x) (bn45.eval x) = (bn1.eval x) := rfl
theorem s0_p1036 (x : Nat → Bool) : add (s0_n1173.eval x) (bn339.eval x) = (s0_n1951.eval x) := merge add true true true (x 0) (s0_n1172.eval x) (s0_n1127.eval x) (bn45.eval x) (bn50.eval x) (bn1.eval x) (s0_n1446.eval x) (s0_p1035 x) (s0_p655 x)
def s0_n1959 : Tree Nat := .node 1 s0_n1951 s0_n1447
theorem s0_p1037 (x : Nat → Bool) : add (s0_n1175.eval x) (bn422.eval x) = (s0_n1959.eval x) := merge add true true true (x 1) (s0_n1173.eval x) (s0_n1130.eval x) (bn339.eval x) (bn388.eval x) (s0_n1951.eval x) (s0_n1447.eval x) (s0_p1036 x) (s0_p658 x)
def s0_n1960 : Tree Nat := .node 2 s0_n1958 s0_n1959
theorem s0_p1038 (x : Nat → Bool) : add (s0_n1176.eval x) (bn423.eval x) = (s0_n1960.eval x) := merge add true true true (x 2) (s0_n1174.eval x) (s0_n1175.eval x) (bn338.eval x) (bn422.eval x) (s0_n1958.eval x) (s0_n1959.eval x) (s0_p1034 x) (s0_p1037 x)
def s0_n1961 : Tree Nat := .node 3 s0_n1960 s0_n1650
theorem s0_p1039 (x : Nat → Bool) : add (s0_n1177.eval x) (bn423.eval x) = (s0_n1961.eval x) := merge add true false true (x 3) (s0_n1176.eval x) (s0_n1137.eval x) (bn423.eval x) (bn423.eval x) (s0_n1960.eval x) (s0_n1650.eval x) (s0_p1038 x) (s0_p666 x)
def s0_n1962 : Tree Nat := .node 4 s0_n1956 s0_n1961
theorem s0_p1040 (x : Nat → Bool) : add (s0_n1337.eval x) (bn547.eval x) = (s0_n1962.eval x) := merge add true true true (x 4) (s0_n1336.eval x) (s0_n1177.eval x) (bn546.eval x) (bn423.eval x) (s0_n1956.eval x) (s0_n1961.eval x) (s0_p1031 x) (s0_p1039 x)
theorem s0_p1041 (x : Nat → Bool) : add (bn3.eval x) (bn0.eval x) = (bn3.eval x) := rfl
def s0_n1963 : Tree Nat := .node 0 bn3 s0_n1172
theorem s0_p1042 (x : Nat → Bool) : add (s0_n1164.eval x) (bn337.eval x) = (s0_n1963.eval x) := merge add true true true (x 0) (bn3.eval x) (s0_n1124.eval x) (bn0.eval x) (bn24.eval x) (bn3.eval x) (s0_n1172.eval x) (s0_p1041 x) (s0_p1020 x)
def s0_n1964 : Tree Nat := .node 1 s0_n1963 s0_n1641
theorem s0_p1043 (x : Nat → Bool) : add (s0_n1165.eval x) (bn337.eval x) = (s0_n1964.eval x) := merge add true false true (x 1) (s0_n1164.eval x) (s0_n1128.eval x) (bn337.eval x) (bn337.eval x) (s0_n1963.eval x) (s0_n1641.eval x) (s0_p1042 x) (s0_p652 x)
theorem s0_p1044 (x : Nat → Bool) : add (s0_n1126.eval x) (bn24.eval x) = (bn1.eval x) := rfl
theorem s0_p1045 (x : Nat → Bool) : add (s0_n1128.eval x) (bn388.eval x) = (s0_n1951.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn24.eval x) (bn50.eval x) (bn1.eval x) (s0_n1446.eval x) (s0_p1044 x) (s0_p655 x)
theorem s0_p1046 (x : Nat → Bool) : add (s0_n1131.eval x) (bn388.eval x) = (s0_n1959.eval x) := merge add true false true (x 1) (s0_n1128.eval x) (s0_n1130.eval x) (bn388.eval x) (bn388.eval x) (s0_n1951.eval x) (s0_n1447.eval x) (s0_p1045 x) (s0_p658 x)
def s0_n1965 : Tree Nat := .node 2 s0_n1964 s0_n1959
theorem s0_p1047 (x : Nat → Bool) : add (s0_n1166.eval x) (bn521.eval x) = (s0_n1965.eval x) := merge add true true true (x 2) (s0_n1165.eval x) (s0_n1131.eval x) (bn337.eval x) (bn388.eval x) (s0_n1964.eval x) (s0_n1959.eval x) (s0_p1043 x) (s0_p1046 x)
def s0_n1966 : Tree Nat := .node 0 bn3 s0_n1095
theorem s0_p1048 (x : Nat → Bool) : add (s0_n1167.eval x) (bn337.eval x) = (s0_n1966.eval x) := merge add true true true (x 0) (bn3.eval x) (s0_n1106.eval x) (bn0.eval x) (bn24.eval x) (bn3.eval x) (s0_n1095.eval x) (s0_p1041 x) (s0_p944 x)
def s0_n1967 : Tree Nat := .node 1 s0_n1966 s0_n1508
theorem s0_p1049 (x : Nat → Bool) : add (s0_n1168.eval x) (bn337.eval x) = (s0_n1967.eval x) := merge add true false true (x 1) (s0_n1167.eval x) (s0_n1134.eval x) (bn337.eval x) (bn337.eval x) (s0_n1966.eval x) (s0_n1508.eval x) (s0_p1048 x) (s0_p662 x)
theorem s0_p1050 (x : Nat → Bool) : add (s0_n1134.eval x) (bn388.eval x) = (s0_n1882.eval x) := merge add true true true (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn24.eval x) (bn50.eval x) (bn1.eval x) (s0_n1124.eval x) (s0_p1044 x) (s0_p60 x)
def s0_n1968 : Tree Nat := .node 1 s0_n1882 s0_n1447
theorem s0_p1051 (x : Nat → Bool) : add (s0_n1136.eval x) (bn388.eval x) = (s0_n1968.eval x) := merge add true false true (x 1) (s0_n1134.eval x) (s0_n1130.eval x) (bn388.eval x) (bn388.eval x) (s0_n1882.eval x) (s0_n1447.eval x) (s0_p1050 x) (s0_p658 x)
def s0_n1969 : Tree Nat := .node 2 s0_n1967 s0_n1968
theorem s0_p1052 (x : Nat → Bool) : add (s0_n1169.eval x) (bn521.eval x) = (s0_n1969.eval x) := merge add true true true (x 2) (s0_n1168.eval x) (s0_n1136.eval x) (bn337.eval x) (bn388.eval x) (s0_n1967.eval x) (s0_n1968.eval x) (s0_p1049 x) (s0_p1051 x)
def s0_n1970 : Tree Nat := .node 3 s0_n1965 s0_n1969
theorem s0_p1053 (x : Nat → Bool) : add (s0_n1170.eval x) (bn521.eval x) = (s0_n1970.eval x) := merge add true false true (x 3) (s0_n1166.eval x) (s0_n1169.eval x) (bn521.eval x) (bn521.eval x) (s0_n1965.eval x) (s0_n1969.eval x) (s0_p1047 x) (s0_p1052 x)
theorem s0_p1054 (x : Nat → Bool) : add (bn70.eval x) (bn0.eval x) = (bn70.eval x) := rfl
def s0_n1971 : Tree Nat := .node 0 bn70 s0_n1124
theorem s0_p1055 (x : Nat → Bool) : add (s0_n1178.eval x) (bn337.eval x) = (s0_n1971.eval x) := merge add true true true (x 0) (bn70.eval x) (s0_n1104.eval x) (bn0.eval x) (bn24.eval x) (bn70.eval x) (s0_n1124.eval x) (s0_p1054 x) (s0_p941 x)
def s0_n1972 : Tree Nat := .node 1 s0_n1971 s0_n1444
theorem s0_p1056 (x : Nat → Bool) : add (s0_n1179.eval x) (bn337.eval x) = (s0_n1972.eval x) := merge add true false true (x 1) (s0_n1178.eval x) (s0_n1108.eval x) (bn337.eval x) (bn337.eval x) (s0_n1971.eval x) (s0_n1444.eval x) (s0_p1055 x) (s0_p358 x)
def s0_n1973 : Tree Nat := .node 2 s0_n1972 s0_n1885
theorem s0_p1057 (x : Nat → Bool) : add (s0_n1180.eval x) (bn521.eval x) = (s0_n1973.eval x) := merge add true true true (x 2) (s0_n1179.eval x) (s0_n1112.eval x) (bn337.eval x) (bn388.eval x) (s0_n1972.eval x) (s0_n1885.eval x) (s0_p1056 x) (s0_p946 x)
def s0_n1974 : Tree Nat := .node 3 s0_n1973 s0_n1890
theorem s0_p1058 (x : Nat → Bool) : add (s0_n1181.eval x) (bn521.eval x) = (s0_n1974.eval x) := merge add true false true (x 3) (s0_n1180.eval x) (s0_n1146.eval x) (bn521.eval x) (bn521.eval x) (s0_n1973.eval x) (s0_n1890.eval x) (s0_p1057 x) (s0_p951 x)
def s0_n1975 : Tree Nat := .node 4 s0_n1970 s0_n1974
theorem s0_p1059 (x : Nat → Bool) : add (s0_n1338.eval x) (bn521.eval x) = (s0_n1975.eval x) := merge add true false true (x 4) (s0_n1170.eval x) (s0_n1181.eval x) (bn521.eval x) (bn521.eval x) (s0_n1970.eval x) (s0_n1974.eval x) (s0_p1053 x) (s0_p1058 x)
def s0_n1976 : Tree Nat := .node 5 s0_n1962 s0_n1975
theorem s0_p1060 (x : Nat → Bool) : add (s0_n1339.eval x) (bn548.eval x) = (s0_n1976.eval x) := merge add true true true (x 5) (s0_n1337.eval x) (s0_n1338.eval x) (bn547.eval x) (bn521.eval x) (s0_n1962.eval x) (s0_n1975.eval x) (s0_p1040 x) (s0_p1059 x)
def s0_n1977 : Tree Nat := .node 0 bn3 s0_n1126
theorem s0_p1061 (x : Nat → Bool) : add (s0_n1096.eval x) (bn364.eval x) = (s0_n1977.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn3.eval x) (bn20.eval x) (bn3.eval x) (s0_n1126.eval x) (s0_p71 x) (s0_p27 x)
theorem s0_p1062 (x : Nat → Bool) : add (bn9.eval x) (bn18.eval x) = (s0_n1172.eval x) := rfl
theorem s0_p1063 (x : Nat → Bool) : add (s0_n1219.eval x) (bn349.eval x) = (s0_n1957.eval x) := merge add true true true (x 0) (bn9.eval x) (s0_n1114.eval x) (bn18.eval x) (bn21.eval x) (s0_n1172.eval x) (s0_n1442.eval x) (s0_p1062 x) (s0_p390 x)
def s0_n1978 : Tree Nat := .node 1 s0_n1977 s0_n1957
theorem s0_p1064 (x : Nat → Bool) : add (s0_n1220.eval x) (bn365.eval x) = (s0_n1978.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1219.eval x) (bn364.eval x) (bn349.eval x) (s0_n1977.eval x) (s0_n1957.eval x) (s0_p1061 x) (s0_p1063 x)
theorem s0_p1065 (x : Nat → Bool) : add (bn9.eval x) (bn20.eval x) = (bn1.eval x) := rfl
theorem s0_p1066 (x : Nat → Bool) : add (s0_n1219.eval x) (bn351.eval x) = (s0_n1951.eval x) := merge add true true true (x 0) (bn9.eval x) (s0_n1114.eval x) (bn20.eval x) (bn24.eval x) (bn1.eval x) (s0_n1446.eval x) (s0_p1065 x) (s0_p657 x)
theorem s0_p1067 (x : Nat → Bool) : add (s0_n1221.eval x) (bn353.eval x) = (s0_n1959.eval x) := merge add true true true (x 1) (s0_n1219.eval x) (s0_n1156.eval x) (bn351.eval x) (bn352.eval x) (s0_n1951.eval x) (s0_n1447.eval x) (s0_p1066 x) (s0_p683 x)
def s0_n1979 : Tree Nat := .node 2 s0_n1978 s0_n1959
theorem s0_p1068 (x : Nat → Bool) : add (s0_n1222.eval x) (bn366.eval x) = (s0_n1979.eval x) := merge add true true true (x 2) (s0_n1220.eval x) (s0_n1221.eval x) (bn365.eval x) (bn353.eval x) (s0_n1978.eval x) (s0_n1959.eval x) (s0_p1064 x) (s0_p1067 x)
def s0_n1980 : Tree Nat := .node 1 s0_n1977 s0_n1660
theorem s0_p1069 (x : Nat → Bool) : add (s0_n1160.eval x) (bn365.eval x) = (s0_n1980.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn364.eval x) (bn349.eval x) (s0_n1977.eval x) (s0_n1660.eval x) (s0_p1061 x) (s0_p688 x)
def s0_n1981 : Tree Nat := .node 2 s0_n1980 s0_n1663
theorem s0_p1070 (x : Nat → Bool) : add (s0_n1162.eval x) (bn366.eval x) = (s0_n1981.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1161.eval x) (bn365.eval x) (bn353.eval x) (s0_n1980.eval x) (s0_n1663.eval x) (s0_p1069 x) (s0_p692 x)
def s0_n1982 : Tree Nat := .node 3 s0_n1979 s0_n1981
theorem s0_p1071 (x : Nat → Bool) : add (s0_n1223.eval x) (bn366.eval x) = (s0_n1982.eval x) := merge add true false true (x 3) (s0_n1222.eval x) (s0_n1162.eval x) (bn366.eval x) (bn366.eval x) (s0_n1979.eval x) (s0_n1981.eval x) (s0_p1068 x) (s0_p1070 x)
theorem s0_p1072 (x : Nat → Bool) : add (bn117.eval x) (bn3.eval x) = (bn9.eval x) := rfl
def s0_n1983 : Tree Nat := .node 0 bn9 s0_n1106
theorem s0_p1073 (x : Nat → Bool) : add (s0_n1224.eval x) (bn364.eval x) = (s0_n1983.eval x) := merge add true true true (x 0) (bn117.eval x) (s0_n1124.eval x) (bn3.eval x) (bn20.eval x) (bn9.eval x) (s0_n1106.eval x) (s0_p1072 x) (s0_p381 x)
def s0_n1984 : Tree Nat := .node 1 s0_n1983 s0_n1666
theorem s0_p1074 (x : Nat → Bool) : add (s0_n1225.eval x) (bn365.eval x) = (s0_n1984.eval x) := merge add true true true (x 1) (s0_n1224.eval x) (s0_n1173.eval x) (bn364.eval x) (bn349.eval x) (s0_n1983.eval x) (s0_n1666.eval x) (s0_p1073 x) (s0_p696 x)
def s0_n1985 : Tree Nat := .node 2 s0_n1984 s0_n1668
theorem s0_p1075 (x : Nat → Bool) : add (s0_n1231.eval x) (bn366.eval x) = (s0_n1985.eval x) := merge add true true true (x 2) (s0_n1225.eval x) (s0_n1175.eval x) (bn365.eval x) (bn353.eval x) (s0_n1984.eval x) (s0_n1668.eval x) (s0_p1074 x) (s0_p700 x)
def s0_n1986 : Tree Nat := .node 3 s0_n1985 s0_n1703
theorem s0_p1076 (x : Nat → Bool) : add (s0_n1232.eval x) (bn366.eval x) = (s0_n1986.eval x) := merge add true false true (x 3) (s0_n1231.eval x) (s0_n1169.eval x) (bn366.eval x) (bn366.eval x) (s0_n1985.eval x) (s0_n1703.eval x) (s0_p1075 x) (s0_p741 x)
def s0_n1987 : Tree Nat := .node 4 s0_n1982 s0_n1986
theorem s0_p1077 (x : Nat → Bool) : add (s0_n1288.eval x) (bn366.eval x) = (s0_n1987.eval x) := merge add true false true (x 4) (s0_n1223.eval x) (s0_n1232.eval x) (bn366.eval x) (bn366.eval x) (s0_n1982.eval x) (s0_n1986.eval x) (s0_p1071 x) (s0_p1076 x)
theorem s0_p1078 (x : Nat → Bool) : add (bn117.eval x) (bn117.eval x) = (bn3.eval x) := rfl
def s0_n1988 : Tree Nat := .node 0 bn3 s0_n1446
theorem s0_p1079 (x : Nat → Bool) : add (s0_n1224.eval x) (bn525.eval x) = (s0_n1988.eval x) := merge add true true true (x 0) (bn117.eval x) (s0_n1124.eval x) (bn117.eval x) (bn21.eval x) (bn3.eval x) (s0_n1446.eval x) (s0_p1078 x) (s0_p681 x)
def s0_n1989 : Tree Nat := .node 0 s0_n1446 s0_n1126
theorem s0_p1080 (x : Nat → Bool) : add (s0_n1226.eval x) (bn549.eval x) = (s0_n1989.eval x) := merge add true true true (x 0) (s0_n1172.eval x) (s0_n1153.eval x) (bn18.eval x) (bn48.eval x) (s0_n1446.eval x) (s0_n1126.eval x) (s0_p695 x) (s0_p1014 x)
def s0_n1990 : Tree Nat := .node 1 s0_n1988 s0_n1989
theorem s0_p1081 (x : Nat → Bool) : add (s0_n1340.eval x) (bn550.eval x) = (s0_n1990.eval x) := merge add true true true (x 1) (s0_n1224.eval x) (s0_n1226.eval x) (bn525.eval x) (bn549.eval x) (s0_n1988.eval x) (s0_n1989.eval x) (s0_p1079 x) (s0_p1080 x)
def s0_n1991 : Tree Nat := .node 2 s0_n1990 s0_n1674
theorem s0_p1082 (x : Nat → Bool) : add (s0_n1341.eval x) (bn551.eval x) = (s0_n1991.eval x) := merge add true true true (x 2) (s0_n1340.eval x) (s0_n1175.eval x) (bn550.eval x) (bn359.eval x) (s0_n1990.eval x) (s0_n1674.eval x) (s0_p1081 x) (s0_p708 x)
theorem s0_p1083 (x : Nat → Bool) : add (bn3.eval x) (bn117.eval x) = (bn9.eval x) := rfl
def s0_n1992 : Tree Nat := .node 0 bn9 s0_n1124
theorem s0_p1084 (x : Nat → Bool) : add (s0_n1167.eval x) (bn525.eval x) = (s0_n1992.eval x) := merge add true true true (x 0) (bn3.eval x) (s0_n1106.eval x) (bn117.eval x) (bn21.eval x) (bn9.eval x) (s0_n1124.eval x) (s0_p1083 x) (s0_p410 x)
def s0_n1993 : Tree Nat := .node 1 s0_n1992 s0_n1455
theorem s0_p1085 (x : Nat → Bool) : add (s0_n1168.eval x) (bn526.eval x) = (s0_n1993.eval x) := merge add true true true (x 1) (s0_n1167.eval x) (s0_n1134.eval x) (bn525.eval x) (bn349.eval x) (s0_n1992.eval x) (s0_n1455.eval x) (s0_p1084 x) (s0_p397 x)
def s0_n1994 : Tree Nat := .node 2 s0_n1993 s0_n1678
theorem s0_p1086 (x : Nat → Bool) : add (s0_n1169.eval x) (bn527.eval x) = (s0_n1994.eval x) := merge add true true true (x 2) (s0_n1168.eval x) (s0_n1136.eval x) (bn526.eval x) (bn359.eval x) (s0_n1993.eval x) (s0_n1678.eval x) (s0_p1085 x) (s0_p714 x)
def s0_n1995 : Tree Nat := .node 3 s0_n1991 s0_n1994
theorem s0_p1087 (x : Nat → Bool) : add (s0_n1342.eval x) (bn552.eval x) = (s0_n1995.eval x) := merge add true true true (x 3) (s0_n1341.eval x) (s0_n1169.eval x) (bn551.eval x) (bn527.eval x) (s0_n1991.eval x) (s0_n1994.eval x) (s0_p1082 x) (s0_p1086 x)
def s0_n1996 : Tree Nat := .node 4 s0_n1995 s0_n1900
theorem s0_p1088 (x : Nat → Bool) : add (s0_n1343.eval x) (bn553.eval x) = (s0_n1996.eval x) := merge add true true true (x 4) (s0_n1342.eval x) (s0_n1147.eval x) (bn552.eval x) (bn527.eval x) (s0_n1995.eval x) (s0_n1900.eval x) (s0_p1087 x) (s0_p962 x)
def s0_n1997 : Tree Nat := .node 5 s0_n1987 s0_n1996
theorem s0_p1089 (x : Nat → Bool) : add (s0_n1344.eval x) (bn554.eval x) = (s0_n1997.eval x) := merge add true true true (x 5) (s0_n1288.eval x) (s0_n1343.eval x) (bn366.eval x) (bn553.eval x) (s0_n1987.eval x) (s0_n1996.eval x) (s0_p1077 x) (s0_p1088 x)
def s0_n1998 : Tree Nat := .node 6 s0_n1976 s0_n1997
theorem s0_p1090 (x : Nat → Bool) : add (s0_n1345.eval x) (bn555.eval x) = (s0_n1998.eval x) := merge add true true true (x 6) (s0_n1339.eval x) (s0_n1344.eval x) (bn548.eval x) (bn554.eval x) (s0_n1976.eval x) (s0_n1997.eval x) (s0_p1060 x) (s0_p1089 x)
def s0_n1999 : Tree Nat := .node 0 bn0 s0_n1172
theorem s0_p1091 (x : Nat → Bool) : add (s0_n1096.eval x) (bn356.eval x) = (s0_n1999.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn0.eval x) (bn21.eval x) (bn0.eval x) (s0_n1172.eval x) (s0_p1 x) (s0_p80 x)
def s0_n2000 : Tree Nat := .node 1 s0_n1999 s0_n1641
theorem s0_p1092 (x : Nat → Bool) : add (s0_n1152.eval x) (bn357.eval x) = (s0_n2000.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1151.eval x) (bn356.eval x) (bn349.eval x) (s0_n1999.eval x) (s0_n1641.eval x) (s0_p1091 x) (s0_p677 x)
theorem s0_p1093 (x : Nat → Bool) : add (s0_n1150.eval x) (bn21.eval x) = (bn1.eval x) := rfl
theorem s0_p1094 (x : Nat → Bool) : add (s0_n1151.eval x) (bn358.eval x) = (s0_n1951.eval x) := merge add true true true (x 0) (s0_n1150.eval x) (s0_n1114.eval x) (bn21.eval x) (bn24.eval x) (bn1.eval x) (s0_n1446.eval x) (s0_p1093 x) (s0_p657 x)
theorem s0_p1095 (x : Nat → Bool) : add (s0_n1203.eval x) (bn359.eval x) = (s0_n1959.eval x) := merge add true true true (x 1) (s0_n1151.eval x) (s0_n1156.eval x) (bn358.eval x) (bn352.eval x) (s0_n1951.eval x) (s0_n1447.eval x) (s0_p1094 x) (s0_p683 x)
def s0_n2001 : Tree Nat := .node 2 s0_n2000 s0_n1959
theorem s0_p1096 (x : Nat → Bool) : add (s0_n1204.eval x) (bn360.eval x) = (s0_n2001.eval x) := merge add true true true (x 2) (s0_n1152.eval x) (s0_n1203.eval x) (bn357.eval x) (bn359.eval x) (s0_n2000.eval x) (s0_n1959.eval x) (s0_p1092 x) (s0_p1095 x)
def s0_n2002 : Tree Nat := .node 1 s0_n1999 s0_n1660
theorem s0_p1097 (x : Nat → Bool) : add (s0_n1160.eval x) (bn357.eval x) = (s0_n2002.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn356.eval x) (bn349.eval x) (s0_n1999.eval x) (s0_n1660.eval x) (s0_p1091 x) (s0_p688 x)
theorem s0_p1098 (x : Nat → Bool) : add (bn1.eval x) (bn21.eval x) = (bn9.eval x) := rfl
def s0_n2003 : Tree Nat := .node 0 bn9 s0_n1446
theorem s0_p1099 (x : Nat → Bool) : add (s0_n1159.eval x) (bn358.eval x) = (s0_n2003.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1114.eval x) (bn21.eval x) (bn24.eval x) (bn9.eval x) (s0_n1446.eval x) (s0_p1098 x) (s0_p657 x)
def s0_n2004 : Tree Nat := .node 1 s0_n2003 s0_n1447
theorem s0_p1100 (x : Nat → Bool) : add (s0_n1161.eval x) (bn359.eval x) = (s0_n2004.eval x) := merge add true true true (x 1) (s0_n1159.eval x) (s0_n1156.eval x) (bn358.eval x) (bn352.eval x) (s0_n2003.eval x) (s0_n1447.eval x) (s0_p1099 x) (s0_p683 x)
def s0_n2005 : Tree Nat := .node 2 s0_n2002 s0_n2004
theorem s0_p1101 (x : Nat → Bool) : add (s0_n1162.eval x) (bn360.eval x) = (s0_n2005.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1161.eval x) (bn357.eval x) (bn359.eval x) (s0_n2002.eval x) (s0_n2004.eval x) (s0_p1097 x) (s0_p1100 x)
def s0_n2006 : Tree Nat := .node 3 s0_n2001 s0_n2005
theorem s0_p1102 (x : Nat → Bool) : add (s0_n1205.eval x) (bn360.eval x) = (s0_n2006.eval x) := merge add true false true (x 3) (s0_n1204.eval x) (s0_n1162.eval x) (bn360.eval x) (bn360.eval x) (s0_n2001.eval x) (s0_n2005.eval x) (s0_p1096 x) (s0_p1101 x)
def s0_n2007 : Tree Nat := .node 1 s0_n1646 s0_n1989
theorem s0_p1103 (x : Nat → Bool) : add (s0_n1346.eval x) (bn556.eval x) = (s0_n2007.eval x) := merge add true true true (x 1) (s0_n1125.eval x) (s0_n1226.eval x) (bn356.eval x) (bn549.eval x) (s0_n1646.eval x) (s0_n1989.eval x) (s0_p704 x) (s0_p1080 x)
def s0_n2008 : Tree Nat := .node 2 s0_n2007 s0_n1674
theorem s0_p1104 (x : Nat → Bool) : add (s0_n1347.eval x) (bn557.eval x) = (s0_n2008.eval x) := merge add true true true (x 2) (s0_n1346.eval x) (s0_n1175.eval x) (bn556.eval x) (bn359.eval x) (s0_n2007.eval x) (s0_n1674.eval x) (s0_p1103 x) (s0_p708 x)
def s0_n2009 : Tree Nat := .node 3 s0_n2008 s0_n1679
theorem s0_p1105 (x : Nat → Bool) : add (s0_n1348.eval x) (bn558.eval x) = (s0_n2009.eval x) := merge add true true true (x 3) (s0_n1347.eval x) (s0_n1137.eval x) (bn557.eval x) (bn360.eval x) (s0_n2008.eval x) (s0_n1679.eval x) (s0_p1104 x) (s0_p715 x)
def s0_n2010 : Tree Nat := .node 4 s0_n2006 s0_n2009
theorem s0_p1106 (x : Nat → Bool) : add (s0_n1349.eval x) (bn559.eval x) = (s0_n2010.eval x) := merge add true true true (x 4) (s0_n1205.eval x) (s0_n1348.eval x) (bn360.eval x) (bn558.eval x) (s0_n2006.eval x) (s0_n2009.eval x) (s0_p1102 x) (s0_p1105 x)
theorem s0_p1107 (x : Nat → Bool) : add (s0_n1164.eval x) (bn525.eval x) = (s0_n2003.eval x) := merge add true true true (x 0) (bn3.eval x) (s0_n1124.eval x) (bn117.eval x) (bn21.eval x) (bn9.eval x) (s0_n1446.eval x) (s0_p1083 x) (s0_p681 x)
def s0_n2011 : Tree Nat := .node 1 s0_n2003 s0_n1463
theorem s0_p1108 (x : Nat → Bool) : add (s0_n1165.eval x) (bn526.eval x) = (s0_n2011.eval x) := merge add true true true (x 1) (s0_n1164.eval x) (s0_n1128.eval x) (bn525.eval x) (bn349.eval x) (s0_n2003.eval x) (s0_n1463.eval x) (s0_p1107 x) (s0_p385 x)
def s0_n2012 : Tree Nat := .node 2 s0_n2011 s0_n1668
theorem s0_p1109 (x : Nat → Bool) : add (s0_n1166.eval x) (bn527.eval x) = (s0_n2012.eval x) := merge add true true true (x 2) (s0_n1165.eval x) (s0_n1131.eval x) (bn526.eval x) (bn359.eval x) (s0_n2011.eval x) (s0_n1668.eval x) (s0_p1108 x) (s0_p968 x)
def s0_n2013 : Tree Nat := .node 3 s0_n2012 s0_n1994
theorem s0_p1110 (x : Nat → Bool) : add (s0_n1170.eval x) (bn527.eval x) = (s0_n2013.eval x) := merge add true false true (x 3) (s0_n1166.eval x) (s0_n1169.eval x) (bn527.eval x) (bn527.eval x) (s0_n2012.eval x) (s0_n1994.eval x) (s0_p1109 x) (s0_p1086 x)
def s0_n2014 : Tree Nat := .node 4 s0_n2013 s0_n1900
theorem s0_p1111 (x : Nat → Bool) : add (s0_n1237.eval x) (bn527.eval x) = (s0_n2014.eval x) := merge add true false true (x 4) (s0_n1170.eval x) (s0_n1147.eval x) (bn527.eval x) (bn527.eval x) (s0_n2013.eval x) (s0_n1900.eval x) (s0_p1110 x) (s0_p962 x)
def s0_n2015 : Tree Nat := .node 5 s0_n2010 s0_n2014
theorem s0_p1112 (x : Nat → Bool) : add (s0_n1350.eval x) (bn560.eval x) = (s0_n2015.eval x) := merge add true true true (x 5) (s0_n1349.eval x) (s0_n1237.eval x) (bn559.eval x) (bn527.eval x) (s0_n2010.eval x) (s0_n2014.eval x) (s0_p1106 x) (s0_p1111 x)
def s0_n2016 : Tree Nat := .node 0 bn70 s0_n1106
theorem s0_p1113 (x : Nat → Bool) : add (s0_n1096.eval x) (bn377.eval x) = (s0_n2016.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn70.eval x) (bn3.eval x) (bn70.eval x) (s0_n1106.eval x) (s0_p86 x) (s0_p4 x)
def s0_n2017 : Tree Nat := .node 1 s0_n2016 s0_n1478
theorem s0_p1114 (x : Nat → Bool) : add (s0_n1220.eval x) (bn378.eval x) = (s0_n2017.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1219.eval x) (bn377.eval x) (bn369.eval x) (s0_n2016.eval x) (s0_n1478.eval x) (s0_p1113 x) (s0_p747 x)
def s0_n2018 : Tree Nat := .node 2 s0_n2017 s0_n1709
theorem s0_p1115 (x : Nat → Bool) : add (s0_n1222.eval x) (bn379.eval x) = (s0_n2018.eval x) := merge add true true true (x 2) (s0_n1220.eval x) (s0_n1221.eval x) (bn378.eval x) (bn373.eval x) (s0_n2017.eval x) (s0_n1709.eval x) (s0_p1114 x) (s0_p751 x)
def s0_n2019 : Tree Nat := .node 0 bn1 s0_n1249
theorem s0_p1116 (x : Nat → Bool) : add (s0_n1096.eval x) (bn561.eval x) = (s0_n2019.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn1.eval x) (bn143.eval x) (bn1.eval x) (s0_n1249.eval x) (s0_p45 x) (s0_p161 x)
def s0_n2020 : Tree Nat := .node 1 s0_n2019 s0_n1444
theorem s0_p1117 (x : Nat → Bool) : add (s0_n1160.eval x) (bn562.eval x) = (s0_n2020.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn561.eval x) (bn369.eval x) (s0_n2019.eval x) (s0_n1444.eval x) (s0_p1116 x) (s0_p457 x)
def s0_n2021 : Tree Nat := .node 2 s0_n2020 s0_n1509
theorem s0_p1118 (x : Nat → Bool) : add (s0_n1162.eval x) (bn563.eval x) = (s0_n2021.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1161.eval x) (bn562.eval x) (bn373.eval x) (s0_n2020.eval x) (s0_n1509.eval x) (s0_p1117 x) (s0_p460 x)
def s0_n2022 : Tree Nat := .node 3 s0_n2018 s0_n2021
theorem s0_p1119 (x : Nat → Bool) : add (s0_n1223.eval x) (bn564.eval x) = (s0_n2022.eval x) := merge add true true true (x 3) (s0_n1222.eval x) (s0_n1162.eval x) (bn379.eval x) (bn563.eval x) (s0_n2018.eval x) (s0_n2021.eval x) (s0_p1115 x) (s0_p1118 x)
def s0_n2023 : Tree Nat := .node 4 s0_n2022 s0_n1722
theorem s0_p1120 (x : Nat → Bool) : add (s0_n1288.eval x) (bn565.eval x) = (s0_n2023.eval x) := merge add true true true (x 4) (s0_n1223.eval x) (s0_n1232.eval x) (bn564.eval x) (bn375.eval x) (s0_n2022.eval x) (s0_n1722.eval x) (s0_p1119 x) (s0_p765 x)
def s0_n2024 : Tree Nat := .node 0 s0_n1695 s0_n1456
theorem s0_p1121 (x : Nat → Bool) : add (s0_n1351.eval x) (bn186.eval x) = (s0_n2024.eval x) := merge add true true true (x 0) (bn103.eval x) (s0_n1104.eval x) (bn103.eval x) (bn3.eval x) (s0_n1695.eval x) (s0_n1456.eval x) (s0_p731 x) (s0_p498 x)
def s0_n2025 : Tree Nat := .node 0 s0_n1456 s0_n1126
theorem s0_p1122 (x : Nat → Bool) : add (s0_n1352.eval x) (bn566.eval x) = (s0_n2025.eval x) := merge add true true true (x 0) (s0_n1106.eval x) (s0_n1153.eval x) (bn1.eval x) (bn48.eval x) (s0_n1456.eval x) (s0_n1126.eval x) (s0_p500 x) (s0_p1014 x)
def s0_n2026 : Tree Nat := .node 1 s0_n2024 s0_n2025
theorem s0_p1123 (x : Nat → Bool) : add (s0_n1353.eval x) (bn567.eval x) = (s0_n2026.eval x) := merge add true true true (x 1) (s0_n1351.eval x) (s0_n1352.eval x) (bn186.eval x) (bn566.eval x) (s0_n2024.eval x) (s0_n2025.eval x) (s0_p1121 x) (s0_p1122 x)
def s0_n2027 : Tree Nat := .node 0 s0_n1448 s0_n1153
theorem s0_p1124 (x : Nat → Bool) : add (s0_n1352.eval x) (bn371.eval x) = (s0_n2027.eval x) := merge add true true true (x 0) (s0_n1106.eval x) (s0_n1153.eval x) (bn3.eval x) (bn0.eval x) (s0_n1448.eval x) (s0_n1153.eval x) (s0_p476 x) (s0_p449 x)
def s0_n2028 : Tree Nat := .node 0 s0_n1153 s0_n1698
theorem s0_p1125 (x : Nat → Bool) : add (s0_n1354.eval x) (bn568.eval x) = (s0_n2028.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1212.eval x) (bn48.eval x) (bn106.eval x) (s0_n1153.eval x) (s0_n1698.eval x) (s0_p58 x) (s0_p734 x)
def s0_n2029 : Tree Nat := .node 1 s0_n2027 s0_n2028
theorem s0_p1126 (x : Nat → Bool) : add (s0_n1355.eval x) (bn569.eval x) = (s0_n2029.eval x) := merge add true true true (x 1) (s0_n1352.eval x) (s0_n1354.eval x) (bn371.eval x) (bn568.eval x) (s0_n2027.eval x) (s0_n2028.eval x) (s0_p1124 x) (s0_p1125 x)
def s0_n2030 : Tree Nat := .node 2 s0_n2026 s0_n2029
theorem s0_p1127 (x : Nat → Bool) : add (s0_n1356.eval x) (bn570.eval x) = (s0_n2030.eval x) := merge add true true true (x 2) (s0_n1353.eval x) (s0_n1355.eval x) (bn567.eval x) (bn569.eval x) (s0_n2026.eval x) (s0_n2029.eval x) (s0_p1123 x) (s0_p1126 x)
def s0_n2031 : Tree Nat := .node 0 s0_n1545 s0_n1186
theorem s0_p1128 (x : Nat → Bool) : add (s0_n1118.eval x) (bn571.eval x) = (s0_n2031.eval x) := merge add true true true (x 0) (s0_n1110.eval x) (s0_n1100.eval x) (bn3.eval x) (bn79.eval x) (s0_n1545.eval x) (s0_n1186.eval x) (s0_p517 x) (s0_p95 x)
def s0_n2032 : Tree Nat := .node 1 s0_n1544 s0_n2031
theorem s0_p1129 (x : Nat → Bool) : add (s0_n1119.eval x) (bn572.eval x) = (s0_n2032.eval x) := merge add true true true (x 1) (s0_n1116.eval x) (s0_n1118.eval x) (bn371.eval x) (bn571.eval x) (s0_n1544.eval x) (s0_n2031.eval x) (s0_p516 x) (s0_p1128 x)
def s0_n2033 : Tree Nat := .node 2 s0_n1543 s0_n2032
theorem s0_p1130 (x : Nat → Bool) : add (s0_n1146.eval x) (bn573.eval x) = (s0_n2033.eval x) := merge add true true true (x 2) (s0_n1145.eval x) (s0_n1119.eval x) (bn369.eval x) (bn572.eval x) (s0_n1543.eval x) (s0_n2032.eval x) (s0_p514 x) (s0_p1129 x)
def s0_n2034 : Tree Nat := .node 3 s0_n2030 s0_n2033
theorem s0_p1131 (x : Nat → Bool) : add (s0_n1357.eval x) (bn574.eval x) = (s0_n2034.eval x) := merge add true true true (x 3) (s0_n1356.eval x) (s0_n1146.eval x) (bn570.eval x) (bn573.eval x) (s0_n2030.eval x) (s0_n2033.eval x) (s0_p1127 x) (s0_p1130 x)
def s0_n2035 : Tree Nat := .node 4 s0_n1722 s0_n2034
theorem s0_p1132 (x : Nat → Bool) : add (s0_n1358.eval x) (bn575.eval x) = (s0_n2035.eval x) := merge add true true true (x 4) (s0_n1232.eval x) (s0_n1357.eval x) (bn375.eval x) (bn574.eval x) (s0_n1722.eval x) (s0_n2034.eval x) (s0_p765 x) (s0_p1131 x)
def s0_n2036 : Tree Nat := .node 5 s0_n2023 s0_n2035
theorem s0_p1133 (x : Nat → Bool) : add (s0_n1359.eval x) (bn576.eval x) = (s0_n2036.eval x) := merge add true true true (x 5) (s0_n1288.eval x) (s0_n1358.eval x) (bn565.eval x) (bn575.eval x) (s0_n2023.eval x) (s0_n2035.eval x) (s0_p1120 x) (s0_p1132 x)
def s0_n2037 : Tree Nat := .node 6 s0_n2015 s0_n2036
theorem s0_p1134 (x : Nat → Bool) : add (s0_n1360.eval x) (bn577.eval x) = (s0_n2037.eval x) := merge add true true true (x 6) (s0_n1350.eval x) (s0_n1359.eval x) (bn560.eval x) (bn576.eval x) (s0_n2015.eval x) (s0_n2036.eval x) (s0_p1112 x) (s0_p1133 x)
def s0_n2038 : Tree Nat := .node 7 s0_n1998 s0_n2037
theorem s0_p1135 (x : Nat → Bool) : add (s0_n1361.eval x) (bn578.eval x) = (s0_n2038.eval x) := merge add true true true (x 7) (s0_n1345.eval x) (s0_n1360.eval x) (bn555.eval x) (bn577.eval x) (s0_n1998.eval x) (s0_n2037.eval x) (s0_p1090 x) (s0_p1134 x)
theorem s0_p1136 (x : Nat → Bool) : add (s0_n1096.eval x) (bn385.eval x) = (bn2.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn0.eval x) (bn53.eval x) (bn0.eval x) (bn1.eval x) (s0_p1 x) (s0_p65 x)
theorem s0_p1137 (x : Nat → Bool) : add (s0_n1151.eval x) (bn337.eval x) = (s0_n1662.eval x) := merge add true true true (x 0) (s0_n1150.eval x) (s0_n1114.eval x) (bn0.eval x) (bn24.eval x) (s0_n1150.eval x) (s0_n1446.eval x) (s0_p1013 x) (s0_p657 x)
def s0_n2039 : Tree Nat := .node 1 bn2 s0_n1662
theorem s0_p1138 (x : Nat → Bool) : add (s0_n1152.eval x) (bn386.eval x) = (s0_n2039.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1151.eval x) (bn385.eval x) (bn337.eval x) (bn2.eval x) (s0_n1662.eval x) (s0_p1136 x) (s0_p1137 x)
theorem s0_p1139 (x : Nat → Bool) : add (s0_n1150.eval x) (bn53.eval x) = (bn11.eval x) := rfl
theorem s0_p1140 (x : Nat → Bool) : add (s0_n1151.eval x) (bn387.eval x) = (s0_n1953.eval x) := merge add true true true (x 0) (s0_n1150.eval x) (s0_n1114.eval x) (bn53.eval x) (bn50.eval x) (bn11.eval x) (s0_n1172.eval x) (s0_p1139 x) (s0_p1018 x)
theorem s0_p1141 (x : Nat → Bool) : add (s0_n1203.eval x) (bn389.eval x) = (s0_n1954.eval x) := merge add true true true (x 1) (s0_n1151.eval x) (s0_n1156.eval x) (bn387.eval x) (bn388.eval x) (s0_n1953.eval x) (s0_n1895.eval x) (s0_p1140 x) (s0_p1022 x)
def s0_n2040 : Tree Nat := .node 2 s0_n2039 s0_n1954
theorem s0_p1142 (x : Nat → Bool) : add (s0_n1204.eval x) (bn390.eval x) = (s0_n2040.eval x) := merge add true true true (x 2) (s0_n1152.eval x) (s0_n1203.eval x) (bn386.eval x) (bn389.eval x) (s0_n2039.eval x) (s0_n1954.eval x) (s0_p1138 x) (s0_p1141 x)
def s0_n2041 : Tree Nat := .node 0 bn1 s0_n1126
theorem s0_p1143 (x : Nat → Bool) : add (s0_n1256.eval x) (bn543.eval x) = (s0_n2041.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1153.eval x) (bn0.eval x) (bn48.eval x) (bn1.eval x) (s0_n1126.eval x) (s0_p940 x) (s0_p1014 x)
def s0_n2042 : Tree Nat := .node 1 bn2 s0_n2041
theorem s0_p1144 (x : Nat → Bool) : add (s0_n1362.eval x) (bn579.eval x) = (s0_n2042.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1256.eval x) (bn385.eval x) (bn543.eval x) (bn2.eval x) (s0_n2041.eval x) (s0_p1136 x) (s0_p1143 x)
theorem s0_p1145 (x : Nat → Bool) : add (bn1.eval x) (bn53.eval x) = (bn3.eval x) := rfl
theorem s0_p1146 (x : Nat → Bool) : add (s0_n1159.eval x) (bn387.eval x) = (s0_n1963.eval x) := merge add true true true (x 0) (bn1.eval x) (s0_n1114.eval x) (bn53.eval x) (bn50.eval x) (bn3.eval x) (s0_n1172.eval x) (s0_p1145 x) (s0_p1018 x)
def s0_n2043 : Tree Nat := .node 1 s0_n1963 s0_n1895
theorem s0_p1147 (x : Nat → Bool) : add (s0_n1161.eval x) (bn389.eval x) = (s0_n2043.eval x) := merge add true true true (x 1) (s0_n1159.eval x) (s0_n1156.eval x) (bn387.eval x) (bn388.eval x) (s0_n1963.eval x) (s0_n1895.eval x) (s0_p1146 x) (s0_p1022 x)
def s0_n2044 : Tree Nat := .node 2 s0_n2042 s0_n2043
theorem s0_p1148 (x : Nat → Bool) : add (s0_n1363.eval x) (bn580.eval x) = (s0_n2044.eval x) := merge add true true true (x 2) (s0_n1362.eval x) (s0_n1161.eval x) (bn579.eval x) (bn389.eval x) (s0_n2042.eval x) (s0_n2043.eval x) (s0_p1144 x) (s0_p1147 x)
def s0_n2045 : Tree Nat := .node 3 s0_n2040 s0_n2044
theorem s0_p1149 (x : Nat → Bool) : add (s0_n1364.eval x) (bn581.eval x) = (s0_n2045.eval x) := merge add true true true (x 3) (s0_n1204.eval x) (s0_n1363.eval x) (bn390.eval x) (bn580.eval x) (s0_n2040.eval x) (s0_n2044.eval x) (s0_p1142 x) (s0_p1148 x)
def s0_n2046 : Tree Nat := .node 1 s0_n1096 s0_n1957
theorem s0_p1150 (x : Nat → Bool) : add (s0_n1174.eval x) (bn386.eval x) = (s0_n2046.eval x) := merge add true true true (x 1) (s0_n1125.eval x) (s0_n1173.eval x) (bn385.eval x) (bn337.eval x) (s0_n1096.eval x) (s0_n1957.eval x) (s0_p774 x) (s0_p1033 x)
theorem s0_p1151 (x : Nat → Bool) : add (s0_n1172.eval x) (bn53.eval x) = (bn9.eval x) := rfl
theorem s0_p1152 (x : Nat → Bool) : add (s0_n1173.eval x) (bn387.eval x) = (s0_n2003.eval x) := merge add true true true (x 0) (s0_n1172.eval x) (s0_n1127.eval x) (bn53.eval x) (bn50.eval x) (bn9.eval x) (s0_n1446.eval x) (s0_p1151 x) (s0_p655 x)
theorem s0_p1153 (x : Nat → Bool) : add (s0_n1175.eval x) (bn389.eval x) = (s0_n2004.eval x) := merge add true true true (x 1) (s0_n1173.eval x) (s0_n1130.eval x) (bn387.eval x) (bn388.eval x) (s0_n2003.eval x) (s0_n1447.eval x) (s0_p1152 x) (s0_p658 x)
def s0_n2047 : Tree Nat := .node 2 s0_n2046 s0_n2004
theorem s0_p1154 (x : Nat → Bool) : add (s0_n1176.eval x) (bn390.eval x) = (s0_n2047.eval x) := merge add true true true (x 2) (s0_n1174.eval x) (s0_n1175.eval x) (bn386.eval x) (bn389.eval x) (s0_n2046.eval x) (s0_n2004.eval x) (s0_p1150 x) (s0_p1153 x)
def s0_n2048 : Tree Nat := .node 3 s0_n2047 s0_n1735
theorem s0_p1155 (x : Nat → Bool) : add (s0_n1177.eval x) (bn390.eval x) = (s0_n2048.eval x) := merge add true false true (x 3) (s0_n1176.eval x) (s0_n1137.eval x) (bn390.eval x) (bn390.eval x) (s0_n2047.eval x) (s0_n1735.eval x) (s0_p1154 x) (s0_p784 x)
def s0_n2049 : Tree Nat := .node 4 s0_n2045 s0_n2048
theorem s0_p1156 (x : Nat → Bool) : add (s0_n1365.eval x) (bn582.eval x) = (s0_n2049.eval x) := merge add true true true (x 4) (s0_n1364.eval x) (s0_n1177.eval x) (bn581.eval x) (bn390.eval x) (s0_n2045.eval x) (s0_n2048.eval x) (s0_p1149 x) (s0_p1155 x)
theorem s0_p1157 (x : Nat → Bool) : add (s0_n1164.eval x) (bn385.eval x) = (s0_n1966.eval x) := merge add true true true (x 0) (bn3.eval x) (s0_n1124.eval x) (bn0.eval x) (bn53.eval x) (bn3.eval x) (s0_n1095.eval x) (s0_p1041 x) (s0_p773 x)
def s0_n2050 : Tree Nat := .node 1 s0_n1966 s0_n1641
theorem s0_p1158 (x : Nat → Bool) : add (s0_n1165.eval x) (bn386.eval x) = (s0_n2050.eval x) := merge add true true true (x 1) (s0_n1164.eval x) (s0_n1128.eval x) (bn385.eval x) (bn337.eval x) (s0_n1966.eval x) (s0_n1641.eval x) (s0_p1157 x) (s0_p652 x)
def s0_n2051 : Tree Nat := .node 2 s0_n2050 s0_n1663
theorem s0_p1159 (x : Nat → Bool) : add (s0_n1166.eval x) (bn390.eval x) = (s0_n2051.eval x) := merge add true true true (x 2) (s0_n1165.eval x) (s0_n1131.eval x) (bn386.eval x) (bn389.eval x) (s0_n2050.eval x) (s0_n1663.eval x) (s0_p1158 x) (s0_p778 x)
theorem s0_p1160 (x : Nat → Bool) : add (s0_n1167.eval x) (bn385.eval x) = (s0_n1977.eval x) := merge add true true true (x 0) (bn3.eval x) (s0_n1106.eval x) (bn0.eval x) (bn53.eval x) (bn3.eval x) (s0_n1126.eval x) (s0_p1041 x) (s0_p529 x)
def s0_n2052 : Tree Nat := .node 1 s0_n1977 s0_n1508
theorem s0_p1161 (x : Nat → Bool) : add (s0_n1168.eval x) (bn386.eval x) = (s0_n2052.eval x) := merge add true true true (x 1) (s0_n1167.eval x) (s0_n1134.eval x) (bn385.eval x) (bn337.eval x) (s0_n1977.eval x) (s0_n1508.eval x) (s0_p1160 x) (s0_p662 x)
def s0_n2053 : Tree Nat := .node 2 s0_n2052 s0_n1734
theorem s0_p1162 (x : Nat → Bool) : add (s0_n1169.eval x) (bn390.eval x) = (s0_n2053.eval x) := merge add true true true (x 2) (s0_n1168.eval x) (s0_n1136.eval x) (bn386.eval x) (bn389.eval x) (s0_n2052.eval x) (s0_n1734.eval x) (s0_p1161 x) (s0_p783 x)
def s0_n2054 : Tree Nat := .node 3 s0_n2051 s0_n2053
theorem s0_p1163 (x : Nat → Bool) : add (s0_n1170.eval x) (bn390.eval x) = (s0_n2054.eval x) := merge add true false true (x 3) (s0_n1166.eval x) (s0_n1169.eval x) (bn390.eval x) (bn390.eval x) (s0_n2051.eval x) (s0_n2053.eval x) (s0_p1159 x) (s0_p1162 x)
theorem s0_p1164 (x : Nat → Bool) : add (s0_n1261.eval x) (bn337.eval x) = (s0_n1269.eval x) := merge add true true true (x 0) (s0_n1249.eval x) (s0_n1107.eval x) (bn0.eval x) (bn24.eval x) (s0_n1249.eval x) (s0_n1097.eval x) (s0_p986 x) (s0_p357 x)
def s0_n2055 : Tree Nat := .node 1 s0_n1707 s0_n1269
theorem s0_p1165 (x : Nat → Bool) : add (s0_n1366.eval x) (bn386.eval x) = (s0_n2055.eval x) := merge add true true true (x 1) (s0_n1142.eval x) (s0_n1261.eval x) (bn385.eval x) (bn337.eval x) (s0_n1707.eval x) (s0_n1269.eval x) (s0_p991 x) (s0_p1164 x)
def s0_n2056 : Tree Nat := .node 2 s0_n2055 s0_n1555
theorem s0_p1166 (x : Nat → Bool) : add (s0_n1367.eval x) (bn390.eval x) = (s0_n2056.eval x) := merge add true true true (x 2) (s0_n1366.eval x) (s0_n1112.eval x) (bn386.eval x) (bn389.eval x) (s0_n2055.eval x) (s0_n1555.eval x) (s0_p1165 x) (s0_p532 x)
def s0_n2057 : Tree Nat := .node 3 s0_n2056 s0_n1928
theorem s0_p1167 (x : Nat → Bool) : add (s0_n1368.eval x) (bn390.eval x) = (s0_n2057.eval x) := merge add true false true (x 3) (s0_n1367.eval x) (s0_n1146.eval x) (bn390.eval x) (bn390.eval x) (s0_n2056.eval x) (s0_n1928.eval x) (s0_p1166 x) (s0_p995 x)
def s0_n2058 : Tree Nat := .node 4 s0_n2054 s0_n2057
theorem s0_p1168 (x : Nat → Bool) : add (s0_n1369.eval x) (bn390.eval x) = (s0_n2058.eval x) := merge add true false true (x 4) (s0_n1170.eval x) (s0_n1368.eval x) (bn390.eval x) (bn390.eval x) (s0_n2054.eval x) (s0_n2057.eval x) (s0_p1163 x) (s0_p1167 x)
def s0_n2059 : Tree Nat := .node 5 s0_n2049 s0_n2058
theorem s0_p1169 (x : Nat → Bool) : add (s0_n1370.eval x) (bn583.eval x) = (s0_n2059.eval x) := merge add true true true (x 5) (s0_n1365.eval x) (s0_n1369.eval x) (bn582.eval x) (bn390.eval x) (s0_n2049.eval x) (s0_n2058.eval x) (s0_p1156 x) (s0_p1168 x)
def s0_n2060 : Tree Nat := .node 1 s0_n1977 s0_n1677
theorem s0_p1170 (x : Nat → Bool) : add (s0_n1220.eval x) (bn399.eval x) = (s0_n2060.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1219.eval x) (bn364.eval x) (bn371.eval x) (s0_n1977.eval x) (s0_n1677.eval x) (s0_p1061 x) (s0_p750 x)
def s0_n2061 : Tree Nat := .node 1 s0_n1951 s0_n1740
theorem s0_p1171 (x : Nat → Bool) : add (s0_n1221.eval x) (bn395.eval x) = (s0_n2061.eval x) := merge add true true true (x 1) (s0_n1219.eval x) (s0_n1156.eval x) (bn351.eval x) (bn394.eval x) (s0_n1951.eval x) (s0_n1740.eval x) (s0_p1066 x) (s0_p791 x)
def s0_n2062 : Tree Nat := .node 2 s0_n2060 s0_n2061
theorem s0_p1172 (x : Nat → Bool) : add (s0_n1222.eval x) (bn400.eval x) = (s0_n2062.eval x) := merge add true true true (x 2) (s0_n1220.eval x) (s0_n1221.eval x) (bn399.eval x) (bn395.eval x) (s0_n2060.eval x) (s0_n2061.eval x) (s0_p1170 x) (s0_p1171 x)
theorem s0_p1173 (x : Nat → Bool) : add (s0_n1160.eval x) (bn399.eval x) = (s0_n2052.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn364.eval x) (bn371.eval x) (s0_n1977.eval x) (s0_n1508.eval x) (s0_p1061 x) (s0_p459 x)
def s0_n2063 : Tree Nat := .node 2 s0_n2052 s0_n1743
theorem s0_p1174 (x : Nat → Bool) : add (s0_n1162.eval x) (bn400.eval x) = (s0_n2063.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1161.eval x) (bn399.eval x) (bn395.eval x) (s0_n2052.eval x) (s0_n1743.eval x) (s0_p1173 x) (s0_p795 x)
def s0_n2064 : Tree Nat := .node 3 s0_n2062 s0_n2063
theorem s0_p1175 (x : Nat → Bool) : add (s0_n1223.eval x) (bn400.eval x) = (s0_n2064.eval x) := merge add true false true (x 3) (s0_n1222.eval x) (s0_n1162.eval x) (bn400.eval x) (bn400.eval x) (s0_n2062.eval x) (s0_n2063.eval x) (s0_p1172 x) (s0_p1174 x)
def s0_n2065 : Tree Nat := .node 1 s0_n1983 s0_n1527
theorem s0_p1176 (x : Nat → Bool) : add (s0_n1225.eval x) (bn399.eval x) = (s0_n2065.eval x) := merge add true true true (x 1) (s0_n1224.eval x) (s0_n1173.eval x) (bn364.eval x) (bn371.eval x) (s0_n1983.eval x) (s0_n1527.eval x) (s0_p1073 x) (s0_p490 x)
def s0_n2066 : Tree Nat := .node 2 s0_n2065 s0_n1747
theorem s0_p1177 (x : Nat → Bool) : add (s0_n1231.eval x) (bn400.eval x) = (s0_n2066.eval x) := merge add true true true (x 2) (s0_n1225.eval x) (s0_n1175.eval x) (bn399.eval x) (bn395.eval x) (s0_n2065.eval x) (s0_n1747.eval x) (s0_p1176 x) (s0_p799 x)
def s0_n2067 : Tree Nat := .node 3 s0_n2066 s0_n1758
theorem s0_p1178 (x : Nat → Bool) : add (s0_n1232.eval x) (bn400.eval x) = (s0_n2067.eval x) := merge add true false true (x 3) (s0_n1231.eval x) (s0_n1169.eval x) (bn400.eval x) (bn400.eval x) (s0_n2066.eval x) (s0_n1758.eval x) (s0_p1177 x) (s0_p810 x)
def s0_n2068 : Tree Nat := .node 4 s0_n2064 s0_n2067
theorem s0_p1179 (x : Nat → Bool) : add (s0_n1288.eval x) (bn400.eval x) = (s0_n2068.eval x) := merge add true false true (x 4) (s0_n1223.eval x) (s0_n1232.eval x) (bn400.eval x) (bn400.eval x) (s0_n2064.eval x) (s0_n2067.eval x) (s0_p1175 x) (s0_p1178 x)
def s0_n2069 : Tree Nat := .node 4 s0_n2067 s0_n1582
theorem s0_p1180 (x : Nat → Bool) : add (s0_n1233.eval x) (bn400.eval x) = (s0_n2069.eval x) := merge add true false true (x 4) (s0_n1232.eval x) (s0_n1147.eval x) (bn400.eval x) (bn400.eval x) (s0_n2067.eval x) (s0_n1582.eval x) (s0_p1178 x) (s0_p570 x)
def s0_n2070 : Tree Nat := .node 5 s0_n2068 s0_n2069
theorem s0_p1181 (x : Nat → Bool) : add (s0_n1289.eval x) (bn400.eval x) = (s0_n2070.eval x) := merge add true false true (x 5) (s0_n1288.eval x) (s0_n1233.eval x) (bn400.eval x) (bn400.eval x) (s0_n2068.eval x) (s0_n2069.eval x) (s0_p1179 x) (s0_p1180 x)
def s0_n2071 : Tree Nat := .node 6 s0_n2059 s0_n2070
theorem s0_p1182 (x : Nat → Bool) : add (s0_n1371.eval x) (bn584.eval x) = (s0_n2071.eval x) := merge add true true true (x 6) (s0_n1370.eval x) (s0_n1289.eval x) (bn583.eval x) (bn400.eval x) (s0_n2059.eval x) (s0_n2070.eval x) (s0_p1169 x) (s0_p1181 x)
def s0_n2072 : Tree Nat := .node 4 s0_n1769 s0_n1777
theorem s0_p1183 (x : Nat → Bool) : add (s0_n1288.eval x) (bn410.eval x) = (s0_n2072.eval x) := merge add true false true (x 4) (s0_n1223.eval x) (s0_n1232.eval x) (bn410.eval x) (bn410.eval x) (s0_n1769.eval x) (s0_n1777.eval x) (s0_p823 x) (s0_p832 x)
def s0_n2073 : Tree Nat := .node 0 s0_n1115 s0_n1186
theorem s0_p1184 (x : Nat → Bool) : add (s0_n1372.eval x) (bn407.eval x) = (s0_n2073.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1186.eval x) (bn9.eval x) (bn0.eval x) (s0_n1115.eval x) (s0_n1186.eval x) (s0_p14 x) (s0_p581 x)
def s0_n2074 : Tree Nat := .node 1 s0_n1622 s0_n2073
theorem s0_p1185 (x : Nat → Bool) : add (s0_n1373.eval x) (bn408.eval x) = (s0_n2074.eval x) := merge add true true true (x 1) (s0_n1108.eval x) (s0_n1372.eval x) (bn406.eval x) (bn407.eval x) (s0_n1622.eval x) (s0_n2073.eval x) (s0_p630 x) (s0_p1184 x)
def s0_n2075 : Tree Nat := .node 2 s0_n1621 s0_n2074
theorem s0_p1186 (x : Nat → Bool) : add (s0_n1374.eval x) (bn410.eval x) = (s0_n2075.eval x) := merge add true true true (x 2) (s0_n1143.eval x) (s0_n1373.eval x) (bn404.eval x) (bn408.eval x) (s0_n1621.eval x) (s0_n2074.eval x) (s0_p628 x) (s0_p1185 x)
def s0_n2076 : Tree Nat := .node 0 s0_n1155 s0_n1126
theorem s0_p1187 (x : Nat → Bool) : add (s0_n1375.eval x) (bn566.eval x) = (s0_n2076.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1153.eval x) (bn1.eval x) (bn48.eval x) (s0_n1155.eval x) (s0_n1126.eval x) (s0_p511 x) (s0_p1014 x)
def s0_n2077 : Tree Nat := .node 1 s0_n1619 s0_n2076
theorem s0_p1188 (x : Nat → Bool) : add (s0_n1376.eval x) (bn585.eval x) = (s0_n2077.eval x) := merge add true true true (x 1) (s0_n1142.eval x) (s0_n1375.eval x) (bn404.eval x) (bn566.eval x) (s0_n1619.eval x) (s0_n2076.eval x) (s0_p625 x) (s0_p1187 x)
def s0_n2078 : Tree Nat := .node 2 s0_n2077 s0_n1632
theorem s0_p1189 (x : Nat → Bool) : add (s0_n1377.eval x) (bn586.eval x) = (s0_n2078.eval x) := merge add true true true (x 2) (s0_n1376.eval x) (s0_n1119.eval x) (bn585.eval x) (bn408.eval x) (s0_n2077.eval x) (s0_n1632.eval x) (s0_p1188 x) (s0_p641 x)
def s0_n2079 : Tree Nat := .node 3 s0_n2075 s0_n2078
theorem s0_p1190 (x : Nat → Bool) : add (s0_n1378.eval x) (bn587.eval x) = (s0_n2079.eval x) := merge add true true true (x 3) (s0_n1374.eval x) (s0_n1377.eval x) (bn410.eval x) (bn586.eval x) (s0_n2075.eval x) (s0_n2078.eval x) (s0_p1186 x) (s0_p1189 x)
def s0_n2080 : Tree Nat := .node 4 s0_n1777 s0_n2079
theorem s0_p1191 (x : Nat → Bool) : add (s0_n1379.eval x) (bn588.eval x) = (s0_n2080.eval x) := merge add true true true (x 4) (s0_n1232.eval x) (s0_n1378.eval x) (bn410.eval x) (bn587.eval x) (s0_n1777.eval x) (s0_n2079.eval x) (s0_p832 x) (s0_p1190 x)
def s0_n2081 : Tree Nat := .node 5 s0_n2072 s0_n2080
theorem s0_p1192 (x : Nat → Bool) : add (s0_n1380.eval x) (bn589.eval x) = (s0_n2081.eval x) := merge add true true true (x 5) (s0_n1288.eval x) (s0_n1379.eval x) (bn410.eval x) (bn588.eval x) (s0_n2072.eval x) (s0_n2080.eval x) (s0_p1183 x) (s0_p1191 x)
def s0_n2082 : Tree Nat := .node 6 s0_n1761 s0_n2081
theorem s0_p1193 (x : Nat → Bool) : add (s0_n1381.eval x) (bn590.eval x) = (s0_n2082.eval x) := merge add true true true (x 6) (s0_n1238.eval x) (s0_n1380.eval x) (bn452.eval x) (bn589.eval x) (s0_n1761.eval x) (s0_n2081.eval x) (s0_p813 x) (s0_p1192 x)
def s0_n2083 : Tree Nat := .node 7 s0_n2071 s0_n2082
theorem s0_p1194 (x : Nat → Bool) : add (s0_n1382.eval x) (bn591.eval x) = (s0_n2083.eval x) := merge add true true true (x 7) (s0_n1371.eval x) (s0_n1381.eval x) (bn584.eval x) (bn590.eval x) (s0_n2071.eval x) (s0_n2082.eval x) (s0_p1182 x) (s0_p1193 x)
def s0_n2084 : Tree Nat := .node 8 s0_n2038 s0_n2083
theorem s0_p1195 (x : Nat → Bool) : add (s0_n1383.eval x) (bn592.eval x) = (s0_n2084.eval x) := merge add true true true (x 8) (s0_n1361.eval x) (s0_n1382.eval x) (bn578.eval x) (bn591.eval x) (s0_n2038.eval x) (s0_n2083.eval x) (s0_p1135 x) (s0_p1194 x)
def s0_n2085 : Tree Nat := .node 9 s0_n1944 s0_n2084
theorem s0_p1196 (x : Nat → Bool) : add (s0_n1384.eval x) (bn593.eval x) = (s0_n2085.eval x) := merge add true true true (x 9) (s0_n1333.eval x) (s0_n1383.eval x) (bn542.eval x) (bn592.eval x) (s0_n1944.eval x) (s0_n2084.eval x) (s0_p1011 x) (s0_p1195 x)
def s0_n2086 : Tree Nat := .node 4 s0_n1693 s0_n1845
theorem s0_p1197 (x : Nat → Bool) : add (s0_n1313.eval x) (bn367.eval x) = (s0_n2086.eval x) := merge add true true true (x 4) (s0_n1205.eval x) (s0_n1170.eval x) (bn354.eval x) (bn366.eval x) (s0_n1693.eval x) (s0_n1845.eval x) (s0_p729 x) (s0_p903 x)
def s0_n2087 : Tree Nat := .node 5 s0_n2086 s0_n1901
theorem s0_p1198 (x : Nat → Bool) : add (s0_n1325.eval x) (bn594.eval x) = (s0_n2087.eval x) := merge add true true true (x 5) (s0_n1313.eval x) (s0_n1310.eval x) (bn367.eval x) (bn528.eval x) (s0_n2086.eval x) (s0_n1901.eval x) (s0_p1197 x) (s0_p963 x)
def s0_n2088 : Tree Nat := .node 6 s0_n1893 s0_n2087
theorem s0_p1199 (x : Nat → Bool) : add (s0_n1385.eval x) (bn595.eval x) = (s0_n2088.eval x) := merge add true true true (x 6) (s0_n1149.eval x) (s0_n1325.eval x) (bn523.eval x) (bn594.eval x) (s0_n1893.eval x) (s0_n2087.eval x) (s0_p954 x) (s0_p1198 x)
def s0_n2089 : Tree Nat := .node 4 s0_n1906 s0_n1900
theorem s0_p1200 (x : Nat → Bool) : add (s0_n1148.eval x) (bn528.eval x) = (s0_n2089.eval x) := merge add true true true (x 4) (s0_n1138.eval x) (s0_n1147.eval x) (bn360.eval x) (bn527.eval x) (s0_n1906.eval x) (s0_n1900.eval x) (s0_p970 x) (s0_p962 x)
def s0_n2090 : Tree Nat := .node 5 s0_n1907 s0_n2089
theorem s0_p1201 (x : Nat → Bool) : add (s0_n1149.eval x) (bn596.eval x) = (s0_n2090.eval x) := merge add true true true (x 5) (s0_n1139.eval x) (s0_n1148.eval x) (bn361.eval x) (bn528.eval x) (s0_n1907.eval x) (s0_n2089.eval x) (s0_p971 x) (s0_p1200 x)
def s0_n2091 : Tree Nat := .node 4 s0_n1533 s0_n1725
theorem s0_p1202 (x : Nat → Bool) : add (s0_n1310.eval x) (bn376.eval x) = (s0_n2091.eval x) := merge add true true true (x 4) (s0_n1177.eval x) (s0_n1147.eval x) (bn374.eval x) (bn375.eval x) (s0_n1533.eval x) (s0_n1725.eval x) (s0_p496 x) (s0_p768 x)
def s0_n2092 : Tree Nat := .node 5 s0_n1914 s0_n2091
theorem s0_p1203 (x : Nat → Bool) : add (s0_n1325.eval x) (bn376.eval x) = (s0_n2092.eval x) := merge add true false true (x 5) (s0_n1313.eval x) (s0_n1310.eval x) (bn376.eval x) (bn376.eval x) (s0_n1914.eval x) (s0_n2091.eval x) (s0_p978 x) (s0_p1202 x)
def s0_n2093 : Tree Nat := .node 6 s0_n2090 s0_n2092
theorem s0_p1204 (x : Nat → Bool) : add (s0_n1385.eval x) (bn597.eval x) = (s0_n2093.eval x) := merge add true true true (x 6) (s0_n1149.eval x) (s0_n1325.eval x) (bn596.eval x) (bn376.eval x) (s0_n2090.eval x) (s0_n2092.eval x) (s0_p1201 x) (s0_p1203 x)
def s0_n2094 : Tree Nat := .node 7 s0_n2088 s0_n2093
theorem s0_p1205 (x : Nat → Bool) : add (s0_n1385.eval x) (bn598.eval x) = (s0_n2094.eval x) := merge add false true true (x 7) (s0_n1385.eval x) (s0_n1385.eval x) (bn595.eval x) (bn597.eval x) (s0_n2088.eval x) (s0_n2093.eval x) (s0_p1199 x) (s0_p1204 x)
def s0_n2095 : Tree Nat := .node 0 s0_n1249 s0_n1114
theorem s0_p1206 (x : Nat → Bool) : add (s0_n1269.eval x) (bn337.eval x) = (s0_n2095.eval x) := merge add true true true (x 0) (s0_n1249.eval x) (s0_n1097.eval x) (bn0.eval x) (bn24.eval x) (s0_n1249.eval x) (s0_n1114.eval x) (s0_p986 x) (s0_p31 x)
def s0_n2096 : Tree Nat := .node 1 s0_n1640 s0_n2095
theorem s0_p1207 (x : Nat → Bool) : add (s0_n1386.eval x) (bn386.eval x) = (s0_n2096.eval x) := merge add true true true (x 1) (s0_n1133.eval x) (s0_n1269.eval x) (bn385.eval x) (bn337.eval x) (s0_n1640.eval x) (s0_n2095.eval x) (s0_p780 x) (s0_p1206 x)
def s0_n2097 : Tree Nat := .node 2 s0_n2096 s0_n1734
theorem s0_p1208 (x : Nat → Bool) : add (s0_n1387.eval x) (bn390.eval x) = (s0_n2097.eval x) := merge add true true true (x 2) (s0_n1386.eval x) (s0_n1136.eval x) (bn386.eval x) (bn389.eval x) (s0_n2096.eval x) (s0_n1734.eval x) (s0_p1207 x) (s0_p783 x)
def s0_n2098 : Tree Nat := .node 3 s0_n1731 s0_n2097
theorem s0_p1209 (x : Nat → Bool) : add (s0_n1388.eval x) (bn390.eval x) = (s0_n2098.eval x) := merge add true false true (x 3) (s0_n1132.eval x) (s0_n1387.eval x) (bn390.eval x) (bn390.eval x) (s0_n1731.eval x) (s0_n2097.eval x) (s0_p779 x) (s0_p1208 x)
def s0_n2099 : Tree Nat := .node 4 s0_n2098 s0_n1929
theorem s0_p1210 (x : Nat → Bool) : add (s0_n1389.eval x) (bn390.eval x) = (s0_n2099.eval x) := merge add true false true (x 4) (s0_n1388.eval x) (s0_n1147.eval x) (bn390.eval x) (bn390.eval x) (s0_n2098.eval x) (s0_n1929.eval x) (s0_p1209 x) (s0_p996 x)
def s0_n2100 : Tree Nat := .node 5 s0_n1921 s0_n2099
theorem s0_p1211 (x : Nat → Bool) : add (s0_n1390.eval x) (bn538.eval x) = (s0_n2100.eval x) := merge add true true true (x 5) (s0_n1139.eval x) (s0_n1389.eval x) (bn391.eval x) (bn390.eval x) (s0_n1921.eval x) (s0_n2099.eval x) (s0_p985 x) (s0_p1210 x)
def s0_n2101 : Tree Nat := .node 4 s0_n1745 s0_n1868
theorem s0_p1212 (x : Nat → Bool) : add (s0_n1391.eval x) (bn599.eval x) = (s0_n2101.eval x) := merge add true true true (x 4) (s0_n1205.eval x) (s0_n1296.eval x) (bn396.eval x) (bn513.eval x) (s0_n1745.eval x) (s0_n1868.eval x) (s0_p797 x) (s0_p926 x)
def s0_n2102 : Tree Nat := .node 5 s0_n2101 s0_n1933
theorem s0_p1213 (x : Nat → Bool) : add (s0_n1392.eval x) (bn600.eval x) = (s0_n2102.eval x) := merge add true true true (x 5) (s0_n1391.eval x) (s0_n1310.eval x) (bn599.eval x) (bn401.eval x) (s0_n2101.eval x) (s0_n1933.eval x) (s0_p1212 x) (s0_p1000 x)
def s0_n2103 : Tree Nat := .node 6 s0_n2100 s0_n2102
theorem s0_p1214 (x : Nat → Bool) : add (s0_n1393.eval x) (bn601.eval x) = (s0_n2103.eval x) := merge add true true true (x 6) (s0_n1390.eval x) (s0_n1392.eval x) (bn538.eval x) (bn600.eval x) (s0_n2100.eval x) (s0_n2102.eval x) (s0_p1211 x) (s0_p1213 x)
def s0_n2104 : Tree Nat := .node 2 s0_n1580 s0_n1857
theorem s0_p1215 (x : Nat → Bool) : add (s0_n1146.eval x) (bn602.eval x) = (s0_n2104.eval x) := merge add true true true (x 2) (s0_n1145.eval x) (s0_n1119.eval x) (bn399.eval x) (bn504.eval x) (s0_n1580.eval x) (s0_n1857.eval x) (s0_p568 x) (s0_p915 x)
def s0_n2105 : Tree Nat := .node 3 s0_n1522 s0_n2104
theorem s0_p1216 (x : Nat → Bool) : add (s0_n1147.eval x) (bn603.eval x) = (s0_n2105.eval x) := merge add true true true (x 3) (s0_n1144.eval x) (s0_n1146.eval x) (bn400.eval x) (bn602.eval x) (s0_n1522.eval x) (s0_n2104.eval x) (s0_p567 x) (s0_p1215 x)
def s0_n2106 : Tree Nat := .node 4 s0_n1570 s0_n2105
theorem s0_p1217 (x : Nat → Bool) : add (s0_n1148.eval x) (bn604.eval x) = (s0_n2106.eval x) := merge add true true true (x 4) (s0_n1138.eval x) (s0_n1147.eval x) (bn396.eval x) (bn603.eval x) (s0_n1570.eval x) (s0_n2105.eval x) (s0_p550 x) (s0_p1216 x)
def s0_n2107 : Tree Nat := .node 5 s0_n1571 s0_n2106
theorem s0_p1218 (x : Nat → Bool) : add (s0_n1149.eval x) (bn605.eval x) = (s0_n2107.eval x) := merge add true true true (x 5) (s0_n1139.eval x) (s0_n1148.eval x) (bn397.eval x) (bn604.eval x) (s0_n1571.eval x) (s0_n2106.eval x) (s0_p551 x) (s0_p1217 x)
def s0_n2108 : Tree Nat := .node 2 s0_n1616 s0_n1871
theorem s0_p1219 (x : Nat → Bool) : add (s0_n1394.eval x) (bn409.eval x) = (s0_n2108.eval x) := merge add true true true (x 2) (s0_n1135.eval x) (s0_n1299.eval x) (bn405.eval x) (bn408.eval x) (s0_n1616.eval x) (s0_n1871.eval x) (s0_p621 x) (s0_p929 x)
def s0_n2109 : Tree Nat := .node 3 s0_n1614 s0_n2108
theorem s0_p1220 (x : Nat → Bool) : add (s0_n1395.eval x) (bn409.eval x) = (s0_n2109.eval x) := merge add true false true (x 3) (s0_n1176.eval x) (s0_n1394.eval x) (bn409.eval x) (bn409.eval x) (s0_n1614.eval x) (s0_n2108.eval x) (s0_p619 x) (s0_p1219 x)
def s0_n2110 : Tree Nat := .node 4 s0_n2109 s0_n1782
theorem s0_p1221 (x : Nat → Bool) : add (s0_n1396.eval x) (bn411.eval x) = (s0_n2110.eval x) := merge add true true true (x 4) (s0_n1395.eval x) (s0_n1147.eval x) (bn409.eval x) (bn410.eval x) (s0_n2109.eval x) (s0_n1782.eval x) (s0_p1220 x) (s0_p837 x)
def s0_n2111 : Tree Nat := .node 5 s0_n1937 s0_n2110
theorem s0_p1222 (x : Nat → Bool) : add (s0_n1397.eval x) (bn411.eval x) = (s0_n2111.eval x) := merge add true false true (x 5) (s0_n1313.eval x) (s0_n1396.eval x) (bn411.eval x) (bn411.eval x) (s0_n1937.eval x) (s0_n2110.eval x) (s0_p1004 x) (s0_p1221 x)
def s0_n2112 : Tree Nat := .node 6 s0_n2107 s0_n2111
theorem s0_p1223 (x : Nat → Bool) : add (s0_n1398.eval x) (bn606.eval x) = (s0_n2112.eval x) := merge add true true true (x 6) (s0_n1149.eval x) (s0_n1397.eval x) (bn605.eval x) (bn411.eval x) (s0_n2107.eval x) (s0_n2111.eval x) (s0_p1218 x) (s0_p1222 x)
def s0_n2113 : Tree Nat := .node 7 s0_n2103 s0_n2112
theorem s0_p1224 (x : Nat → Bool) : add (s0_n1399.eval x) (bn607.eval x) = (s0_n2113.eval x) := merge add true true true (x 7) (s0_n1393.eval x) (s0_n1398.eval x) (bn601.eval x) (bn606.eval x) (s0_n2103.eval x) (s0_n2112.eval x) (s0_p1214 x) (s0_p1223 x)
def s0_n2114 : Tree Nat := .node 8 s0_n2094 s0_n2113
theorem s0_p1225 (x : Nat → Bool) : add (s0_n1400.eval x) (bn608.eval x) = (s0_n2114.eval x) := merge add true true true (x 8) (s0_n1385.eval x) (s0_n1399.eval x) (bn598.eval x) (bn607.eval x) (s0_n2094.eval x) (s0_n2113.eval x) (s0_p1205 x) (s0_p1224 x)
def s0_n2115 : Tree Nat := .node 1 s0_n1945 s0_n1662
theorem s0_p1226 (x : Nat → Bool) : add (s0_n1152.eval x) (bn338.eval x) = (s0_n2115.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1151.eval x) (bn336.eval x) (bn337.eval x) (s0_n1945.eval x) (s0_n1662.eval x) (s0_p1012 x) (s0_p1137 x)
theorem s0_p1227 (x : Nat → Bool) : add (s0_n1186.eval x) (bn79.eval x) = (s0_n1126.eval x) := rfl
def s0_n2116 : Tree Nat := .node 0 s0_n1172 s0_n1126
theorem s0_p1228 (x : Nat → Bool) : add (s0_n1187.eval x) (bn133.eval x) = (s0_n2116.eval x) := merge add true true true (x 0) (s0_n1124.eval x) (s0_n1186.eval x) (bn24.eval x) (bn79.eval x) (s0_n1172.eval x) (s0_n1126.eval x) (s0_p1020 x) (s0_p1227 x)
def s0_n2117 : Tree Nat := .node 1 s0_n1948 s0_n2116
theorem s0_p1229 (x : Nat → Bool) : add (s0_n1188.eval x) (bn343.eval x) = (s0_n2117.eval x) := merge add true true true (x 1) (s0_n1151.eval x) (s0_n1187.eval x) (bn339.eval x) (bn133.eval x) (s0_n1948.eval x) (s0_n2116.eval x) (s0_p1019 x) (s0_p1228 x)
def s0_n2118 : Tree Nat := .node 2 s0_n2115 s0_n2117
theorem s0_p1230 (x : Nat → Bool) : add (s0_n1189.eval x) (bn344.eval x) = (s0_n2118.eval x) := merge add true true true (x 2) (s0_n1152.eval x) (s0_n1188.eval x) (bn338.eval x) (bn343.eval x) (s0_n2115.eval x) (s0_n2117.eval x) (s0_p1226 x) (s0_p1229 x)
def s0_n2119 : Tree Nat := .node 3 s0_n2118 s0_n1955
theorem s0_p1231 (x : Nat → Bool) : add (s0_n1190.eval x) (bn609.eval x) = (s0_n2119.eval x) := merge add true true true (x 3) (s0_n1189.eval x) (s0_n1162.eval x) (bn344.eval x) (bn423.eval x) (s0_n2118.eval x) (s0_n1955.eval x) (s0_p1230 x) (s0_p1030 x)
def s0_n2120 : Tree Nat := .node 4 s0_n2119 s0_n1961
theorem s0_p1232 (x : Nat → Bool) : add (s0_n1401.eval x) (bn610.eval x) = (s0_n2120.eval x) := merge add true true true (x 4) (s0_n1190.eval x) (s0_n1177.eval x) (bn609.eval x) (bn423.eval x) (s0_n2119.eval x) (s0_n1961.eval x) (s0_p1231 x) (s0_p1039 x)
def s0_n2121 : Tree Nat := .node 1 s0_n1971 s0_n1453
theorem s0_p1233 (x : Nat → Bool) : add (s0_n1402.eval x) (bn337.eval x) = (s0_n2121.eval x) := merge add true false true (x 1) (s0_n1178.eval x) (s0_n1116.eval x) (bn337.eval x) (bn337.eval x) (s0_n1971.eval x) (s0_n1453.eval x) (s0_p1055 x) (s0_p369 x)
theorem s0_p1234 (x : Nat → Bool) : add (s0_n1192.eval x) (bn388.eval x) = (s0_n1446.eval x) := merge add true true false (x 0) (s0_n1114.eval x) (s0_n1127.eval x) (bn24.eval x) (bn50.eval x) (s0_n1446.eval x) (s0_n1446.eval x) (s0_p657 x) (s0_p655 x)
def s0_n2122 : Tree Nat := .node 1 s0_n1446 s0_n1558
theorem s0_p1235 (x : Nat → Bool) : add (s0_n1403.eval x) (bn388.eval x) = (s0_n2122.eval x) := merge add true false true (x 1) (s0_n1192.eval x) (s0_n1118.eval x) (bn388.eval x) (bn388.eval x) (s0_n1446.eval x) (s0_n1558.eval x) (s0_p1234 x) (s0_p537 x)
def s0_n2123 : Tree Nat := .node 2 s0_n2121 s0_n2122
theorem s0_p1236 (x : Nat → Bool) : add (s0_n1404.eval x) (bn521.eval x) = (s0_n2123.eval x) := merge add true true true (x 2) (s0_n1402.eval x) (s0_n1403.eval x) (bn337.eval x) (bn388.eval x) (s0_n2121.eval x) (s0_n2122.eval x) (s0_p1233 x) (s0_p1235 x)
def s0_n2124 : Tree Nat := .node 3 s0_n1886 s0_n2123
theorem s0_p1237 (x : Nat → Bool) : add (s0_n1405.eval x) (bn521.eval x) = (s0_n2124.eval x) := merge add true false true (x 3) (s0_n1144.eval x) (s0_n1404.eval x) (bn521.eval x) (bn521.eval x) (s0_n1886.eval x) (s0_n2123.eval x) (s0_p947 x) (s0_p1236 x)
def s0_n2125 : Tree Nat := .node 4 s0_n1970 s0_n2124
theorem s0_p1238 (x : Nat → Bool) : add (s0_n1406.eval x) (bn521.eval x) = (s0_n2125.eval x) := merge add true false true (x 4) (s0_n1170.eval x) (s0_n1405.eval x) (bn521.eval x) (bn521.eval x) (s0_n1970.eval x) (s0_n2124.eval x) (s0_p1053 x) (s0_p1237 x)
def s0_n2126 : Tree Nat := .node 5 s0_n2120 s0_n2125
theorem s0_p1239 (x : Nat → Bool) : add (s0_n1407.eval x) (bn611.eval x) = (s0_n2126.eval x) := merge add true true true (x 5) (s0_n1401.eval x) (s0_n1406.eval x) (bn610.eval x) (bn521.eval x) (s0_n2120.eval x) (s0_n2125.eval x) (s0_p1232 x) (s0_p1238 x)
def s0_n2127 : Tree Nat := .node 1 s0_n1988 s0_n1666
theorem s0_p1240 (x : Nat → Bool) : add (s0_n1225.eval x) (bn526.eval x) = (s0_n2127.eval x) := merge add true true true (x 1) (s0_n1224.eval x) (s0_n1173.eval x) (bn525.eval x) (bn349.eval x) (s0_n1988.eval x) (s0_n1666.eval x) (s0_p1079 x) (s0_p696 x)
def s0_n2128 : Tree Nat := .node 0 s0_n1442 s0_n1126
theorem s0_p1241 (x : Nat → Bool) : add (s0_n1239.eval x) (bn433.eval x) = (s0_n2128.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1186.eval x) (bn21.eval x) (bn79.eval x) (s0_n1442.eval x) (s0_n1126.eval x) (s0_p390 x) (s0_p1227 x)
def s0_n2129 : Tree Nat := .node 1 s0_n1673 s0_n2128
theorem s0_p1242 (x : Nat → Bool) : add (s0_n1240.eval x) (bn434.eval x) = (s0_n2129.eval x) := merge add true true true (x 1) (s0_n1173.eval x) (s0_n1239.eval x) (bn358.eval x) (bn433.eval x) (s0_n1673.eval x) (s0_n2128.eval x) (s0_p707 x) (s0_p1241 x)
def s0_n2130 : Tree Nat := .node 2 s0_n2127 s0_n2129
theorem s0_p1243 (x : Nat → Bool) : add (s0_n1241.eval x) (bn532.eval x) = (s0_n2130.eval x) := merge add true true true (x 2) (s0_n1225.eval x) (s0_n1240.eval x) (bn526.eval x) (bn434.eval x) (s0_n2127.eval x) (s0_n2129.eval x) (s0_p1240 x) (s0_p1242 x)
def s0_n2131 : Tree Nat := .node 3 s0_n2130 s0_n1994
theorem s0_p1244 (x : Nat → Bool) : add (s0_n1242.eval x) (bn612.eval x) = (s0_n2131.eval x) := merge add true true true (x 3) (s0_n1241.eval x) (s0_n1169.eval x) (bn532.eval x) (bn527.eval x) (s0_n2130.eval x) (s0_n1994.eval x) (s0_p1243 x) (s0_p1086 x)
def s0_n2132 : Tree Nat := .node 4 s0_n2131 s0_n1900
theorem s0_p1245 (x : Nat → Bool) : add (s0_n1408.eval x) (bn613.eval x) = (s0_n2132.eval x) := merge add true true true (x 4) (s0_n1242.eval x) (s0_n1147.eval x) (bn612.eval x) (bn527.eval x) (s0_n2131.eval x) (s0_n1900.eval x) (s0_p1244 x) (s0_p962 x)
def s0_n2133 : Tree Nat := .node 5 s0_n1987 s0_n2132
theorem s0_p1246 (x : Nat → Bool) : add (s0_n1409.eval x) (bn614.eval x) = (s0_n2133.eval x) := merge add true true true (x 5) (s0_n1288.eval x) (s0_n1408.eval x) (bn366.eval x) (bn613.eval x) (s0_n1987.eval x) (s0_n2132.eval x) (s0_p1077 x) (s0_p1245 x)
def s0_n2134 : Tree Nat := .node 6 s0_n2126 s0_n2133
theorem s0_p1247 (x : Nat → Bool) : add (s0_n1410.eval x) (bn615.eval x) = (s0_n2134.eval x) := merge add true true true (x 6) (s0_n1407.eval x) (s0_n1409.eval x) (bn611.eval x) (bn614.eval x) (s0_n2126.eval x) (s0_n2133.eval x) (s0_p1239 x) (s0_p1246 x)
def s0_n2135 : Tree Nat := .node 2 s0_n1672 s0_n2129
theorem s0_p1248 (x : Nat → Bool) : add (s0_n1327.eval x) (bn435.eval x) = (s0_n2135.eval x) := merge add true true true (x 2) (s0_n1174.eval x) (s0_n1240.eval x) (bn357.eval x) (bn434.eval x) (s0_n1672.eval x) (s0_n2129.eval x) (s0_p705 x) (s0_p1242 x)
def s0_n2136 : Tree Nat := .node 3 s0_n2135 s0_n1679
theorem s0_p1249 (x : Nat → Bool) : add (s0_n1328.eval x) (bn616.eval x) = (s0_n2136.eval x) := merge add true true true (x 3) (s0_n1327.eval x) (s0_n1137.eval x) (bn435.eval x) (bn360.eval x) (s0_n2135.eval x) (s0_n1679.eval x) (s0_p1248 x) (s0_p715 x)
def s0_n2137 : Tree Nat := .node 4 s0_n2006 s0_n2136
theorem s0_p1250 (x : Nat → Bool) : add (s0_n1411.eval x) (bn617.eval x) = (s0_n2137.eval x) := merge add true true true (x 4) (s0_n1205.eval x) (s0_n1328.eval x) (bn360.eval x) (bn616.eval x) (s0_n2006.eval x) (s0_n2136.eval x) (s0_p1102 x) (s0_p1249 x)
def s0_n2138 : Tree Nat := .node 5 s0_n2137 s0_n2014
theorem s0_p1251 (x : Nat → Bool) : add (s0_n1412.eval x) (bn618.eval x) = (s0_n2138.eval x) := merge add true true true (x 5) (s0_n1411.eval x) (s0_n1237.eval x) (bn617.eval x) (bn527.eval x) (s0_n2137.eval x) (s0_n2014.eval x) (s0_p1250 x) (s0_p1111 x)
def s0_n2139 : Tree Nat := .node 0 s0_n1107 s0_n1126
theorem s0_p1252 (x : Nat → Bool) : add (s0_n1372.eval x) (bn571.eval x) = (s0_n2139.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1186.eval x) (bn3.eval x) (bn79.eval x) (s0_n1107.eval x) (s0_n1126.eval x) (s0_p5 x) (s0_p1227 x)
def s0_n2140 : Tree Nat := .node 1 s0_n1519 s0_n2139
theorem s0_p1253 (x : Nat → Bool) : add (s0_n1373.eval x) (bn572.eval x) = (s0_n2140.eval x) := merge add true true true (x 1) (s0_n1108.eval x) (s0_n1372.eval x) (bn371.eval x) (bn571.eval x) (s0_n1519.eval x) (s0_n2139.eval x) (s0_p505 x) (s0_p1252 x)
def s0_n2141 : Tree Nat := .node 2 s0_n1723 s0_n2140
theorem s0_p1254 (x : Nat → Bool) : add (s0_n1374.eval x) (bn573.eval x) = (s0_n2141.eval x) := merge add true true true (x 2) (s0_n1143.eval x) (s0_n1373.eval x) (bn369.eval x) (bn572.eval x) (s0_n1723.eval x) (s0_n2140.eval x) (s0_p766 x) (s0_p1253 x)
def s0_n2142 : Tree Nat := .node 0 s0_n1097 s0_n1153
theorem s0_p1255 (x : Nat → Bool) : add (s0_n1375.eval x) (bn371.eval x) = (s0_n2142.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1153.eval x) (bn3.eval x) (bn0.eval x) (s0_n1097.eval x) (s0_n1153.eval x) (s0_p445 x) (s0_p449 x)
def s0_n2143 : Tree Nat := .node 1 s0_n2142 s0_n1546
theorem s0_p1256 (x : Nat → Bool) : add (s0_n1413.eval x) (bn373.eval x) = (s0_n2143.eval x) := merge add true true true (x 1) (s0_n1375.eval x) (s0_n1118.eval x) (bn371.eval x) (bn372.eval x) (s0_n2142.eval x) (s0_n1546.eval x) (s0_p1255 x) (s0_p518 x)
def s0_n2144 : Tree Nat := .node 2 s0_n1543 s0_n2143
theorem s0_p1257 (x : Nat → Bool) : add (s0_n1414.eval x) (bn375.eval x) = (s0_n2144.eval x) := merge add true true true (x 2) (s0_n1145.eval x) (s0_n1413.eval x) (bn369.eval x) (bn373.eval x) (s0_n1543.eval x) (s0_n2143.eval x) (s0_p514 x) (s0_p1256 x)
def s0_n2145 : Tree Nat := .node 3 s0_n2141 s0_n2144
theorem s0_p1258 (x : Nat → Bool) : add (s0_n1415.eval x) (bn619.eval x) = (s0_n2145.eval x) := merge add true true true (x 3) (s0_n1374.eval x) (s0_n1414.eval x) (bn573.eval x) (bn375.eval x) (s0_n2141.eval x) (s0_n2144.eval x) (s0_p1254 x) (s0_p1257 x)
def s0_n2146 : Tree Nat := .node 4 s0_n1722 s0_n2145
theorem s0_p1259 (x : Nat → Bool) : add (s0_n1416.eval x) (bn620.eval x) = (s0_n2146.eval x) := merge add true true true (x 4) (s0_n1232.eval x) (s0_n1415.eval x) (bn375.eval x) (bn619.eval x) (s0_n1722.eval x) (s0_n2145.eval x) (s0_p765 x) (s0_p1258 x)
def s0_n2147 : Tree Nat := .node 5 s0_n1848 s0_n2146
theorem s0_p1260 (x : Nat → Bool) : add (s0_n1417.eval x) (bn621.eval x) = (s0_n2147.eval x) := merge add true true true (x 5) (s0_n1288.eval x) (s0_n1416.eval x) (bn375.eval x) (bn620.eval x) (s0_n1848.eval x) (s0_n2146.eval x) (s0_p906 x) (s0_p1259 x)
def s0_n2148 : Tree Nat := .node 6 s0_n2138 s0_n2147
theorem s0_p1261 (x : Nat → Bool) : add (s0_n1418.eval x) (bn622.eval x) = (s0_n2148.eval x) := merge add true true true (x 6) (s0_n1412.eval x) (s0_n1417.eval x) (bn618.eval x) (bn621.eval x) (s0_n2138.eval x) (s0_n2147.eval x) (s0_p1251 x) (s0_p1260 x)
def s0_n2149 : Tree Nat := .node 7 s0_n2134 s0_n2148
theorem s0_p1262 (x : Nat → Bool) : add (s0_n1419.eval x) (bn623.eval x) = (s0_n2149.eval x) := merge add true true true (x 7) (s0_n1410.eval x) (s0_n1418.eval x) (bn615.eval x) (bn622.eval x) (s0_n2134.eval x) (s0_n2148.eval x) (s0_p1247 x) (s0_p1261 x)
def s0_n2150 : Tree Nat := .node 1 bn2 s0_n1951
theorem s0_p1263 (x : Nat → Bool) : add (s0_n1160.eval x) (bn386.eval x) = (s0_n2150.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn385.eval x) (bn337.eval x) (bn2.eval x) (s0_n1951.eval x) (s0_p1136 x) (s0_p1025 x)
def s0_n2151 : Tree Nat := .node 1 s0_n1963 s0_n2116
theorem s0_p1264 (x : Nat → Bool) : add (s0_n1275.eval x) (bn475.eval x) = (s0_n2151.eval x) := merge add true true true (x 1) (s0_n1159.eval x) (s0_n1187.eval x) (bn387.eval x) (bn133.eval x) (s0_n1963.eval x) (s0_n2116.eval x) (s0_p1146 x) (s0_p1228 x)
def s0_n2152 : Tree Nat := .node 2 s0_n2150 s0_n2151
theorem s0_p1265 (x : Nat → Bool) : add (s0_n1276.eval x) (bn476.eval x) = (s0_n2152.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1275.eval x) (bn386.eval x) (bn475.eval x) (s0_n2150.eval x) (s0_n2151.eval x) (s0_p1263 x) (s0_p1264 x)
def s0_n2153 : Tree Nat := .node 3 s0_n2040 s0_n2152
theorem s0_p1266 (x : Nat → Bool) : add (s0_n1277.eval x) (bn624.eval x) = (s0_n2153.eval x) := merge add true true true (x 3) (s0_n1204.eval x) (s0_n1276.eval x) (bn390.eval x) (bn476.eval x) (s0_n2040.eval x) (s0_n2152.eval x) (s0_p1142 x) (s0_p1265 x)
def s0_n2154 : Tree Nat := .node 4 s0_n2153 s0_n2048
theorem s0_p1267 (x : Nat → Bool) : add (s0_n1420.eval x) (bn625.eval x) = (s0_n2154.eval x) := merge add true true true (x 4) (s0_n1277.eval x) (s0_n1177.eval x) (bn624.eval x) (bn390.eval x) (s0_n2153.eval x) (s0_n2048.eval x) (s0_p1266 x) (s0_p1155 x)
def s0_n2155 : Tree Nat := .node 0 s0_n1249 s0_n1452
theorem s0_p1268 (x : Nat → Bool) : add (s0_n1279.eval x) (bn337.eval x) = (s0_n2155.eval x) := merge add true true true (x 0) (s0_n1249.eval x) (s0_n1115.eval x) (bn0.eval x) (bn24.eval x) (s0_n1249.eval x) (s0_n1452.eval x) (s0_p986 x) (s0_p368 x)
def s0_n2156 : Tree Nat := .node 1 s0_n1707 s0_n2155
theorem s0_p1269 (x : Nat → Bool) : add (s0_n1421.eval x) (bn386.eval x) = (s0_n2156.eval x) := merge add true true true (x 1) (s0_n1142.eval x) (s0_n1279.eval x) (bn385.eval x) (bn337.eval x) (s0_n1707.eval x) (s0_n2155.eval x) (s0_p991 x) (s0_p1268 x)
def s0_n2157 : Tree Nat := .node 2 s0_n2156 s0_n1559
theorem s0_p1270 (x : Nat → Bool) : add (s0_n1422.eval x) (bn390.eval x) = (s0_n2157.eval x) := merge add true true true (x 2) (s0_n1421.eval x) (s0_n1119.eval x) (bn386.eval x) (bn389.eval x) (s0_n2156.eval x) (s0_n1559.eval x) (s0_p1269 x) (s0_p538 x)
def s0_n2158 : Tree Nat := .node 3 s0_n1926 s0_n2157
theorem s0_p1271 (x : Nat → Bool) : add (s0_n1423.eval x) (bn390.eval x) = (s0_n2158.eval x) := merge add true false true (x 3) (s0_n1144.eval x) (s0_n1422.eval x) (bn390.eval x) (bn390.eval x) (s0_n1926.eval x) (s0_n2157.eval x) (s0_p993 x) (s0_p1270 x)
def s0_n2159 : Tree Nat := .node 4 s0_n2054 s0_n2158
theorem s0_p1272 (x : Nat → Bool) : add (s0_n1424.eval x) (bn390.eval x) = (s0_n2159.eval x) := merge add true false true (x 4) (s0_n1170.eval x) (s0_n1423.eval x) (bn390.eval x) (bn390.eval x) (s0_n2054.eval x) (s0_n2158.eval x) (s0_p1163 x) (s0_p1271 x)
def s0_n2160 : Tree Nat := .node 5 s0_n2154 s0_n2159
theorem s0_p1273 (x : Nat → Bool) : add (s0_n1425.eval x) (bn626.eval x) = (s0_n2160.eval x) := merge add true true true (x 5) (s0_n1420.eval x) (s0_n1424.eval x) (bn625.eval x) (bn390.eval x) (s0_n2154.eval x) (s0_n2159.eval x) (s0_p1267 x) (s0_p1272 x)
def s0_n2161 : Tree Nat := .node 0 s0_n1114 s0_n1126
theorem s0_p1274 (x : Nat → Bool) : add (s0_n1239.eval x) (bn266.eval x) = (s0_n2161.eval x) := merge add true true true (x 0) (s0_n1114.eval x) (s0_n1186.eval x) (bn0.eval x) (bn79.eval x) (s0_n1114.eval x) (s0_n1126.eval x) (s0_p367 x) (s0_p1227 x)
def s0_n2162 : Tree Nat := .node 1 s0_n1470 s0_n2161
theorem s0_p1275 (x : Nat → Bool) : add (s0_n1299.eval x) (bn504.eval x) = (s0_n2162.eval x) := merge add true true true (x 1) (s0_n1134.eval x) (s0_n1239.eval x) (bn351.eval x) (bn266.eval x) (s0_n1470.eval x) (s0_n2161.eval x) (s0_p399 x) (s0_p1274 x)
def s0_n2163 : Tree Nat := .node 2 s0_n1757 s0_n2162
theorem s0_p1276 (x : Nat → Bool) : add (s0_n1300.eval x) (bn602.eval x) = (s0_n2163.eval x) := merge add true true true (x 2) (s0_n1168.eval x) (s0_n1299.eval x) (bn399.eval x) (bn504.eval x) (s0_n1757.eval x) (s0_n2162.eval x) (s0_p809 x) (s0_p1275 x)
def s0_n2164 : Tree Nat := .node 3 s0_n2066 s0_n2163
theorem s0_p1277 (x : Nat → Bool) : add (s0_n1301.eval x) (bn603.eval x) = (s0_n2164.eval x) := merge add true true true (x 3) (s0_n1231.eval x) (s0_n1300.eval x) (bn400.eval x) (bn602.eval x) (s0_n2066.eval x) (s0_n2163.eval x) (s0_p1177 x) (s0_p1276 x)
def s0_n2165 : Tree Nat := .node 4 s0_n2164 s0_n1582
theorem s0_p1278 (x : Nat → Bool) : add (s0_n1426.eval x) (bn627.eval x) = (s0_n2165.eval x) := merge add true true true (x 4) (s0_n1301.eval x) (s0_n1147.eval x) (bn603.eval x) (bn400.eval x) (s0_n2164.eval x) (s0_n1582.eval x) (s0_p1277 x) (s0_p570 x)
def s0_n2166 : Tree Nat := .node 5 s0_n2068 s0_n2165
theorem s0_p1279 (x : Nat → Bool) : add (s0_n1427.eval x) (bn628.eval x) = (s0_n2166.eval x) := merge add true true true (x 5) (s0_n1288.eval x) (s0_n1426.eval x) (bn400.eval x) (bn627.eval x) (s0_n2068.eval x) (s0_n2165.eval x) (s0_p1179 x) (s0_p1278 x)
def s0_n2167 : Tree Nat := .node 6 s0_n2160 s0_n2166
theorem s0_p1280 (x : Nat → Bool) : add (s0_n1428.eval x) (bn629.eval x) = (s0_n2167.eval x) := merge add true true true (x 6) (s0_n1425.eval x) (s0_n1427.eval x) (bn626.eval x) (bn628.eval x) (s0_n2160.eval x) (s0_n2166.eval x) (s0_p1273 x) (s0_p1279 x)
def s0_n2168 : Tree Nat := .node 2 s0_n1567 s0_n2162
theorem s0_p1281 (x : Nat → Bool) : add (s0_n1394.eval x) (bn505.eval x) = (s0_n2168.eval x) := merge add true true true (x 2) (s0_n1135.eval x) (s0_n1299.eval x) (bn393.eval x) (bn504.eval x) (s0_n1567.eval x) (s0_n2162.eval x) (s0_p547 x) (s0_p1275 x)
def s0_n2169 : Tree Nat := .node 3 s0_n1748 s0_n2168
theorem s0_p1282 (x : Nat → Bool) : add (s0_n1395.eval x) (bn506.eval x) = (s0_n2169.eval x) := merge add true true true (x 3) (s0_n1176.eval x) (s0_n1394.eval x) (bn396.eval x) (bn505.eval x) (s0_n1748.eval x) (s0_n2168.eval x) (s0_p800 x) (s0_p1281 x)
def s0_n2170 : Tree Nat := .node 4 s0_n1745 s0_n2169
theorem s0_p1283 (x : Nat → Bool) : add (s0_n1429.eval x) (bn507.eval x) = (s0_n2170.eval x) := merge add true true true (x 4) (s0_n1205.eval x) (s0_n1395.eval x) (bn396.eval x) (bn506.eval x) (s0_n1745.eval x) (s0_n2169.eval x) (s0_p797 x) (s0_p1282 x)
def s0_n2171 : Tree Nat := .node 5 s0_n2170 s0_n1760
theorem s0_p1284 (x : Nat → Bool) : add (s0_n1430.eval x) (bn630.eval x) = (s0_n2171.eval x) := merge add true true true (x 5) (s0_n1429.eval x) (s0_n1237.eval x) (bn507.eval x) (bn400.eval x) (s0_n2170.eval x) (s0_n1760.eval x) (s0_p1283 x) (s0_p812 x)
def s0_n2172 : Tree Nat := .node 0 bn70 s0_n1114
theorem s0_p1285 (x : Nat → Bool) : add (s0_n1096.eval x) (bn412.eval x) = (s0_n2172.eval x) := merge add true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn70.eval x) (bn9.eval x) (bn70.eval x) (s0_n1114.eval x) (s0_p86 x) (s0_p13 x)
def s0_n2173 : Tree Nat := .node 1 s0_n2172 s0_n1762
theorem s0_p1286 (x : Nat → Bool) : add (s0_n1220.eval x) (bn631.eval x) = (s0_n2173.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1219.eval x) (bn412.eval x) (bn404.eval x) (s0_n2172.eval x) (s0_n1762.eval x) (s0_p1285 x) (s0_p815 x)
def s0_n2174 : Tree Nat := .node 0 s0_n1446 s0_n1155
theorem s0_p1287 (x : Nat → Bool) : add (s0_n1156.eval x) (bn632.eval x) = (s0_n2174.eval x) := merge add true true true (x 0) (s0_n1124.eval x) (s0_n1155.eval x) (bn21.eval x) (bn0.eval x) (s0_n1446.eval x) (s0_n1155.eval x) (s0_p681 x) (s0_p589 x)
def s0_n2175 : Tree Nat := .node 1 s0_n1764 s0_n2174
theorem s0_p1288 (x : Nat → Bool) : add (s0_n1221.eval x) (bn633.eval x) = (s0_n2175.eval x) := merge add true true true (x 1) (s0_n1219.eval x) (s0_n1156.eval x) (bn406.eval x) (bn632.eval x) (s0_n1764.eval x) (s0_n2174.eval x) (s0_p818 x) (s0_p1287 x)
def s0_n2176 : Tree Nat := .node 2 s0_n2173 s0_n2175
theorem s0_p1289 (x : Nat → Bool) : add (s0_n1222.eval x) (bn634.eval x) = (s0_n2176.eval x) := merge add true true true (x 2) (s0_n1220.eval x) (s0_n1221.eval x) (bn631.eval x) (bn633.eval x) (s0_n2173.eval x) (s0_n2175.eval x) (s0_p1286 x) (s0_p1288 x)
def s0_n2177 : Tree Nat := .node 1 s0_n2019 s0_n1589
theorem s0_p1290 (x : Nat → Bool) : add (s0_n1160.eval x) (bn635.eval x) = (s0_n2177.eval x) := merge add true true true (x 1) (s0_n1096.eval x) (s0_n1159.eval x) (bn561.eval x) (bn404.eval x) (s0_n2019.eval x) (s0_n1589.eval x) (s0_p1116 x) (s0_p585 x)
def s0_n2178 : Tree Nat := .node 2 s0_n2177 s0_n1593
theorem s0_p1291 (x : Nat → Bool) : add (s0_n1162.eval x) (bn636.eval x) = (s0_n2178.eval x) := merge add true true true (x 2) (s0_n1160.eval x) (s0_n1161.eval x) (bn635.eval x) (bn408.eval x) (s0_n2177.eval x) (s0_n1593.eval x) (s0_p1290 x) (s0_p591 x)
def s0_n2179 : Tree Nat := .node 3 s0_n2176 s0_n2178
theorem s0_p1292 (x : Nat → Bool) : add (s0_n1223.eval x) (bn637.eval x) = (s0_n2179.eval x) := merge add true true true (x 3) (s0_n1222.eval x) (s0_n1162.eval x) (bn634.eval x) (bn636.eval x) (s0_n2176.eval x) (s0_n2178.eval x) (s0_p1289 x) (s0_p1291 x)
def s0_n2180 : Tree Nat := .node 4 s0_n2179 s0_n1777
theorem s0_p1293 (x : Nat → Bool) : add (s0_n1288.eval x) (bn638.eval x) = (s0_n2180.eval x) := merge add true true true (x 4) (s0_n1223.eval x) (s0_n1232.eval x) (bn637.eval x) (bn410.eval x) (s0_n2179.eval x) (s0_n1777.eval x) (s0_p1292 x) (s0_p832 x)
def s0_n2181 : Tree Nat := .node 0 s0_n1153 s0_n1110
theorem s0_p1294 (x : Nat → Bool) : add (s0_n1111.eval x) (bn639.eval x) = (s0_n2181.eval x) := merge add true true true (x 0) (s0_n1097.eval x) (s0_n1110.eval x) (bn48.eval x) (bn0.eval x) (s0_n1153.eval x) (s0_n1110.eval x) (s0_p58 x) (s0_p558 x)
def s0_n2182 : Tree Nat := .node 1 s0_n1622 s0_n2181
theorem s0_p1295 (x : Nat → Bool) : add (s0_n1112.eval x) (bn640.eval x) = (s0_n2182.eval x) := merge add true true true (x 1) (s0_n1108.eval x) (s0_n1111.eval x) (bn406.eval x) (bn639.eval x) (s0_n1622.eval x) (s0_n2181.eval x) (s0_p630 x) (s0_p1294 x)
def s0_n2183 : Tree Nat := .node 2 s0_n1621 s0_n2182
theorem s0_p1296 (x : Nat → Bool) : add (s0_n1144.eval x) (bn641.eval x) = (s0_n2183.eval x) := merge add true true true (x 2) (s0_n1143.eval x) (s0_n1112.eval x) (bn404.eval x) (bn640.eval x) (s0_n1621.eval x) (s0_n2182.eval x) (s0_p628 x) (s0_p1295 x)
def s0_n2184 : Tree Nat := .node 0 s0_n1695 s0_n1155
theorem s0_p1297 (x : Nat → Bool) : add (s0_n1351.eval x) (bn642.eval x) = (s0_n2184.eval x) := merge add true true true (x 0) (bn103.eval x) (s0_n1104.eval x) (bn103.eval x) (bn9.eval x) (s0_n1695.eval x) (s0_n1155.eval x) (s0_p731 x) (s0_p624 x)
def s0_n2185 : Tree Nat := .node 1 s0_n2184 s0_n1779
theorem s0_p1298 (x : Nat → Bool) : add (s0_n1431.eval x) (bn643.eval x) = (s0_n2185.eval x) := merge add true true true (x 1) (s0_n1351.eval x) (s0_n1116.eval x) (bn642.eval x) (bn404.eval x) (s0_n2184.eval x) (s0_n1779.eval x) (s0_p1297 x) (s0_p834 x)
def s0_n2186 : Tree Nat := .node 2 s0_n2185 s0_n1632
theorem s0_p1299 (x : Nat → Bool) : add (s0_n1432.eval x) (bn644.eval x) = (s0_n2186.eval x) := merge add true true true (x 2) (s0_n1431.eval x) (s0_n1119.eval x) (bn643.eval x) (bn408.eval x) (s0_n2185.eval x) (s0_n1632.eval x) (s0_p1298 x) (s0_p641 x)
def s0_n2187 : Tree Nat := .node 3 s0_n2183 s0_n2186
theorem s0_p1300 (x : Nat → Bool) : add (s0_n1433.eval x) (bn645.eval x) = (s0_n2187.eval x) := merge add true true true (x 3) (s0_n1144.eval x) (s0_n1432.eval x) (bn641.eval x) (bn644.eval x) (s0_n2183.eval x) (s0_n2186.eval x) (s0_p1296 x) (s0_p1299 x)
def s0_n2188 : Tree Nat := .node 4 s0_n1777 s0_n2187
theorem s0_p1301 (x : Nat → Bool) : add (s0_n1434.eval x) (bn646.eval x) = (s0_n2188.eval x) := merge add true true true (x 4) (s0_n1232.eval x) (s0_n1433.eval x) (bn410.eval x) (bn645.eval x) (s0_n1777.eval x) (s0_n2187.eval x) (s0_p832 x) (s0_p1300 x)
def s0_n2189 : Tree Nat := .node 5 s0_n2180 s0_n2188
theorem s0_p1302 (x : Nat → Bool) : add (s0_n1435.eval x) (bn647.eval x) = (s0_n2189.eval x) := merge add true true true (x 5) (s0_n1288.eval x) (s0_n1434.eval x) (bn638.eval x) (bn646.eval x) (s0_n2180.eval x) (s0_n2188.eval x) (s0_p1293 x) (s0_p1301 x)
def s0_n2190 : Tree Nat := .node 6 s0_n2171 s0_n2189
theorem s0_p1303 (x : Nat → Bool) : add (s0_n1436.eval x) (bn648.eval x) = (s0_n2190.eval x) := merge add true true true (x 6) (s0_n1430.eval x) (s0_n1435.eval x) (bn630.eval x) (bn647.eval x) (s0_n2171.eval x) (s0_n2189.eval x) (s0_p1284 x) (s0_p1302 x)
def s0_n2191 : Tree Nat := .node 7 s0_n2167 s0_n2190
theorem s0_p1304 (x : Nat → Bool) : add (s0_n1437.eval x) (bn649.eval x) = (s0_n2191.eval x) := merge add true true true (x 7) (s0_n1428.eval x) (s0_n1436.eval x) (bn629.eval x) (bn648.eval x) (s0_n2167.eval x) (s0_n2190.eval x) (s0_p1280 x) (s0_p1303 x)
def s0_n2192 : Tree Nat := .node 8 s0_n2149 s0_n2191
theorem s0_p1305 (x : Nat → Bool) : add (s0_n1438.eval x) (bn650.eval x) = (s0_n2192.eval x) := merge add true true true (x 8) (s0_n1419.eval x) (s0_n1437.eval x) (bn623.eval x) (bn649.eval x) (s0_n2149.eval x) (s0_n2191.eval x) (s0_p1262 x) (s0_p1304 x)
def s0_n2193 : Tree Nat := .node 9 s0_n2114 s0_n2192
theorem s0_p1306 (x : Nat → Bool) : add (s0_n1439.eval x) (bn651.eval x) = (s0_n2193.eval x) := merge add true true true (x 9) (s0_n1400.eval x) (s0_n1438.eval x) (bn608.eval x) (bn650.eval x) (s0_n2114.eval x) (s0_n2192.eval x) (s0_p1225 x) (s0_p1305 x)
def s0_n2194 : Tree Nat := .node 10 s0_n2085 s0_n2193
theorem s0_p1307 (x : Nat → Bool) : add (s0_n1440.eval x) (bn652.eval x) = (s0_n2194.eval x) := merge add true true true (x 10) (s0_n1384.eval x) (s0_n1439.eval x) (bn593.eval x) (bn651.eval x) (s0_n2085.eval x) (s0_n2193.eval x) (s0_p1196 x) (s0_p1306 x)
def s0_n2195 : Tree Nat := .node 11 s0_n1880 s0_n2194
theorem s0_p1308 (x : Nat → Bool) : add (s0_n1441.eval x) (bn653.eval x) = (s0_n2195.eval x) := merge add true true true (x 11) (s0_n1308.eval x) (s0_n1440.eval x) (bn520.eval x) (bn652.eval x) (s0_n1880.eval x) (s0_n2194.eval x) (s0_p938 x) (s0_p1307 x)
def s0_n2196 : Tree Nat := .leaf (1)
theorem s0_p1309 (x : Nat → Bool) : badStar (bn0.eval x) (bn0.eval x) = (s0_n2196.eval x) := rfl
theorem s0_p1310 (x : Nat → Bool) : badStar (s0_n1095.eval x) (bn0.eval x) = (s0_n2196.eval x) := rfl
theorem s0_p1311 (x : Nat → Bool) : badStar (s0_n1096.eval x) (bn0.eval x) = (s0_n2196.eval x) := merge badStar true false false (x 0) (bn0.eval x) (s0_n1095.eval x) (bn0.eval x) (bn0.eval x) (s0_n2196.eval x) (s0_n2196.eval x) (s0_p1309 x) (s0_p1310 x)
theorem s0_p1312 (x : Nat → Bool) : badStar (s0_n1097.eval x) (bn0.eval x) = (bn0.eval x) := rfl
def s0_n2197 : Tree Nat := .node 0 s0_n2196 bn0
theorem s0_p1313 (x : Nat → Bool) : badStar (s0_n1098.eval x) (bn0.eval x) = (s0_n2197.eval x) := merge badStar true false true (x 0) (s0_n1095.eval x) (s0_n1097.eval x) (bn0.eval x) (bn0.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1310 x) (s0_p1312 x)
def s0_n2198 : Tree Nat := .node 1 s0_n2196 s0_n2197
theorem s0_p1314 (x : Nat → Bool) : badStar (s0_n1099.eval x) (bn0.eval x) = (s0_n2198.eval x) := merge badStar true false true (x 1) (s0_n1096.eval x) (s0_n1098.eval x) (bn0.eval x) (bn0.eval x) (s0_n2196.eval x) (s0_n2197.eval x) (s0_p1311 x) (s0_p1313 x)
theorem s0_p1315 (x : Nat → Bool) : badStar (s0_n1100.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p1316 (x : Nat → Bool) : badStar (s0_n1101.eval x) (bn0.eval x) = (bn0.eval x) := merge badStar true false false (x 0) (s0_n1097.eval x) (s0_n1100.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1312 x) (s0_p1315 x)
def s0_n2199 : Tree Nat := .node 1 s0_n2197 bn0
theorem s0_p1317 (x : Nat → Bool) : badStar (s0_n1102.eval x) (bn0.eval x) = (s0_n2199.eval x) := merge badStar true false true (x 1) (s0_n1098.eval x) (s0_n1101.eval x) (bn0.eval x) (bn0.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1313 x) (s0_p1316 x)
def s0_n2200 : Tree Nat := .node 2 s0_n2198 s0_n2199
theorem s0_p1318 (x : Nat → Bool) : badStar (s0_n1103.eval x) (bn0.eval x) = (s0_n2200.eval x) := merge badStar true false true (x 2) (s0_n1099.eval x) (s0_n1102.eval x) (bn0.eval x) (bn0.eval x) (s0_n2198.eval x) (s0_n2199.eval x) (s0_p1314 x) (s0_p1317 x)
theorem s0_p1319 (x : Nat → Bool) : badStar (s0_n1442.eval x) (bn45.eval x) = (bn0.eval x) := rfl
theorem s0_p1320 (x : Nat → Bool) : badStar (s0_n1443.eval x) (bn336.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1442.eval x) (bn0.eval x) (bn45.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1319 x)
theorem s0_p1321 (x : Nat → Bool) : badStar (s0_n1106.eval x) (bn45.eval x) = (bn0.eval x) := rfl
theorem s0_p1322 (x : Nat → Bool) : badStar (s0_n1097.eval x) (bn50.eval x) = (bn0.eval x) := rfl
theorem s0_p1323 (x : Nat → Bool) : badStar (s0_n1444.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1097.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1321 x) (s0_p1322 x)
theorem s0_p1324 (x : Nat → Bool) : badStar (s0_n1445.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1444.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1320 x) (s0_p1323 x)
theorem s0_p1325 (x : Nat → Bool) : badStar (s0_n1446.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p1326 (x : Nat → Bool) : badStar (s0_n1104.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1327 (x : Nat → Bool) : badStar (s0_n1447.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1104.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1325 x) (s0_p1326 x)
theorem s0_p1328 (x : Nat → Bool) : badStar (s0_n1153.eval x) (bn48.eval x) = (bn0.eval x) := rfl
theorem s0_p1329 (x : Nat → Bool) : badStar (s0_n1448.eval x) (bn50.eval x) = (bn0.eval x) := rfl
theorem s0_p1330 (x : Nat → Bool) : badStar (s0_n1449.eval x) (bn340.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1153.eval x) (s0_n1448.eval x) (bn48.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1328 x) (s0_p1329 x)
theorem s0_p1331 (x : Nat → Bool) : badStar (s0_n1450.eval x) (bn655.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1447.eval x) (s0_n1449.eval x) (bn337.eval x) (bn340.eval x) (bn0.eval x) (bn0.eval x) (s0_p1327 x) (s0_p1330 x)
def s0_n2201 : Tree Nat := .node 2 s0_n2199 bn0
theorem s0_p1332 (x : Nat → Bool) : badStar (s0_n1451.eval x) (bn656.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1445.eval x) (s0_n1450.eval x) (bn654.eval x) (bn655.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1324 x) (s0_p1331 x)
theorem s0_p1333 (x : Nat → Bool) : badStar (s0_n1114.eval x) (bn45.eval x) = (bn0.eval x) := rfl
theorem s0_p1334 (x : Nat → Bool) : badStar (s0_n1452.eval x) (bn50.eval x) = (bn0.eval x) := rfl
theorem s0_p1335 (x : Nat → Bool) : badStar (s0_n1453.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1452.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1333 x) (s0_p1334 x)
theorem s0_p1336 (x : Nat → Bool) : badStar (s0_n1454.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1453.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1320 x) (s0_p1335 x)
theorem s0_p1337 (x : Nat → Bool) : badStar (s0_n1106.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p1338 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1339 (x : Nat → Bool) : badStar (s0_n1455.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1127.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1337 x) (s0_p1338 x)
theorem s0_p1340 (x : Nat → Bool) : badStar (s0_n1456.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1341 (x : Nat → Bool) : badStar (s0_n1186.eval x) (bn79.eval x) = (bn0.eval x) := rfl
theorem s0_p1342 (x : Nat → Bool) : badStar (s0_n1457.eval x) (bn133.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1186.eval x) (bn24.eval x) (bn79.eval x) (bn0.eval x) (bn0.eval x) (s0_p1340 x) (s0_p1341 x)
theorem s0_p1343 (x : Nat → Bool) : badStar (s0_n1458.eval x) (bn657.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1455.eval x) (s0_n1457.eval x) (bn337.eval x) (bn133.eval x) (bn0.eval x) (bn0.eval x) (s0_p1339 x) (s0_p1342 x)
theorem s0_p1344 (x : Nat → Bool) : badStar (s0_n1459.eval x) (bn658.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1454.eval x) (s0_n1458.eval x) (bn654.eval x) (bn657.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1336 x) (s0_p1343 x)
theorem s0_p1345 (x : Nat → Bool) : badStar (s0_n1460.eval x) (bn659.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1451.eval x) (s0_n1459.eval x) (bn656.eval x) (bn658.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1332 x) (s0_p1344 x)
def s0_n2202 : Tree Nat := .node 4 s0_n2200 s0_n2201
theorem s0_p1346 (x : Nat → Bool) : badStar (s0_n1461.eval x) (bn660.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1460.eval x) (bn0.eval x) (bn659.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p1345 x)
def s0_n2203 : Tree Nat := .node 5 s0_n2200 s0_n2202
theorem s0_p1347 (x : Nat → Bool) : badStar (s0_n1462.eval x) (bn661.eval x) = (s0_n2203.eval x) := merge badStar true true true (x 5) (s0_n1103.eval x) (s0_n1461.eval x) (bn0.eval x) (bn660.eval x) (s0_n2200.eval x) (s0_n2202.eval x) (s0_p1318 x) (s0_p1346 x)
theorem s0_p1348 (x : Nat → Bool) : badStar (s0_n1133.eval x) (bn336.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1106.eval x) (bn0.eval x) (bn45.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1321 x)
theorem s0_p1349 (x : Nat → Bool) : badStar (s0_n1463.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1448.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1321 x) (s0_p1329 x)
theorem s0_p1350 (x : Nat → Bool) : badStar (s0_n1464.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1463.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1348 x) (s0_p1349 x)
theorem s0_p1351 (x : Nat → Bool) : badStar (s0_n1442.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1352 (x : Nat → Bool) : badStar (s0_n1465.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1442.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1325 x) (s0_p1351 x)
theorem s0_p1353 (x : Nat → Bool) : badStar (s0_n1466.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1448.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1351 x) (s0_p1329 x)
theorem s0_p1354 (x : Nat → Bool) : badStar (s0_n1467.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1465.eval x) (s0_n1466.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1352 x) (s0_p1353 x)
theorem s0_p1355 (x : Nat → Bool) : badStar (s0_n1468.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1464.eval x) (s0_n1467.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1350 x) (s0_p1354 x)
theorem s0_p1356 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn50.eval x) = (bn0.eval x) := rfl
theorem s0_p1357 (x : Nat → Bool) : badStar (s0_n1455.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1127.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1321 x) (s0_p1356 x)
theorem s0_p1358 (x : Nat → Bool) : badStar (s0_n1469.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1455.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1320 x) (s0_p1357 x)
theorem s0_p1359 (x : Nat → Bool) : badStar (s0_n1114.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1360 (x : Nat → Bool) : badStar (s0_n1470.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1114.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1325 x) (s0_p1359 x)
theorem s0_p1361 (x : Nat → Bool) : badStar (s0_n1471.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n1466.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1360 x) (s0_p1353 x)
theorem s0_p1362 (x : Nat → Bool) : badStar (s0_n1472.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1469.eval x) (s0_n1471.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1358 x) (s0_p1361 x)
theorem s0_p1363 (x : Nat → Bool) : badStar (s0_n1473.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1468.eval x) (s0_n1472.eval x) (bn663.eval x) (bn663.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1355 x) (s0_p1362 x)
theorem s0_p1364 (x : Nat → Bool) : badStar (s0_n1474.eval x) (bn664.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1473.eval x) (bn0.eval x) (bn663.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p1363 x)
theorem s0_p1365 (x : Nat → Bool) : badStar (s0_n1475.eval x) (bn336.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1114.eval x) (bn0.eval x) (bn45.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1333 x)
theorem s0_p1366 (x : Nat → Bool) : badStar (s0_n1104.eval x) (bn45.eval x) = (bn0.eval x) := rfl
theorem s0_p1367 (x : Nat → Bool) : badStar (s0_n1155.eval x) (bn50.eval x) = (bn0.eval x) := rfl
theorem s0_p1368 (x : Nat → Bool) : badStar (s0_n1476.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1155.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1366 x) (s0_p1367 x)
theorem s0_p1369 (x : Nat → Bool) : badStar (s0_n1477.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1476.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1365 x) (s0_p1368 x)
theorem s0_p1370 (x : Nat → Bool) : badStar (s0_n1124.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p1371 (x : Nat → Bool) : badStar (s0_n1097.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1372 (x : Nat → Bool) : badStar (s0_n1478.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1097.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1370 x) (s0_p1371 x)
theorem s0_p1373 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar false true false (x 0) (s0_n1127.eval x) (s0_n1127.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1338 x) (s0_p1356 x)
theorem s0_p1374 (x : Nat → Bool) : badStar (s0_n1479.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1478.eval x) (s0_n1127.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1372 x) (s0_p1373 x)
theorem s0_p1375 (x : Nat → Bool) : badStar (s0_n1480.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1477.eval x) (s0_n1479.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1369 x) (s0_p1374 x)
theorem s0_p1376 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn45.eval x) = (bn0.eval x) := rfl
theorem s0_p1377 (x : Nat → Bool) : badStar (s0_n1110.eval x) (bn50.eval x) = (bn0.eval x) := rfl
theorem s0_p1378 (x : Nat → Bool) : badStar (s0_n1481.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1127.eval x) (s0_n1110.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1376 x) (s0_p1377 x)
theorem s0_p1379 (x : Nat → Bool) : badStar (s0_n1482.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1481.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1365 x) (s0_p1378 x)
theorem s0_p1380 (x : Nat → Bool) : badStar (s0_n1442.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p1381 (x : Nat → Bool) : badStar (s0_n1452.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1382 (x : Nat → Bool) : badStar (s0_n1483.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1452.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1380 x) (s0_p1381 x)
theorem s0_p1383 (x : Nat → Bool) : badStar (s0_n1107.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1384 (x : Nat → Bool) : badStar (s0_n1107.eval x) (bn50.eval x) = (bn0.eval x) := rfl
theorem s0_p1385 (x : Nat → Bool) : badStar (s0_n1107.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar false true false (x 0) (s0_n1107.eval x) (s0_n1107.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1383 x) (s0_p1384 x)
theorem s0_p1386 (x : Nat → Bool) : badStar (s0_n1484.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1483.eval x) (s0_n1107.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1382 x) (s0_p1385 x)
theorem s0_p1387 (x : Nat → Bool) : badStar (s0_n1485.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1482.eval x) (s0_n1484.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1379 x) (s0_p1386 x)
theorem s0_p1388 (x : Nat → Bool) : badStar (s0_n1486.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1480.eval x) (s0_n1485.eval x) (bn663.eval x) (bn663.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1375 x) (s0_p1387 x)
theorem s0_p1389 (x : Nat → Bool) : badStar (s0_n1487.eval x) (bn664.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1486.eval x) (bn0.eval x) (bn663.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p1388 x)
theorem s0_p1390 (x : Nat → Bool) : badStar (s0_n1488.eval x) (bn664.eval x) = (s0_n2202.eval x) := merge badStar true false false (x 5) (s0_n1474.eval x) (s0_n1487.eval x) (bn664.eval x) (bn664.eval x) (s0_n2202.eval x) (s0_n2202.eval x) (s0_p1364 x) (s0_p1389 x)
def s0_n2204 : Tree Nat := .node 6 s0_n2203 s0_n2202
theorem s0_p1391 (x : Nat → Bool) : badStar (s0_n1489.eval x) (bn665.eval x) = (s0_n2204.eval x) := merge badStar true true true (x 6) (s0_n1462.eval x) (s0_n1488.eval x) (bn661.eval x) (bn664.eval x) (s0_n2203.eval x) (s0_n2202.eval x) (s0_p1347 x) (s0_p1390 x)
theorem s0_p1392 (x : Nat → Bool) : badStar (s0_n1126.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p1393 (x : Nat → Bool) : badStar (s0_n1448.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1394 (x : Nat → Bool) : badStar (s0_n1490.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1448.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p1393 x)
theorem s0_p1395 (x : Nat → Bool) : badStar (s0_n1476.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1155.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1326 x) (s0_p1367 x)
theorem s0_p1396 (x : Nat → Bool) : badStar (s0_n1491.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1476.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1394 x) (s0_p1395 x)
theorem s0_p1397 (x : Nat → Bool) : badStar (s0_n1492.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1097.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1380 x) (s0_p1371 x)
theorem s0_p1398 (x : Nat → Bool) : badStar (s0_n1493.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1492.eval x) (s0_n1127.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1397 x) (s0_p1373 x)
theorem s0_p1399 (x : Nat → Bool) : badStar (s0_n1494.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 2) (s0_n1491.eval x) (s0_n1493.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1396 x) (s0_p1398 x)
theorem s0_p1400 (x : Nat → Bool) : badStar (s0_n1481.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1127.eval x) (s0_n1110.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1338 x) (s0_p1377 x)
theorem s0_p1401 (x : Nat → Bool) : badStar (s0_n1495.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1481.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1394 x) (s0_p1400 x)
theorem s0_p1402 (x : Nat → Bool) : badStar (s0_n1104.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p1403 (x : Nat → Bool) : badStar (s0_n1496.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1452.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1402 x) (s0_p1381 x)
theorem s0_p1404 (x : Nat → Bool) : badStar (s0_n1497.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1496.eval x) (s0_n1107.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1403 x) (s0_p1385 x)
theorem s0_p1405 (x : Nat → Bool) : badStar (s0_n1498.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 2) (s0_n1495.eval x) (s0_n1497.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1401 x) (s0_p1404 x)
theorem s0_p1406 (x : Nat → Bool) : badStar (s0_n1499.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1494.eval x) (s0_n1498.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1399 x) (s0_p1405 x)
def s0_n2205 : Tree Nat := .node 4 s0_n2201 bn0
theorem s0_p1407 (x : Nat → Bool) : badStar (s0_n1500.eval x) (bn666.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1473.eval x) (s0_n1499.eval x) (bn663.eval x) (bn662.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1363 x) (s0_p1406 x)
def s0_n2206 : Tree Nat := .node 5 s0_n2202 s0_n2205
theorem s0_p1408 (x : Nat → Bool) : badStar (s0_n1501.eval x) (bn667.eval x) = (s0_n2206.eval x) := merge badStar true true true (x 5) (s0_n1474.eval x) (s0_n1500.eval x) (bn664.eval x) (bn666.eval x) (s0_n2202.eval x) (s0_n2205.eval x) (s0_p1364 x) (s0_p1407 x)
theorem s0_p1409 (x : Nat → Bool) : badStar (s0_n1492.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1097.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1319 x) (s0_p1322 x)
theorem s0_p1410 (x : Nat → Bool) : badStar (s0_n1502.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1492.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1348 x) (s0_p1409 x)
theorem s0_p1411 (x : Nat → Bool) : badStar (s0_n1503.eval x) (bn543.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1153.eval x) (bn0.eval x) (bn48.eval x) (bn0.eval x) (bn0.eval x) (s0_p1325 x) (s0_p1328 x)
theorem s0_p1412 (x : Nat → Bool) : badStar (s0_n1504.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1448.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1326 x) (s0_p1329 x)
theorem s0_p1413 (x : Nat → Bool) : badStar (s0_n1505.eval x) (bn668.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1503.eval x) (s0_n1504.eval x) (bn543.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1411 x) (s0_p1412 x)
theorem s0_p1414 (x : Nat → Bool) : badStar (s0_n1506.eval x) (bn669.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1502.eval x) (s0_n1505.eval x) (bn654.eval x) (bn668.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1410 x) (s0_p1413 x)
theorem s0_p1415 (x : Nat → Bool) : badStar (s0_n1507.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1444.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1348 x) (s0_p1323 x)
theorem s0_p1416 (x : Nat → Bool) : badStar (s0_n1508.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1114.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p1359 x)
theorem s0_p1417 (x : Nat → Bool) : badStar (s0_n1509.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1508.eval x) (s0_n1504.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1416 x) (s0_p1412 x)
theorem s0_p1418 (x : Nat → Bool) : badStar (s0_n1510.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1507.eval x) (s0_n1509.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1415 x) (s0_p1417 x)
theorem s0_p1419 (x : Nat → Bool) : badStar (s0_n1511.eval x) (bn670.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1506.eval x) (s0_n1510.eval x) (bn669.eval x) (bn663.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1414 x) (s0_p1418 x)
theorem s0_p1420 (x : Nat → Bool) : badStar (s0_n1512.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1104.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p1326 x)
theorem s0_p1421 (x : Nat → Bool) : badStar (s0_n1513.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1155.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1393 x) (s0_p1367 x)
theorem s0_p1422 (x : Nat → Bool) : badStar (s0_n1514.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1512.eval x) (s0_n1513.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1420 x) (s0_p1421 x)
theorem s0_p1423 (x : Nat → Bool) : badStar (s0_n1515.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1127.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1380 x) (s0_p1338 x)
theorem s0_p1424 (x : Nat → Bool) : badStar (s0_n1516.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1127.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1371 x) (s0_p1356 x)
theorem s0_p1425 (x : Nat → Bool) : badStar (s0_n1517.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1515.eval x) (s0_n1516.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1423 x) (s0_p1424 x)
theorem s0_p1426 (x : Nat → Bool) : badStar (s0_n1518.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 2) (s0_n1514.eval x) (s0_n1517.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1422 x) (s0_p1425 x)
theorem s0_p1427 (x : Nat → Bool) : badStar (s0_n1519.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1107.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1393 x) (s0_p1384 x)
theorem s0_p1428 (x : Nat → Bool) : badStar (s0_n1520.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1519.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1394 x) (s0_p1427 x)
theorem s0_p1429 (x : Nat → Bool) : badStar (s0_n1521.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1492.eval x) (s0_n1516.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1397 x) (s0_p1424 x)
theorem s0_p1430 (x : Nat → Bool) : badStar (s0_n1522.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 2) (s0_n1520.eval x) (s0_n1521.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1428 x) (s0_p1429 x)
theorem s0_p1431 (x : Nat → Bool) : badStar (s0_n1523.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1518.eval x) (s0_n1522.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1426 x) (s0_p1430 x)
theorem s0_p1432 (x : Nat → Bool) : badStar (s0_n1524.eval x) (bn671.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1511.eval x) (s0_n1523.eval x) (bn670.eval x) (bn662.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1419 x) (s0_p1431 x)
theorem s0_p1433 (x : Nat → Bool) : badStar (s0_n1105.eval x) (bn336.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1104.eval x) (bn0.eval x) (bn45.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1366 x)
theorem s0_p1434 (x : Nat → Bool) : badStar (s0_n1525.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1155.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1333 x) (s0_p1367 x)
theorem s0_p1435 (x : Nat → Bool) : badStar (s0_n1526.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1105.eval x) (s0_n1525.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1433 x) (s0_p1434 x)
theorem s0_p1436 (x : Nat → Bool) : badStar (s0_n1527.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1127.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1370 x) (s0_p1338 x)
theorem s0_p1437 (x : Nat → Bool) : badStar (s0_n1528.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1527.eval x) (s0_n1516.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1436 x) (s0_p1424 x)
theorem s0_p1438 (x : Nat → Bool) : badStar (s0_n1529.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1526.eval x) (s0_n1528.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1435 x) (s0_p1437 x)
theorem s0_p1439 (x : Nat → Bool) : badStar (s0_n1448.eval x) (bn45.eval x) = (bn0.eval x) := rfl
theorem s0_p1440 (x : Nat → Bool) : badStar (s0_n1530.eval x) (bn336.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1448.eval x) (bn0.eval x) (bn45.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1439 x)
theorem s0_p1441 (x : Nat → Bool) : badStar (s0_n1519.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1107.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1439 x) (s0_p1384 x)
theorem s0_p1442 (x : Nat → Bool) : badStar (s0_n1531.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1530.eval x) (s0_n1519.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1440 x) (s0_p1441 x)
theorem s0_p1443 (x : Nat → Bool) : badStar (s0_n1532.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1531.eval x) (s0_n1521.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1442 x) (s0_p1429 x)
theorem s0_p1444 (x : Nat → Bool) : badStar (s0_n1533.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1529.eval x) (s0_n1532.eval x) (bn663.eval x) (bn663.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1438 x) (s0_p1443 x)
theorem s0_p1445 (x : Nat → Bool) : badStar (s0_n1534.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1456.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p1340 x)
theorem s0_p1446 (x : Nat → Bool) : badStar (s0_n1535.eval x) (bn50.eval x) = (bn0.eval x) := rfl
theorem s0_p1447 (x : Nat → Bool) : badStar (s0_n1536.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1535.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1340 x) (s0_p1446 x)
theorem s0_p1448 (x : Nat → Bool) : badStar (s0_n1537.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1534.eval x) (s0_n1536.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1445 x) (s0_p1447 x)
theorem s0_p1449 (x : Nat → Bool) : badStar (s0_n1448.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p1450 (x : Nat → Bool) : badStar (s0_n1519.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1107.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1449 x) (s0_p1383 x)
theorem s0_p1451 (x : Nat → Bool) : badStar (s0_n1538.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1107.eval x) (s0_n1097.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1383 x) (s0_p1322 x)
theorem s0_p1452 (x : Nat → Bool) : badStar (s0_n1539.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1519.eval x) (s0_n1538.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1450 x) (s0_p1451 x)
theorem s0_p1453 (x : Nat → Bool) : badStar (s0_n1540.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 2) (s0_n1537.eval x) (s0_n1539.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1448 x) (s0_p1452 x)
theorem s0_p1454 (x : Nat → Bool) : badStar (s0_n1541.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1456.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1337 x) (s0_p1340 x)
theorem s0_p1455 (x : Nat → Bool) : badStar (s0_n1155.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1456 (x : Nat → Bool) : badStar (s0_n1100.eval x) (bn50.eval x) = (bn0.eval x) := rfl
theorem s0_p1457 (x : Nat → Bool) : badStar (s0_n1542.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1155.eval x) (s0_n1100.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1455 x) (s0_p1456 x)
theorem s0_p1458 (x : Nat → Bool) : badStar (s0_n1543.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1541.eval x) (s0_n1542.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1454 x) (s0_p1457 x)
theorem s0_p1459 (x : Nat → Bool) : badStar (s0_n1115.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1460 (x : Nat → Bool) : badStar (s0_n1544.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1115.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1312 x) (s0_p1459 x)
theorem s0_p1461 (x : Nat → Bool) : badStar (s0_n1545.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1462 (x : Nat → Bool) : badStar (s0_n1546.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1545.eval x) (s0_n1110.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1461 x) (s0_p1377 x)
theorem s0_p1463 (x : Nat → Bool) : badStar (s0_n1547.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1544.eval x) (s0_n1546.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1460 x) (s0_p1462 x)
theorem s0_p1464 (x : Nat → Bool) : badStar (s0_n1548.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 2) (s0_n1543.eval x) (s0_n1547.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1458 x) (s0_p1463 x)
theorem s0_p1465 (x : Nat → Bool) : badStar (s0_n1549.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1540.eval x) (s0_n1548.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1453 x) (s0_p1464 x)
theorem s0_p1466 (x : Nat → Bool) : badStar (s0_n1550.eval x) (bn666.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1533.eval x) (s0_n1549.eval x) (bn663.eval x) (bn662.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1444 x) (s0_p1465 x)
theorem s0_p1467 (x : Nat → Bool) : badStar (s0_n1551.eval x) (bn672.eval x) = (s0_n2205.eval x) := merge badStar true true false (x 5) (s0_n1524.eval x) (s0_n1550.eval x) (bn671.eval x) (bn666.eval x) (s0_n2205.eval x) (s0_n2205.eval x) (s0_p1432 x) (s0_p1466 x)
def s0_n2207 : Tree Nat := .node 6 s0_n2206 s0_n2205
theorem s0_p1468 (x : Nat → Bool) : badStar (s0_n1552.eval x) (bn673.eval x) = (s0_n2207.eval x) := merge badStar true true true (x 6) (s0_n1501.eval x) (s0_n1551.eval x) (bn667.eval x) (bn672.eval x) (s0_n2206.eval x) (s0_n2205.eval x) (s0_p1408 x) (s0_p1467 x)
def s0_n2208 : Tree Nat := .node 7 s0_n2204 s0_n2207
theorem s0_p1469 (x : Nat → Bool) : badStar (s0_n1553.eval x) (bn674.eval x) = (s0_n2208.eval x) := merge badStar true true true (x 7) (s0_n1489.eval x) (s0_n1552.eval x) (bn665.eval x) (bn673.eval x) (s0_n2204.eval x) (s0_n2207.eval x) (s0_p1391 x) (s0_p1468 x)
theorem s0_p1470 (x : Nat → Bool) : badStar (s0_n1554.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1448.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1359 x) (s0_p1329 x)
theorem s0_p1471 (x : Nat → Bool) : badStar (s0_n1555.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1512.eval x) (s0_n1554.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1420 x) (s0_p1470 x)
theorem s0_p1472 (x : Nat → Bool) : badStar (s0_n1556.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1507.eval x) (s0_n1555.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1415 x) (s0_p1471 x)
theorem s0_p1473 (x : Nat → Bool) : badStar (s0_n1557.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1453.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1348 x) (s0_p1335 x)
theorem s0_p1474 (x : Nat → Bool) : badStar (s0_n1558.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1155.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1340 x) (s0_p1367 x)
theorem s0_p1475 (x : Nat → Bool) : badStar (s0_n1559.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1527.eval x) (s0_n1558.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1436 x) (s0_p1474 x)
theorem s0_p1476 (x : Nat → Bool) : badStar (s0_n1560.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1557.eval x) (s0_n1559.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1473 x) (s0_p1475 x)
theorem s0_p1477 (x : Nat → Bool) : badStar (s0_n1561.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1556.eval x) (s0_n1560.eval x) (bn663.eval x) (bn663.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1472 x) (s0_p1476 x)
theorem s0_p1478 (x : Nat → Bool) : badStar (s0_n1562.eval x) (bn664.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1561.eval x) (bn0.eval x) (bn663.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p1477 x)
theorem s0_p1479 (x : Nat → Bool) : badStar (s0_n1563.eval x) (bn675.eval x) = (s0_n2203.eval x) := merge badStar true true true (x 5) (s0_n1103.eval x) (s0_n1562.eval x) (bn0.eval x) (bn664.eval x) (s0_n2200.eval x) (s0_n2202.eval x) (s0_p1318 x) (s0_p1478 x)
theorem s0_p1480 (x : Nat → Bool) : badStar (s0_n1515.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1127.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1319 x) (s0_p1356 x)
theorem s0_p1481 (x : Nat → Bool) : badStar (s0_n1564.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1515.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1348 x) (s0_p1480 x)
theorem s0_p1482 (x : Nat → Bool) : badStar (s0_n1565.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1465.eval x) (s0_n1554.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1352 x) (s0_p1470 x)
theorem s0_p1483 (x : Nat → Bool) : badStar (s0_n1566.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1564.eval x) (s0_n1565.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1481 x) (s0_p1482 x)
theorem s0_p1484 (x : Nat → Bool) : badStar (s0_n1567.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1492.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1320 x) (s0_p1409 x)
theorem s0_p1485 (x : Nat → Bool) : badStar (s0_n1568.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n1554.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1360 x) (s0_p1470 x)
theorem s0_p1486 (x : Nat → Bool) : badStar (s0_n1569.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1567.eval x) (s0_n1568.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1484 x) (s0_p1485 x)
theorem s0_p1487 (x : Nat → Bool) : badStar (s0_n1570.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1566.eval x) (s0_n1569.eval x) (bn663.eval x) (bn663.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1483 x) (s0_p1486 x)
theorem s0_p1488 (x : Nat → Bool) : badStar (s0_n1571.eval x) (bn664.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1570.eval x) (bn0.eval x) (bn663.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p1487 x)
theorem s0_p1489 (x : Nat → Bool) : badStar (s0_n1097.eval x) (bn45.eval x) = (bn0.eval x) := rfl
theorem s0_p1490 (x : Nat → Bool) : badStar (s0_n1115.eval x) (bn50.eval x) = (bn0.eval x) := rfl
theorem s0_p1491 (x : Nat → Bool) : badStar (s0_n1544.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1115.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1489 x) (s0_p1490 x)
theorem s0_p1492 (x : Nat → Bool) : badStar (s0_n1572.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1530.eval x) (s0_n1544.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1440 x) (s0_p1491 x)
theorem s0_p1493 (x : Nat → Bool) : badStar (s0_n1110.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1494 (x : Nat → Bool) : badStar (s0_n1573.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1110.eval x) (s0_n1107.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1493 x) (s0_p1384 x)
theorem s0_p1495 (x : Nat → Bool) : badStar (s0_n1574.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1496.eval x) (s0_n1573.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1403 x) (s0_p1494 x)
theorem s0_p1496 (x : Nat → Bool) : badStar (s0_n1575.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1572.eval x) (s0_n1574.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1492 x) (s0_p1495 x)
theorem s0_p1497 (x : Nat → Bool) : badStar (s0_n1576.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1532.eval x) (s0_n1575.eval x) (bn663.eval x) (bn663.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1443 x) (s0_p1496 x)
theorem s0_p1498 (x : Nat → Bool) : badStar (s0_n1577.eval x) (bn664.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1576.eval x) (bn0.eval x) (bn663.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p1497 x)
theorem s0_p1499 (x : Nat → Bool) : badStar (s0_n1578.eval x) (bn664.eval x) = (s0_n2202.eval x) := merge badStar true false false (x 5) (s0_n1571.eval x) (s0_n1577.eval x) (bn664.eval x) (bn664.eval x) (s0_n2202.eval x) (s0_n2202.eval x) (s0_p1488 x) (s0_p1498 x)
theorem s0_p1500 (x : Nat → Bool) : badStar (s0_n1579.eval x) (bn676.eval x) = (s0_n2204.eval x) := merge badStar true true true (x 6) (s0_n1563.eval x) (s0_n1578.eval x) (bn675.eval x) (bn664.eval x) (s0_n2203.eval x) (s0_n2202.eval x) (s0_p1479 x) (s0_p1499 x)
theorem s0_p1501 (x : Nat → Bool) : badStar (s0_n1544.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1115.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1371 x) (s0_p1490 x)
theorem s0_p1502 (x : Nat → Bool) : badStar (s0_n1580.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1544.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1394 x) (s0_p1501 x)
theorem s0_p1503 (x : Nat → Bool) : badStar (s0_n1581.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 2) (s0_n1580.eval x) (s0_n1574.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1502 x) (s0_p1495 x)
theorem s0_p1504 (x : Nat → Bool) : badStar (s0_n1582.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1522.eval x) (s0_n1581.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1430 x) (s0_p1503 x)
theorem s0_p1505 (x : Nat → Bool) : badStar (s0_n1583.eval x) (bn666.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1570.eval x) (s0_n1582.eval x) (bn663.eval x) (bn662.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1487 x) (s0_p1504 x)
theorem s0_p1506 (x : Nat → Bool) : badStar (s0_n1584.eval x) (bn667.eval x) = (s0_n2206.eval x) := merge badStar true true true (x 5) (s0_n1571.eval x) (s0_n1583.eval x) (bn664.eval x) (bn666.eval x) (s0_n2202.eval x) (s0_n2205.eval x) (s0_p1488 x) (s0_p1505 x)
theorem s0_p1507 (x : Nat → Bool) : badStar (s0_n1483.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1452.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1319 x) (s0_p1334 x)
theorem s0_p1508 (x : Nat → Bool) : badStar (s0_n1585.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1483.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1365 x) (s0_p1507 x)
theorem s0_p1509 (x : Nat → Bool) : badStar (s0_n1586.eval x) (bn133.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1127.eval x) (s0_n1186.eval x) (bn24.eval x) (bn79.eval x) (bn0.eval x) (bn0.eval x) (s0_p1338 x) (s0_p1341 x)
theorem s0_p1510 (x : Nat → Bool) : badStar (s0_n1587.eval x) (bn657.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1541.eval x) (s0_n1586.eval x) (bn337.eval x) (bn133.eval x) (bn0.eval x) (bn0.eval x) (s0_p1454 x) (s0_p1509 x)
theorem s0_p1511 (x : Nat → Bool) : badStar (s0_n1588.eval x) (bn658.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1585.eval x) (s0_n1587.eval x) (bn654.eval x) (bn657.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1508 x) (s0_p1510 x)
theorem s0_p1512 (x : Nat → Bool) : badStar (s0_n1589.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1452.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1321 x) (s0_p1334 x)
theorem s0_p1513 (x : Nat → Bool) : badStar (s0_n1590.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1589.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1365 x) (s0_p1512 x)
theorem s0_p1514 (x : Nat → Bool) : badStar (s0_n1591.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1456.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1370 x) (s0_p1340 x)
theorem s0_p1515 (x : Nat → Bool) : badStar (s0_n1592.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1127.eval x) (s0_n1155.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1338 x) (s0_p1367 x)
theorem s0_p1516 (x : Nat → Bool) : badStar (s0_n1593.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1591.eval x) (s0_n1592.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1514 x) (s0_p1515 x)
theorem s0_p1517 (x : Nat → Bool) : badStar (s0_n1594.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1590.eval x) (s0_n1593.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1513 x) (s0_p1516 x)
theorem s0_p1518 (x : Nat → Bool) : badStar (s0_n1595.eval x) (bn677.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1588.eval x) (s0_n1594.eval x) (bn658.eval x) (bn663.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1511 x) (s0_p1517 x)
theorem s0_p1519 (x : Nat → Bool) : badStar (s0_n1128.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p1338 x)
theorem s0_p1520 (x : Nat → Bool) : badStar (s0_n1596.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1110.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1393 x) (s0_p1377 x)
theorem s0_p1521 (x : Nat → Bool) : badStar (s0_n1597.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1128.eval x) (s0_n1596.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1519 x) (s0_p1520 x)
theorem s0_p1522 (x : Nat → Bool) : badStar (s0_n1598.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1107.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1402 x) (s0_p1383 x)
theorem s0_p1523 (x : Nat → Bool) : badStar (s0_n1599.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1452.eval x) (s0_n1107.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1381 x) (s0_p1384 x)
theorem s0_p1524 (x : Nat → Bool) : badStar (s0_n1600.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1598.eval x) (s0_n1599.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1522 x) (s0_p1523 x)
theorem s0_p1525 (x : Nat → Bool) : badStar (s0_n1601.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 2) (s0_n1597.eval x) (s0_n1600.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1521 x) (s0_p1524 x)
theorem s0_p1526 (x : Nat → Bool) : badStar (s0_n1134.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p1371 x)
theorem s0_p1527 (x : Nat → Bool) : badStar (s0_n1602.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1115.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1393 x) (s0_p1490 x)
theorem s0_p1528 (x : Nat → Bool) : badStar (s0_n1603.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1134.eval x) (s0_n1602.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1526 x) (s0_p1527 x)
theorem s0_p1529 (x : Nat → Bool) : badStar (s0_n1604.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1110.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1402 x) (s0_p1493 x)
theorem s0_p1530 (x : Nat → Bool) : badStar (s0_n1605.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1604.eval x) (s0_n1599.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1529 x) (s0_p1523 x)
theorem s0_p1531 (x : Nat → Bool) : badStar (s0_n1606.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 2) (s0_n1603.eval x) (s0_n1605.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1528 x) (s0_p1530 x)
theorem s0_p1532 (x : Nat → Bool) : badStar (s0_n1607.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1601.eval x) (s0_n1606.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1525 x) (s0_p1531 x)
theorem s0_p1533 (x : Nat → Bool) : badStar (s0_n1608.eval x) (bn678.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1595.eval x) (s0_n1607.eval x) (bn677.eval x) (bn662.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1518 x) (s0_p1532 x)
theorem s0_p1534 (x : Nat → Bool) : badStar (s0_n1609.eval x) (bn336.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1127.eval x) (bn0.eval x) (bn45.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1376 x)
theorem s0_p1535 (x : Nat → Bool) : badStar (s0_n1610.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1110.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1333 x) (s0_p1377 x)
theorem s0_p1536 (x : Nat → Bool) : badStar (s0_n1611.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1609.eval x) (s0_n1610.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1534 x) (s0_p1535 x)
theorem s0_p1537 (x : Nat → Bool) : badStar (s0_n1612.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1107.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1380 x) (s0_p1383 x)
theorem s0_p1538 (x : Nat → Bool) : badStar (s0_n1613.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1612.eval x) (s0_n1599.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1537 x) (s0_p1523 x)
theorem s0_p1539 (x : Nat → Bool) : badStar (s0_n1614.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1611.eval x) (s0_n1613.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1536 x) (s0_p1538 x)
theorem s0_p1540 (x : Nat → Bool) : badStar (s0_n1615.eval x) (bn336.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1097.eval x) (bn0.eval x) (bn45.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1489 x)
theorem s0_p1541 (x : Nat → Bool) : badStar (s0_n1602.eval x) (bn339.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1115.eval x) (bn45.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1439 x) (s0_p1490 x)
theorem s0_p1542 (x : Nat → Bool) : badStar (s0_n1616.eval x) (bn654.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1615.eval x) (s0_n1602.eval x) (bn336.eval x) (bn339.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1540 x) (s0_p1541 x)
theorem s0_p1543 (x : Nat → Bool) : badStar (s0_n1617.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1616.eval x) (s0_n1605.eval x) (bn654.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1542 x) (s0_p1530 x)
theorem s0_p1544 (x : Nat → Bool) : badStar (s0_n1618.eval x) (bn663.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1614.eval x) (s0_n1617.eval x) (bn663.eval x) (bn663.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1539 x) (s0_p1543 x)
theorem s0_p1545 (x : Nat → Bool) : badStar (s0_n1619.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1155.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1337 x) (s0_p1455 x)
theorem s0_p1546 (x : Nat → Bool) : badStar (s0_n1620.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1100.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1340 x) (s0_p1456 x)
theorem s0_p1547 (x : Nat → Bool) : badStar (s0_n1621.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1619.eval x) (s0_n1620.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1545 x) (s0_p1546 x)
theorem s0_p1548 (x : Nat → Bool) : badStar (s0_n1622.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1545.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1312 x) (s0_p1461 x)
theorem s0_p1549 (x : Nat → Bool) : badStar (s0_n1623.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1115.eval x) (s0_n1110.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1459 x) (s0_p1377 x)
theorem s0_p1550 (x : Nat → Bool) : badStar (s0_n1624.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1622.eval x) (s0_n1623.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1548 x) (s0_p1549 x)
theorem s0_p1551 (x : Nat → Bool) : badStar (s0_n1625.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 2) (s0_n1621.eval x) (s0_n1624.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1547 x) (s0_p1550 x)
theorem s0_p1552 (x : Nat → Bool) : badStar (s0_n1626.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1155.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p1455 x)
theorem s0_p1553 (x : Nat → Bool) : badStar (s0_n1627.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1155.eval x) (s0_n1448.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1455 x) (s0_p1329 x)
theorem s0_p1554 (x : Nat → Bool) : badStar (s0_n1628.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1626.eval x) (s0_n1627.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1552 x) (s0_p1553 x)
theorem s0_p1555 (x : Nat → Bool) : badStar (s0_n1452.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p1556 (x : Nat → Bool) : badStar (s0_n1629.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1557 (x : Nat → Bool) : badStar (s0_n1630.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1452.eval x) (s0_n1629.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1555 x) (s0_p1556 x)
theorem s0_p1558 (x : Nat → Bool) : badStar (s0_n1631.eval x) (bn388.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1629.eval x) (s0_n1100.eval x) (bn24.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1556 x) (s0_p1456 x)
theorem s0_p1559 (x : Nat → Bool) : badStar (s0_n1632.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1630.eval x) (s0_n1631.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1557 x) (s0_p1558 x)
theorem s0_p1560 (x : Nat → Bool) : badStar (s0_n1633.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 2) (s0_n1628.eval x) (s0_n1632.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1554 x) (s0_p1559 x)
theorem s0_p1561 (x : Nat → Bool) : badStar (s0_n1634.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1625.eval x) (s0_n1633.eval x) (bn662.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1551 x) (s0_p1560 x)
theorem s0_p1562 (x : Nat → Bool) : badStar (s0_n1635.eval x) (bn666.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1618.eval x) (s0_n1634.eval x) (bn663.eval x) (bn662.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1544 x) (s0_p1561 x)
theorem s0_p1563 (x : Nat → Bool) : badStar (s0_n1636.eval x) (bn679.eval x) = (s0_n2205.eval x) := merge badStar true true false (x 5) (s0_n1608.eval x) (s0_n1635.eval x) (bn678.eval x) (bn666.eval x) (s0_n2205.eval x) (s0_n2205.eval x) (s0_p1533 x) (s0_p1562 x)
theorem s0_p1564 (x : Nat → Bool) : badStar (s0_n1637.eval x) (bn680.eval x) = (s0_n2207.eval x) := merge badStar true true true (x 6) (s0_n1584.eval x) (s0_n1636.eval x) (bn667.eval x) (bn679.eval x) (s0_n2206.eval x) (s0_n2205.eval x) (s0_p1506 x) (s0_p1563 x)
theorem s0_p1565 (x : Nat → Bool) : badStar (s0_n1638.eval x) (bn681.eval x) = (s0_n2208.eval x) := merge badStar true true true (x 7) (s0_n1579.eval x) (s0_n1637.eval x) (bn676.eval x) (bn680.eval x) (s0_n2204.eval x) (s0_n2207.eval x) (s0_p1500 x) (s0_p1564 x)
theorem s0_p1566 (x : Nat → Bool) : badStar (s0_n1639.eval x) (bn682.eval x) = (s0_n2208.eval x) := merge badStar true true false (x 8) (s0_n1553.eval x) (s0_n1638.eval x) (bn674.eval x) (bn681.eval x) (s0_n2208.eval x) (s0_n2208.eval x) (s0_p1469 x) (s0_p1565 x)
theorem s0_p1567 (x : Nat → Bool) : badStar (s0_n1126.eval x) (bn20.eval x) = (bn0.eval x) := rfl
theorem s0_p1568 (x : Nat → Bool) : badStar (s0_n1640.eval x) (bn348.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1126.eval x) (bn0.eval x) (bn20.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1567 x)
theorem s0_p1569 (x : Nat → Bool) : badStar (s0_n1641.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1442.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1567 x) (s0_p1351 x)
theorem s0_p1570 (x : Nat → Bool) : badStar (s0_n1642.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1640.eval x) (s0_n1641.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1568 x) (s0_p1569 x)
theorem s0_p1571 (x : Nat → Bool) : badStar (s0_n1172.eval x) (bn18.eval x) = (bn0.eval x) := rfl
theorem s0_p1572 (x : Nat → Bool) : badStar (s0_n1446.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1573 (x : Nat → Bool) : badStar (s0_n1643.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1446.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1571 x) (s0_p1572 x)
theorem s0_p1574 (x : Nat → Bool) : badStar (s0_n1104.eval x) (bn25.eval x) = (bn0.eval x) := rfl
theorem s0_p1575 (x : Nat → Bool) : badStar (s0_n1447.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1104.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1572 x) (s0_p1574 x)
theorem s0_p1576 (x : Nat → Bool) : badStar (s0_n1644.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1643.eval x) (s0_n1447.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1573 x) (s0_p1575 x)
theorem s0_p1577 (x : Nat → Bool) : badStar (s0_n1645.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1642.eval x) (s0_n1644.eval x) (bn683.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1570 x) (s0_p1576 x)
theorem s0_p1578 (x : Nat → Bool) : badStar (s0_n1446.eval x) (bn20.eval x) = (bn0.eval x) := rfl
theorem s0_p1579 (x : Nat → Bool) : badStar (s0_n1646.eval x) (bn348.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1446.eval x) (bn0.eval x) (bn20.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1578 x)
theorem s0_p1580 (x : Nat → Bool) : badStar (s0_n1508.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1114.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1567 x) (s0_p1359 x)
theorem s0_p1581 (x : Nat → Bool) : badStar (s0_n1647.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1646.eval x) (s0_n1508.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1579 x) (s0_p1580 x)
theorem s0_p1582 (x : Nat → Bool) : badStar (s0_n1124.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1583 (x : Nat → Bool) : badStar (s0_n1648.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1124.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1571 x) (s0_p1582 x)
theorem s0_p1584 (x : Nat → Bool) : badStar (s0_n1649.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1648.eval x) (s0_n1447.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1583 x) (s0_p1575 x)
theorem s0_p1585 (x : Nat → Bool) : badStar (s0_n1650.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1647.eval x) (s0_n1649.eval x) (bn683.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1581 x) (s0_p1584 x)
theorem s0_p1586 (x : Nat → Bool) : badStar (s0_n1651.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1645.eval x) (s0_n1650.eval x) (bn685.eval x) (bn685.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1577 x) (s0_p1585 x)
theorem s0_p1587 (x : Nat → Bool) : badStar (s0_n1442.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1588 (x : Nat → Bool) : badStar (s0_n1443.eval x) (bn356.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1442.eval x) (bn0.eval x) (bn21.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1587 x)
theorem s0_p1589 (x : Nat → Bool) : badStar (s0_n1106.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1590 (x : Nat → Bool) : badStar (s0_n1444.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1097.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1589 x) (s0_p1371 x)
theorem s0_p1591 (x : Nat → Bool) : badStar (s0_n1445.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1444.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1588 x) (s0_p1590 x)
theorem s0_p1592 (x : Nat → Bool) : badStar (s0_n1446.eval x) (bn18.eval x) = (bn0.eval x) := rfl
theorem s0_p1593 (x : Nat → Bool) : badStar (s0_n1104.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1594 (x : Nat → Bool) : badStar (s0_n1447.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1104.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1592 x) (s0_p1593 x)
theorem s0_p1595 (x : Nat → Bool) : badStar (s0_n1114.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1596 (x : Nat → Bool) : badStar (s0_n1448.eval x) (bn25.eval x) = (bn0.eval x) := rfl
theorem s0_p1597 (x : Nat → Bool) : badStar (s0_n1554.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1448.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1595 x) (s0_p1596 x)
theorem s0_p1598 (x : Nat → Bool) : badStar (s0_n1652.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1447.eval x) (s0_n1554.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1594 x) (s0_p1597 x)
theorem s0_p1599 (x : Nat → Bool) : badStar (s0_n1653.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1445.eval x) (s0_n1652.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1591 x) (s0_p1598 x)
theorem s0_p1600 (x : Nat → Bool) : badStar (s0_n1453.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1452.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1595 x) (s0_p1381 x)
theorem s0_p1601 (x : Nat → Bool) : badStar (s0_n1454.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1453.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1588 x) (s0_p1600 x)
theorem s0_p1602 (x : Nat → Bool) : badStar (s0_n1106.eval x) (bn18.eval x) = (bn0.eval x) := rfl
theorem s0_p1603 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1604 (x : Nat → Bool) : badStar (s0_n1455.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1127.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1602 x) (s0_p1603 x)
theorem s0_p1605 (x : Nat → Bool) : badStar (s0_n1456.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1606 (x : Nat → Bool) : badStar (s0_n1155.eval x) (bn25.eval x) = (bn0.eval x) := rfl
theorem s0_p1607 (x : Nat → Bool) : badStar (s0_n1558.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1155.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1605 x) (s0_p1606 x)
theorem s0_p1608 (x : Nat → Bool) : badStar (s0_n1654.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1455.eval x) (s0_n1558.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1604 x) (s0_p1607 x)
theorem s0_p1609 (x : Nat → Bool) : badStar (s0_n1655.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1454.eval x) (s0_n1654.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1601 x) (s0_p1608 x)
theorem s0_p1610 (x : Nat → Bool) : badStar (s0_n1656.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1653.eval x) (s0_n1655.eval x) (bn687.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1599 x) (s0_p1609 x)
theorem s0_p1611 (x : Nat → Bool) : badStar (s0_n1657.eval x) (bn688.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 4) (s0_n1651.eval x) (s0_n1656.eval x) (bn685.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1586 x) (s0_p1610 x)
def s0_n2209 : Tree Nat := .node 5 s0_n2200 s0_n2201
theorem s0_p1612 (x : Nat → Bool) : badStar (s0_n1658.eval x) (bn689.eval x) = (s0_n2209.eval x) := merge badStar true true true (x 5) (s0_n1103.eval x) (s0_n1657.eval x) (bn0.eval x) (bn688.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p1611 x)
theorem s0_p1613 (x : Nat → Bool) : badStar (s0_n1249.eval x) (bn143.eval x) = (bn0.eval x) := rfl
theorem s0_p1614 (x : Nat → Bool) : badStar (s0_n1659.eval x) (bn425.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1249.eval x) (bn0.eval x) (bn143.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1613 x)
theorem s0_p1615 (x : Nat → Bool) : badStar (s0_n1095.eval x) (bn20.eval x) = (bn0.eval x) := rfl
theorem s0_p1616 (x : Nat → Bool) : badStar (s0_n1660.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1442.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1615 x) (s0_p1351 x)
theorem s0_p1617 (x : Nat → Bool) : badStar (s0_n1661.eval x) (bn690.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1659.eval x) (s0_n1660.eval x) (bn425.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1614 x) (s0_p1616 x)
theorem s0_p1618 (x : Nat → Bool) : badStar (s0_n1150.eval x) (bn18.eval x) = (bn0.eval x) := rfl
theorem s0_p1619 (x : Nat → Bool) : badStar (s0_n1662.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1446.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1618 x) (s0_p1572 x)
theorem s0_p1620 (x : Nat → Bool) : badStar (s0_n1663.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1662.eval x) (s0_n1447.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1619 x) (s0_p1575 x)
theorem s0_p1621 (x : Nat → Bool) : badStar (s0_n1664.eval x) (bn691.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1661.eval x) (s0_n1663.eval x) (bn690.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1617 x) (s0_p1620 x)
theorem s0_p1622 (x : Nat → Bool) : badStar (s0_n1665.eval x) (bn692.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1645.eval x) (s0_n1664.eval x) (bn685.eval x) (bn691.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1577 x) (s0_p1621 x)
theorem s0_p1623 (x : Nat → Bool) : badStar (s0_n1133.eval x) (bn356.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1106.eval x) (bn0.eval x) (bn21.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1589 x)
theorem s0_p1624 (x : Nat → Bool) : badStar (s0_n1666.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1448.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1572 x) (s0_p1393 x)
theorem s0_p1625 (x : Nat → Bool) : badStar (s0_n1667.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1666.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1623 x) (s0_p1624 x)
theorem s0_p1626 (x : Nat → Bool) : badStar (s0_n1095.eval x) (bn18.eval x) = (bn0.eval x) := rfl
theorem s0_p1627 (x : Nat → Bool) : badStar (s0_n1660.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1442.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1626 x) (s0_p1587 x)
theorem s0_p1628 (x : Nat → Bool) : badStar (s0_n1466.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1448.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1587 x) (s0_p1596 x)
theorem s0_p1629 (x : Nat → Bool) : badStar (s0_n1668.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1660.eval x) (s0_n1466.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1627 x) (s0_p1628 x)
theorem s0_p1630 (x : Nat → Bool) : badStar (s0_n1669.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1667.eval x) (s0_n1668.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1625 x) (s0_p1629 x)
theorem s0_p1631 (x : Nat → Bool) : badStar (s0_n1455.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1127.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1589 x) (s0_p1338 x)
theorem s0_p1632 (x : Nat → Bool) : badStar (s0_n1469.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1455.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1588 x) (s0_p1631 x)
theorem s0_p1633 (x : Nat → Bool) : badStar (s0_n1470.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1114.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1592 x) (s0_p1595 x)
theorem s0_p1634 (x : Nat → Bool) : badStar (s0_n1471.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n1466.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1633 x) (s0_p1628 x)
theorem s0_p1635 (x : Nat → Bool) : badStar (s0_n1472.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1469.eval x) (s0_n1471.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1632 x) (s0_p1634 x)
theorem s0_p1636 (x : Nat → Bool) : badStar (s0_n1670.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1669.eval x) (s0_n1472.eval x) (bn687.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1630 x) (s0_p1635 x)
theorem s0_p1637 (x : Nat → Bool) : badStar (s0_n1671.eval x) (bn693.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 4) (s0_n1665.eval x) (s0_n1670.eval x) (bn692.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1622 x) (s0_p1636 x)
theorem s0_p1638 (x : Nat → Bool) : badStar (s0_n1666.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1448.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1578 x) (s0_p1393 x)
theorem s0_p1639 (x : Nat → Bool) : badStar (s0_n1672.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1646.eval x) (s0_n1666.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1579 x) (s0_p1638 x)
theorem s0_p1640 (x : Nat → Bool) : badStar (s0_n1673.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1442.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1618 x) (s0_p1587 x)
theorem s0_p1641 (x : Nat → Bool) : badStar (s0_n1674.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1673.eval x) (s0_n1466.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1640 x) (s0_p1628 x)
theorem s0_p1642 (x : Nat → Bool) : badStar (s0_n1675.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1672.eval x) (s0_n1674.eval x) (bn683.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1639 x) (s0_p1641 x)
theorem s0_p1643 (x : Nat → Bool) : badStar (s0_n1124.eval x) (bn20.eval x) = (bn0.eval x) := rfl
theorem s0_p1644 (x : Nat → Bool) : badStar (s0_n1125.eval x) (bn348.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1124.eval x) (bn0.eval x) (bn20.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1643 x)
theorem s0_p1645 (x : Nat → Bool) : badStar (s0_n1106.eval x) (bn20.eval x) = (bn0.eval x) := rfl
theorem s0_p1646 (x : Nat → Bool) : badStar (s0_n1455.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1127.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1645 x) (s0_p1338 x)
theorem s0_p1647 (x : Nat → Bool) : badStar (s0_n1676.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1125.eval x) (s0_n1455.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1644 x) (s0_p1646 x)
theorem s0_p1648 (x : Nat → Bool) : badStar (s0_n1677.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1114.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1626 x) (s0_p1595 x)
theorem s0_p1649 (x : Nat → Bool) : badStar (s0_n1678.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1677.eval x) (s0_n1466.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1648 x) (s0_p1628 x)
theorem s0_p1650 (x : Nat → Bool) : badStar (s0_n1679.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1676.eval x) (s0_n1678.eval x) (bn683.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1647 x) (s0_p1649 x)
theorem s0_p1651 (x : Nat → Bool) : badStar (s0_n1680.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1675.eval x) (s0_n1679.eval x) (bn685.eval x) (bn685.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1642 x) (s0_p1650 x)
theorem s0_p1652 (x : Nat → Bool) : badStar (s0_n1475.eval x) (bn356.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1114.eval x) (bn0.eval x) (bn21.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1595 x)
theorem s0_p1653 (x : Nat → Bool) : badStar (s0_n1476.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1155.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1593 x) (s0_p1455 x)
theorem s0_p1654 (x : Nat → Bool) : badStar (s0_n1477.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1476.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1652 x) (s0_p1653 x)
theorem s0_p1655 (x : Nat → Bool) : badStar (s0_n1124.eval x) (bn18.eval x) = (bn0.eval x) := rfl
theorem s0_p1656 (x : Nat → Bool) : badStar (s0_n1097.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1657 (x : Nat → Bool) : badStar (s0_n1478.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1097.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1655 x) (s0_p1656 x)
theorem s0_p1658 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn25.eval x) = (bn0.eval x) := rfl
theorem s0_p1659 (x : Nat → Bool) : badStar (s0_n1681.eval x) (bn430.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1153.eval x) (s0_n1127.eval x) (bn48.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1328 x) (s0_p1658 x)
theorem s0_p1660 (x : Nat → Bool) : badStar (s0_n1682.eval x) (bn694.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1478.eval x) (s0_n1681.eval x) (bn349.eval x) (bn430.eval x) (bn0.eval x) (bn0.eval x) (s0_p1657 x) (s0_p1659 x)
theorem s0_p1661 (x : Nat → Bool) : badStar (s0_n1683.eval x) (bn695.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1477.eval x) (s0_n1682.eval x) (bn686.eval x) (bn694.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1654 x) (s0_p1660 x)
theorem s0_p1662 (x : Nat → Bool) : badStar (s0_n1481.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1127.eval x) (s0_n1110.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1603 x) (s0_p1493 x)
theorem s0_p1663 (x : Nat → Bool) : badStar (s0_n1482.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1481.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1652 x) (s0_p1662 x)
theorem s0_p1664 (x : Nat → Bool) : badStar (s0_n1442.eval x) (bn18.eval x) = (bn0.eval x) := rfl
theorem s0_p1665 (x : Nat → Bool) : badStar (s0_n1452.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1666 (x : Nat → Bool) : badStar (s0_n1483.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1452.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1664 x) (s0_p1665 x)
theorem s0_p1667 (x : Nat → Bool) : badStar (s0_n1107.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1668 (x : Nat → Bool) : badStar (s0_n1684.eval x) (bn433.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1107.eval x) (s0_n1186.eval x) (bn21.eval x) (bn79.eval x) (bn0.eval x) (bn0.eval x) (s0_p1667 x) (s0_p1341 x)
theorem s0_p1669 (x : Nat → Bool) : badStar (s0_n1685.eval x) (bn696.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1483.eval x) (s0_n1684.eval x) (bn349.eval x) (bn433.eval x) (bn0.eval x) (bn0.eval x) (s0_p1666 x) (s0_p1668 x)
theorem s0_p1670 (x : Nat → Bool) : badStar (s0_n1686.eval x) (bn697.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1482.eval x) (s0_n1685.eval x) (bn686.eval x) (bn696.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1663 x) (s0_p1669 x)
theorem s0_p1671 (x : Nat → Bool) : badStar (s0_n1687.eval x) (bn698.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1683.eval x) (s0_n1686.eval x) (bn695.eval x) (bn697.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1661 x) (s0_p1670 x)
theorem s0_p1672 (x : Nat → Bool) : badStar (s0_n1688.eval x) (bn699.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 4) (s0_n1680.eval x) (s0_n1687.eval x) (bn685.eval x) (bn698.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1651 x) (s0_p1671 x)
theorem s0_p1673 (x : Nat → Bool) : badStar (s0_n1689.eval x) (bn700.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 5) (s0_n1671.eval x) (s0_n1688.eval x) (bn693.eval x) (bn699.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1637 x) (s0_p1672 x)
def s0_n2210 : Tree Nat := .node 6 s0_n2209 s0_n2201
theorem s0_p1674 (x : Nat → Bool) : badStar (s0_n1690.eval x) (bn701.eval x) = (s0_n2210.eval x) := merge badStar true true true (x 6) (s0_n1658.eval x) (s0_n1689.eval x) (bn689.eval x) (bn700.eval x) (s0_n2209.eval x) (s0_n2201.eval x) (s0_p1612 x) (s0_p1673 x)
theorem s0_p1675 (x : Nat → Bool) : badStar (s0_n1691.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1640.eval x) (s0_n1660.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1568 x) (s0_p1616 x)
theorem s0_p1676 (x : Nat → Bool) : badStar (s0_n1692.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1691.eval x) (s0_n1663.eval x) (bn683.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1675 x) (s0_p1620 x)
theorem s0_p1677 (x : Nat → Bool) : badStar (s0_n1693.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1645.eval x) (s0_n1692.eval x) (bn685.eval x) (bn685.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1577 x) (s0_p1676 x)
theorem s0_p1678 (x : Nat → Bool) : badStar (s0_n1694.eval x) (bn688.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 4) (s0_n1693.eval x) (s0_n1670.eval x) (bn685.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1677 x) (s0_p1636 x)
theorem s0_p1679 (x : Nat → Bool) : badStar (s0_n1695.eval x) (bn103.eval x) = (bn0.eval x) := rfl
theorem s0_p1680 (x : Nat → Bool) : badStar (s0_n1696.eval x) (bn440.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1695.eval x) (s0_n1106.eval x) (bn103.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p1679 x) (s0_p1645 x)
theorem s0_p1681 (x : Nat → Bool) : badStar (s0_n1463.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1448.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1645 x) (s0_p1393 x)
theorem s0_p1682 (x : Nat → Bool) : badStar (s0_n1697.eval x) (bn702.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1696.eval x) (s0_n1463.eval x) (bn440.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1680 x) (s0_p1681 x)
theorem s0_p1683 (x : Nat → Bool) : badStar (s0_n1465.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1442.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1592 x) (s0_p1587 x)
theorem s0_p1684 (x : Nat → Bool) : badStar (s0_n1698.eval x) (bn106.eval x) = (bn0.eval x) := rfl
theorem s0_p1685 (x : Nat → Bool) : badStar (s0_n1699.eval x) (bn442.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1698.eval x) (bn21.eval x) (bn106.eval x) (bn0.eval x) (bn0.eval x) (s0_p1587 x) (s0_p1684 x)
theorem s0_p1686 (x : Nat → Bool) : badStar (s0_n1700.eval x) (bn703.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1465.eval x) (s0_n1699.eval x) (bn349.eval x) (bn442.eval x) (bn0.eval x) (bn0.eval x) (s0_p1683 x) (s0_p1685 x)
theorem s0_p1687 (x : Nat → Bool) : badStar (s0_n1701.eval x) (bn704.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1697.eval x) (s0_n1700.eval x) (bn702.eval x) (bn703.eval x) (bn0.eval x) (bn0.eval x) (s0_p1682 x) (s0_p1686 x)
theorem s0_p1688 (x : Nat → Bool) : badStar (s0_n1150.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p1689 (x : Nat → Bool) : badStar (s0_n1442.eval x) (bn20.eval x) = (bn0.eval x) := rfl
theorem s0_p1690 (x : Nat → Bool) : badStar (s0_n1673.eval x) (bn364.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1442.eval x) (bn3.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p1688 x) (s0_p1689 x)
theorem s0_p1691 (x : Nat → Bool) : badStar (s0_n1702.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1673.eval x) (s0_n1455.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1690 x) (s0_p1646 x)
theorem s0_p1692 (x : Nat → Bool) : badStar (s0_n1703.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1702.eval x) (s0_n1471.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1691 x) (s0_p1634 x)
theorem s0_p1693 (x : Nat → Bool) : badStar (s0_n1704.eval x) (bn707.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n1701.eval x) (s0_n1703.eval x) (bn704.eval x) (bn706.eval x) (bn0.eval x) (bn0.eval x) (s0_p1687 x) (s0_p1692 x)
theorem s0_p1694 (x : Nat → Bool) : badStar (s0_n1126.eval x) (bn117.eval x) = (bn0.eval x) := rfl
theorem s0_p1695 (x : Nat → Bool) : badStar (s0_n1448.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1696 (x : Nat → Bool) : badStar (s0_n1490.eval x) (bn525.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1448.eval x) (bn117.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1694 x) (s0_p1695 x)
theorem s0_p1697 (x : Nat → Bool) : badStar (s0_n1491.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1476.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p1696 x) (s0_p1653 x)
theorem s0_p1698 (x : Nat → Bool) : badStar (s0_n1492.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1097.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1664 x) (s0_p1656 x)
theorem s0_p1699 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar false true false (x 0) (s0_n1127.eval x) (s0_n1127.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1603 x) (s0_p1658 x)
theorem s0_p1700 (x : Nat → Bool) : badStar (s0_n1493.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1492.eval x) (s0_n1127.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1698 x) (s0_p1699 x)
theorem s0_p1701 (x : Nat → Bool) : badStar (s0_n1494.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1491.eval x) (s0_n1493.eval x) (bn708.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1697 x) (s0_p1700 x)
theorem s0_p1702 (x : Nat → Bool) : badStar (s0_n1495.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1481.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p1696 x) (s0_p1662 x)
theorem s0_p1703 (x : Nat → Bool) : badStar (s0_n1104.eval x) (bn18.eval x) = (bn0.eval x) := rfl
theorem s0_p1704 (x : Nat → Bool) : badStar (s0_n1496.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1452.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1703 x) (s0_p1665 x)
theorem s0_p1705 (x : Nat → Bool) : badStar (s0_n1107.eval x) (bn25.eval x) = (bn0.eval x) := rfl
theorem s0_p1706 (x : Nat → Bool) : badStar (s0_n1107.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar false true false (x 0) (s0_n1107.eval x) (s0_n1107.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1667 x) (s0_p1705 x)
theorem s0_p1707 (x : Nat → Bool) : badStar (s0_n1497.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1496.eval x) (s0_n1107.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1704 x) (s0_p1706 x)
theorem s0_p1708 (x : Nat → Bool) : badStar (s0_n1498.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1495.eval x) (s0_n1497.eval x) (bn708.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1702 x) (s0_p1707 x)
theorem s0_p1709 (x : Nat → Bool) : badStar (s0_n1499.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1494.eval x) (s0_n1498.eval x) (bn709.eval x) (bn709.eval x) (bn0.eval x) (bn0.eval x) (s0_p1701 x) (s0_p1708 x)
theorem s0_p1710 (x : Nat → Bool) : badStar (s0_n1705.eval x) (bn710.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n1704.eval x) (s0_n1499.eval x) (bn707.eval x) (bn709.eval x) (bn0.eval x) (bn0.eval x) (s0_p1693 x) (s0_p1709 x)
def s0_n2211 : Tree Nat := .node 5 s0_n2201 bn0
theorem s0_p1711 (x : Nat → Bool) : badStar (s0_n1706.eval x) (bn711.eval x) = (s0_n2211.eval x) := merge badStar true true true (x 5) (s0_n1694.eval x) (s0_n1705.eval x) (bn688.eval x) (bn710.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1678 x) (s0_p1710 x)
theorem s0_p1712 (x : Nat → Bool) : badStar (bn1.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p1713 (x : Nat → Bool) : badStar (s0_n1707.eval x) (bn364.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn1.eval x) (s0_n1106.eval x) (bn3.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p1712 x) (s0_p1645 x)
theorem s0_p1714 (x : Nat → Bool) : badStar (s0_n1478.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1097.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1643 x) (s0_p1371 x)
theorem s0_p1715 (x : Nat → Bool) : badStar (s0_n1708.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1707.eval x) (s0_n1478.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1713 x) (s0_p1714 x)
theorem s0_p1716 (x : Nat → Bool) : badStar (s0_n1504.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1448.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1593 x) (s0_p1596 x)
theorem s0_p1717 (x : Nat → Bool) : badStar (s0_n1709.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1677.eval x) (s0_n1504.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1648 x) (s0_p1716 x)
theorem s0_p1718 (x : Nat → Bool) : badStar (s0_n1710.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1708.eval x) (s0_n1709.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1715 x) (s0_p1717 x)
theorem s0_p1719 (x : Nat → Bool) : badStar (s0_n1444.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1097.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1645 x) (s0_p1371 x)
theorem s0_p1720 (x : Nat → Bool) : badStar (s0_n1711.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1707.eval x) (s0_n1444.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1713 x) (s0_p1719 x)
theorem s0_p1721 (x : Nat → Bool) : badStar (s0_n1126.eval x) (bn18.eval x) = (bn0.eval x) := rfl
theorem s0_p1722 (x : Nat → Bool) : badStar (s0_n1508.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1114.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1721 x) (s0_p1595 x)
theorem s0_p1723 (x : Nat → Bool) : badStar (s0_n1509.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1508.eval x) (s0_n1504.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1722 x) (s0_p1716 x)
theorem s0_p1724 (x : Nat → Bool) : badStar (s0_n1712.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1711.eval x) (s0_n1509.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1720 x) (s0_p1723 x)
theorem s0_p1725 (x : Nat → Bool) : badStar (s0_n1713.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1710.eval x) (s0_n1712.eval x) (bn706.eval x) (bn706.eval x) (bn0.eval x) (bn0.eval x) (s0_p1718 x) (s0_p1724 x)
theorem s0_p1726 (x : Nat → Bool) : badStar (s0_n1172.eval x) (bn117.eval x) = (bn0.eval x) := rfl
theorem s0_p1727 (x : Nat → Bool) : badStar (s0_n1714.eval x) (bn525.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1104.eval x) (bn117.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1726 x) (s0_p1593 x)
theorem s0_p1728 (x : Nat → Bool) : badStar (s0_n1525.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1155.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1595 x) (s0_p1455 x)
theorem s0_p1729 (x : Nat → Bool) : badStar (s0_n1715.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1714.eval x) (s0_n1525.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p1727 x) (s0_p1728 x)
theorem s0_p1730 (x : Nat → Bool) : badStar (s0_n1716.eval x) (bn549.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1153.eval x) (bn18.eval x) (bn48.eval x) (bn0.eval x) (bn0.eval x) (s0_p1655 x) (s0_p1328 x)
theorem s0_p1731 (x : Nat → Bool) : badStar (s0_n1516.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1127.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1656 x) (s0_p1658 x)
theorem s0_p1732 (x : Nat → Bool) : badStar (s0_n1717.eval x) (bn712.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1716.eval x) (s0_n1516.eval x) (bn549.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1730 x) (s0_p1731 x)
theorem s0_p1733 (x : Nat → Bool) : badStar (s0_n1718.eval x) (bn713.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1715.eval x) (s0_n1717.eval x) (bn708.eval x) (bn712.eval x) (bn0.eval x) (bn0.eval x) (s0_p1729 x) (s0_p1732 x)
theorem s0_p1734 (x : Nat → Bool) : badStar (s0_n1519.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1107.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1695 x) (s0_p1383 x)
theorem s0_p1735 (x : Nat → Bool) : badStar (s0_n1520.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1519.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p1696 x) (s0_p1734 x)
theorem s0_p1736 (x : Nat → Bool) : badStar (s0_n1521.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1492.eval x) (s0_n1516.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1698 x) (s0_p1731 x)
theorem s0_p1737 (x : Nat → Bool) : badStar (s0_n1522.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1520.eval x) (s0_n1521.eval x) (bn708.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1735 x) (s0_p1736 x)
theorem s0_p1738 (x : Nat → Bool) : badStar (s0_n1719.eval x) (bn714.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n1718.eval x) (s0_n1522.eval x) (bn713.eval x) (bn709.eval x) (bn0.eval x) (bn0.eval x) (s0_p1733 x) (s0_p1737 x)
theorem s0_p1739 (x : Nat → Bool) : badStar (s0_n1720.eval x) (bn715.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n1713.eval x) (s0_n1719.eval x) (bn706.eval x) (bn714.eval x) (bn0.eval x) (bn0.eval x) (s0_p1725 x) (s0_p1738 x)
theorem s0_p1740 (x : Nat → Bool) : badStar (s0_n1172.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p1741 (x : Nat → Bool) : badStar (s0_n1104.eval x) (bn20.eval x) = (bn0.eval x) := rfl
theorem s0_p1742 (x : Nat → Bool) : badStar (s0_n1714.eval x) (bn364.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1104.eval x) (bn3.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p1740 x) (s0_p1741 x)
theorem s0_p1743 (x : Nat → Bool) : badStar (s0_n1114.eval x) (bn20.eval x) = (bn0.eval x) := rfl
theorem s0_p1744 (x : Nat → Bool) : badStar (s0_n1525.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1155.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1743 x) (s0_p1455 x)
theorem s0_p1745 (x : Nat → Bool) : badStar (s0_n1715.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1714.eval x) (s0_n1525.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1742 x) (s0_p1744 x)
theorem s0_p1746 (x : Nat → Bool) : badStar (s0_n1527.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1127.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1655 x) (s0_p1603 x)
theorem s0_p1747 (x : Nat → Bool) : badStar (s0_n1528.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1527.eval x) (s0_n1516.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1746 x) (s0_p1731 x)
theorem s0_p1748 (x : Nat → Bool) : badStar (s0_n1721.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1715.eval x) (s0_n1528.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1745 x) (s0_p1747 x)
theorem s0_p1749 (x : Nat → Bool) : badStar (s0_n1126.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p1750 (x : Nat → Bool) : badStar (s0_n1448.eval x) (bn20.eval x) = (bn0.eval x) := rfl
theorem s0_p1751 (x : Nat → Bool) : badStar (s0_n1490.eval x) (bn364.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1448.eval x) (bn3.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p1749 x) (s0_p1750 x)
theorem s0_p1752 (x : Nat → Bool) : badStar (s0_n1519.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1107.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1750 x) (s0_p1383 x)
theorem s0_p1753 (x : Nat → Bool) : badStar (s0_n1520.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1519.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1751 x) (s0_p1752 x)
theorem s0_p1754 (x : Nat → Bool) : badStar (s0_n1522.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1520.eval x) (s0_n1521.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1753 x) (s0_p1736 x)
theorem s0_p1755 (x : Nat → Bool) : badStar (s0_n1722.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1721.eval x) (s0_n1522.eval x) (bn706.eval x) (bn706.eval x) (bn0.eval x) (bn0.eval x) (s0_p1748 x) (s0_p1754 x)
theorem s0_p1756 (x : Nat → Bool) : badStar (s0_n1106.eval x) (bn117.eval x) = (bn0.eval x) := rfl
theorem s0_p1757 (x : Nat → Bool) : badStar (s0_n1541.eval x) (bn525.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1456.eval x) (bn117.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1756 x) (s0_p1605 x)
theorem s0_p1758 (x : Nat → Bool) : badStar (s0_n1535.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1759 (x : Nat → Bool) : badStar (s0_n1536.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1535.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1605 x) (s0_p1758 x)
theorem s0_p1760 (x : Nat → Bool) : badStar (s0_n1723.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1541.eval x) (s0_n1536.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p1757 x) (s0_p1759 x)
theorem s0_p1761 (x : Nat → Bool) : badStar (s0_n1448.eval x) (bn18.eval x) = (bn0.eval x) := rfl
theorem s0_p1762 (x : Nat → Bool) : badStar (s0_n1519.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1107.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1761 x) (s0_p1667 x)
theorem s0_p1763 (x : Nat → Bool) : badStar (s0_n1097.eval x) (bn25.eval x) = (bn0.eval x) := rfl
theorem s0_p1764 (x : Nat → Bool) : badStar (s0_n1538.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1107.eval x) (s0_n1097.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1667 x) (s0_p1763 x)
theorem s0_p1765 (x : Nat → Bool) : badStar (s0_n1539.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1519.eval x) (s0_n1538.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1762 x) (s0_p1764 x)
theorem s0_p1766 (x : Nat → Bool) : badStar (s0_n1724.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1723.eval x) (s0_n1539.eval x) (bn708.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1760 x) (s0_p1765 x)
theorem s0_p1767 (x : Nat → Bool) : badStar (s0_n1155.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1768 (x : Nat → Bool) : badStar (s0_n1100.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1769 (x : Nat → Bool) : badStar (s0_n1542.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1155.eval x) (s0_n1100.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1767 x) (s0_p1768 x)
theorem s0_p1770 (x : Nat → Bool) : badStar (s0_n1543.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1541.eval x) (s0_n1542.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p1757 x) (s0_p1769 x)
theorem s0_p1771 (x : Nat → Bool) : badStar (s0_n1097.eval x) (bn18.eval x) = (bn0.eval x) := rfl
theorem s0_p1772 (x : Nat → Bool) : badStar (s0_n1115.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1773 (x : Nat → Bool) : badStar (s0_n1544.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1115.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1771 x) (s0_p1772 x)
theorem s0_p1774 (x : Nat → Bool) : badStar (s0_n1545.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1775 (x : Nat → Bool) : badStar (s0_n1110.eval x) (bn25.eval x) = (bn0.eval x) := rfl
theorem s0_p1776 (x : Nat → Bool) : badStar (s0_n1546.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1545.eval x) (s0_n1110.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1774 x) (s0_p1775 x)
theorem s0_p1777 (x : Nat → Bool) : badStar (s0_n1547.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1544.eval x) (s0_n1546.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1773 x) (s0_p1776 x)
theorem s0_p1778 (x : Nat → Bool) : badStar (s0_n1548.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1543.eval x) (s0_n1547.eval x) (bn708.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1770 x) (s0_p1777 x)
theorem s0_p1779 (x : Nat → Bool) : badStar (s0_n1725.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1724.eval x) (s0_n1548.eval x) (bn709.eval x) (bn709.eval x) (bn0.eval x) (bn0.eval x) (s0_p1766 x) (s0_p1778 x)
theorem s0_p1780 (x : Nat → Bool) : badStar (s0_n1726.eval x) (bn716.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n1722.eval x) (s0_n1725.eval x) (bn706.eval x) (bn709.eval x) (bn0.eval x) (bn0.eval x) (s0_p1755 x) (s0_p1779 x)
theorem s0_p1781 (x : Nat → Bool) : badStar (s0_n1727.eval x) (bn717.eval x) = (bn0.eval x) := merge badStar true true false (x 5) (s0_n1720.eval x) (s0_n1726.eval x) (bn715.eval x) (bn716.eval x) (bn0.eval x) (bn0.eval x) (s0_p1739 x) (s0_p1780 x)
def s0_n2212 : Tree Nat := .node 6 s0_n2211 bn0
theorem s0_p1782 (x : Nat → Bool) : badStar (s0_n1728.eval x) (bn718.eval x) = (s0_n2212.eval x) := merge badStar true true true (x 6) (s0_n1706.eval x) (s0_n1727.eval x) (bn711.eval x) (bn717.eval x) (s0_n2211.eval x) (bn0.eval x) (s0_p1711 x) (s0_p1781 x)
def s0_n2213 : Tree Nat := .node 7 s0_n2210 s0_n2212
theorem s0_p1783 (x : Nat → Bool) : badStar (s0_n1729.eval x) (bn719.eval x) = (s0_n2213.eval x) := merge badStar true true true (x 7) (s0_n1690.eval x) (s0_n1728.eval x) (bn701.eval x) (bn718.eval x) (s0_n2210.eval x) (s0_n2212.eval x) (s0_p1674 x) (s0_p1782 x)
theorem s0_p1784 (x : Nat → Bool) : badStar (s0_n1096.eval x) (bn348.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn0.eval x) (bn20.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1615 x)
theorem s0_p1785 (x : Nat → Bool) : badStar (s0_n1730.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1096.eval x) (s0_n1641.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1784 x) (s0_p1569 x)
theorem s0_p1786 (x : Nat → Bool) : badStar (s0_n1731.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1730.eval x) (s0_n1663.eval x) (bn683.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1785 x) (s0_p1620 x)
theorem s0_p1787 (x : Nat → Bool) : badStar (s0_n1732.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1640.eval x) (s0_n1508.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1568 x) (s0_p1580 x)
theorem s0_p1788 (x : Nat → Bool) : badStar (s0_n1733.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1124.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1618 x) (s0_p1582 x)
theorem s0_p1789 (x : Nat → Bool) : badStar (s0_n1734.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1733.eval x) (s0_n1447.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1788 x) (s0_p1575 x)
theorem s0_p1790 (x : Nat → Bool) : badStar (s0_n1735.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1732.eval x) (s0_n1734.eval x) (bn683.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1787 x) (s0_p1789 x)
theorem s0_p1791 (x : Nat → Bool) : badStar (s0_n1736.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1731.eval x) (s0_n1735.eval x) (bn685.eval x) (bn685.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1786 x) (s0_p1790 x)
theorem s0_p1792 (x : Nat → Bool) : badStar (s0_n1507.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1444.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1623 x) (s0_p1590 x)
theorem s0_p1793 (x : Nat → Bool) : badStar (s0_n1512.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1104.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1721 x) (s0_p1593 x)
theorem s0_p1794 (x : Nat → Bool) : badStar (s0_n1555.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1512.eval x) (s0_n1554.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1793 x) (s0_p1597 x)
theorem s0_p1795 (x : Nat → Bool) : badStar (s0_n1556.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1507.eval x) (s0_n1555.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1792 x) (s0_p1794 x)
theorem s0_p1796 (x : Nat → Bool) : badStar (s0_n1557.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1453.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1623 x) (s0_p1600 x)
theorem s0_p1797 (x : Nat → Bool) : badStar (s0_n1559.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1527.eval x) (s0_n1558.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1746 x) (s0_p1607 x)
theorem s0_p1798 (x : Nat → Bool) : badStar (s0_n1560.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1557.eval x) (s0_n1559.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1796 x) (s0_p1797 x)
theorem s0_p1799 (x : Nat → Bool) : badStar (s0_n1561.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1556.eval x) (s0_n1560.eval x) (bn687.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1795 x) (s0_p1798 x)
theorem s0_p1800 (x : Nat → Bool) : badStar (s0_n1737.eval x) (bn688.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 4) (s0_n1736.eval x) (s0_n1561.eval x) (bn685.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1791 x) (s0_p1799 x)
theorem s0_p1801 (x : Nat → Bool) : badStar (s0_n1738.eval x) (bn689.eval x) = (s0_n2209.eval x) := merge badStar true true true (x 5) (s0_n1103.eval x) (s0_n1737.eval x) (bn0.eval x) (bn688.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p1800 x)
theorem s0_p1802 (x : Nat → Bool) : badStar (s0_n1470.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1114.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1578 x) (s0_p1359 x)
theorem s0_p1803 (x : Nat → Bool) : badStar (s0_n1739.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1640.eval x) (s0_n1470.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1568 x) (s0_p1802 x)
theorem s0_p1804 (x : Nat → Bool) : badStar (s0_n1740.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1104.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1582 x) (s0_p1574 x)
theorem s0_p1805 (x : Nat → Bool) : badStar (s0_n1741.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1643.eval x) (s0_n1740.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1573 x) (s0_p1804 x)
theorem s0_p1806 (x : Nat → Bool) : badStar (s0_n1742.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1739.eval x) (s0_n1741.eval x) (bn683.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1803 x) (s0_p1805 x)
theorem s0_p1807 (x : Nat → Bool) : badStar (s0_n1743.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1662.eval x) (s0_n1740.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1619 x) (s0_p1804 x)
theorem s0_p1808 (x : Nat → Bool) : badStar (s0_n1744.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1732.eval x) (s0_n1743.eval x) (bn683.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1787 x) (s0_p1807 x)
theorem s0_p1809 (x : Nat → Bool) : badStar (s0_n1745.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1742.eval x) (s0_n1744.eval x) (bn685.eval x) (bn685.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1806 x) (s0_p1808 x)
theorem s0_p1810 (x : Nat → Bool) : badStar (s0_n1527.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1127.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1582 x) (s0_p1338 x)
theorem s0_p1811 (x : Nat → Bool) : badStar (s0_n1746.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1527.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1623 x) (s0_p1810 x)
theorem s0_p1812 (x : Nat → Bool) : badStar (s0_n1747.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1660.eval x) (s0_n1554.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1627 x) (s0_p1597 x)
theorem s0_p1813 (x : Nat → Bool) : badStar (s0_n1748.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1746.eval x) (s0_n1747.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1811 x) (s0_p1812 x)
theorem s0_p1814 (x : Nat → Bool) : badStar (s0_n1492.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1097.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1587 x) (s0_p1371 x)
theorem s0_p1815 (x : Nat → Bool) : badStar (s0_n1567.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1492.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1588 x) (s0_p1814 x)
theorem s0_p1816 (x : Nat → Bool) : badStar (s0_n1568.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n1554.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1633 x) (s0_p1597 x)
theorem s0_p1817 (x : Nat → Bool) : badStar (s0_n1569.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1567.eval x) (s0_n1568.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1815 x) (s0_p1816 x)
theorem s0_p1818 (x : Nat → Bool) : badStar (s0_n1749.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1748.eval x) (s0_n1569.eval x) (bn687.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1813 x) (s0_p1817 x)
theorem s0_p1819 (x : Nat → Bool) : badStar (s0_n1750.eval x) (bn688.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 4) (s0_n1745.eval x) (s0_n1749.eval x) (bn685.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1809 x) (s0_p1818 x)
theorem s0_p1820 (x : Nat → Bool) : badStar (s0_n1133.eval x) (bn348.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1106.eval x) (bn0.eval x) (bn20.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1645 x)
theorem s0_p1821 (x : Nat → Bool) : badStar (s0_n1527.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1127.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1643 x) (s0_p1338 x)
theorem s0_p1822 (x : Nat → Bool) : badStar (s0_n1746.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1527.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1820 x) (s0_p1821 x)
theorem s0_p1823 (x : Nat → Bool) : badStar (s0_n1748.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1746.eval x) (s0_n1747.eval x) (bn683.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1822 x) (s0_p1812 x)
theorem s0_p1824 (x : Nat → Bool) : badStar (s0_n1443.eval x) (bn348.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1442.eval x) (bn0.eval x) (bn20.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1689 x)
theorem s0_p1825 (x : Nat → Bool) : badStar (s0_n1492.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1097.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1689 x) (s0_p1371 x)
theorem s0_p1826 (x : Nat → Bool) : badStar (s0_n1567.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1492.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1824 x) (s0_p1825 x)
theorem s0_p1827 (x : Nat → Bool) : badStar (s0_n1569.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1567.eval x) (s0_n1568.eval x) (bn683.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1826 x) (s0_p1816 x)
theorem s0_p1828 (x : Nat → Bool) : badStar (s0_n1749.eval x) (bn685.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1748.eval x) (s0_n1569.eval x) (bn685.eval x) (bn685.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1823 x) (s0_p1827 x)
theorem s0_p1829 (x : Nat → Bool) : badStar (s0_n1530.eval x) (bn356.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1448.eval x) (bn0.eval x) (bn21.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1695 x)
theorem s0_p1830 (x : Nat → Bool) : badStar (s0_n1531.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1530.eval x) (s0_n1519.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1829 x) (s0_p1734 x)
theorem s0_p1831 (x : Nat → Bool) : badStar (s0_n1532.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1531.eval x) (s0_n1521.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1830 x) (s0_p1736 x)
theorem s0_p1832 (x : Nat → Bool) : badStar (s0_n1544.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1115.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1656 x) (s0_p1459 x)
theorem s0_p1833 (x : Nat → Bool) : badStar (s0_n1572.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1530.eval x) (s0_n1544.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1829 x) (s0_p1832 x)
theorem s0_p1834 (x : Nat → Bool) : badStar (s0_n1110.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1835 (x : Nat → Bool) : badStar (s0_n1573.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1110.eval x) (s0_n1107.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1834 x) (s0_p1705 x)
theorem s0_p1836 (x : Nat → Bool) : badStar (s0_n1574.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1496.eval x) (s0_n1573.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1704 x) (s0_p1835 x)
theorem s0_p1837 (x : Nat → Bool) : badStar (s0_n1575.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1572.eval x) (s0_n1574.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1833 x) (s0_p1836 x)
theorem s0_p1838 (x : Nat → Bool) : badStar (s0_n1576.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1532.eval x) (s0_n1575.eval x) (bn687.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1831 x) (s0_p1837 x)
theorem s0_p1839 (x : Nat → Bool) : badStar (s0_n1751.eval x) (bn688.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 4) (s0_n1749.eval x) (s0_n1576.eval x) (bn685.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1828 x) (s0_p1838 x)
theorem s0_p1840 (x : Nat → Bool) : badStar (s0_n1752.eval x) (bn688.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 5) (s0_n1750.eval x) (s0_n1751.eval x) (bn688.eval x) (bn688.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1819 x) (s0_p1839 x)
theorem s0_p1841 (x : Nat → Bool) : badStar (s0_n1753.eval x) (bn720.eval x) = (s0_n2210.eval x) := merge badStar true true true (x 6) (s0_n1738.eval x) (s0_n1752.eval x) (bn689.eval x) (bn688.eval x) (s0_n2209.eval x) (s0_n2201.eval x) (s0_p1801 x) (s0_p1840 x)
theorem s0_p1842 (x : Nat → Bool) : badStar (s0_n1754.eval x) (bn364.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1106.eval x) (bn3.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p1688 x) (s0_p1645 x)
theorem s0_p1843 (x : Nat → Bool) : badStar (s0_n1515.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1127.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1689 x) (s0_p1338 x)
theorem s0_p1844 (x : Nat → Bool) : badStar (s0_n1755.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1754.eval x) (s0_n1515.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1842 x) (s0_p1843 x)
theorem s0_p1845 (x : Nat → Bool) : badStar (s0_n1565.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1465.eval x) (s0_n1554.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1683 x) (s0_p1597 x)
theorem s0_p1846 (x : Nat → Bool) : badStar (s0_n1756.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1755.eval x) (s0_n1565.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1844 x) (s0_p1845 x)
theorem s0_p1847 (x : Nat → Bool) : badStar (s0_n1757.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1673.eval x) (s0_n1492.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1690 x) (s0_p1825 x)
theorem s0_p1848 (x : Nat → Bool) : badStar (s0_n1758.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1757.eval x) (s0_n1568.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1847 x) (s0_p1816 x)
theorem s0_p1849 (x : Nat → Bool) : badStar (s0_n1759.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1756.eval x) (s0_n1758.eval x) (bn706.eval x) (bn706.eval x) (bn0.eval x) (bn0.eval x) (s0_p1846 x) (s0_p1848 x)
theorem s0_p1850 (x : Nat → Bool) : badStar (s0_n1580.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1544.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p1696 x) (s0_p1832 x)
theorem s0_p1851 (x : Nat → Bool) : badStar (s0_n1581.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1580.eval x) (s0_n1574.eval x) (bn708.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1850 x) (s0_p1836 x)
theorem s0_p1852 (x : Nat → Bool) : badStar (s0_n1582.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1522.eval x) (s0_n1581.eval x) (bn709.eval x) (bn709.eval x) (bn0.eval x) (bn0.eval x) (s0_p1737 x) (s0_p1851 x)
theorem s0_p1853 (x : Nat → Bool) : badStar (s0_n1760.eval x) (bn716.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n1759.eval x) (s0_n1582.eval x) (bn706.eval x) (bn709.eval x) (bn0.eval x) (bn0.eval x) (s0_p1849 x) (s0_p1852 x)
theorem s0_p1854 (x : Nat → Bool) : badStar (s0_n1761.eval x) (bn721.eval x) = (s0_n2211.eval x) := merge badStar true true true (x 5) (s0_n1750.eval x) (s0_n1760.eval x) (bn688.eval x) (bn716.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1819 x) (s0_p1853 x)
theorem s0_p1855 (x : Nat → Bool) : badStar (s0_n1159.eval x) (bn364.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn1.eval x) (s0_n1114.eval x) (bn3.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p1712 x) (s0_p1743 x)
theorem s0_p1856 (x : Nat → Bool) : badStar (s0_n1762.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1452.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1643 x) (s0_p1381 x)
theorem s0_p1857 (x : Nat → Bool) : badStar (s0_n1763.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1159.eval x) (s0_n1762.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1855 x) (s0_p1856 x)
theorem s0_p1858 (x : Nat → Bool) : badStar (s0_n1764.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1456.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1592 x) (s0_p1605 x)
theorem s0_p1859 (x : Nat → Bool) : badStar (s0_n1592.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1127.eval x) (s0_n1155.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1603 x) (s0_p1606 x)
theorem s0_p1860 (x : Nat → Bool) : badStar (s0_n1765.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1764.eval x) (s0_n1592.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1858 x) (s0_p1859 x)
theorem s0_p1861 (x : Nat → Bool) : badStar (s0_n1766.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1763.eval x) (s0_n1765.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1857 x) (s0_p1860 x)
theorem s0_p1862 (x : Nat → Bool) : badStar (s0_n1589.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1452.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1645 x) (s0_p1381 x)
theorem s0_p1863 (x : Nat → Bool) : badStar (s0_n1767.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1159.eval x) (s0_n1589.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1855 x) (s0_p1862 x)
theorem s0_p1864 (x : Nat → Bool) : badStar (s0_n1591.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1456.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1655 x) (s0_p1605 x)
theorem s0_p1865 (x : Nat → Bool) : badStar (s0_n1593.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1591.eval x) (s0_n1592.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1864 x) (s0_p1859 x)
theorem s0_p1866 (x : Nat → Bool) : badStar (s0_n1768.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1767.eval x) (s0_n1593.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1863 x) (s0_p1865 x)
theorem s0_p1867 (x : Nat → Bool) : badStar (s0_n1769.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1766.eval x) (s0_n1768.eval x) (bn706.eval x) (bn706.eval x) (bn0.eval x) (bn0.eval x) (s0_p1861 x) (s0_p1866 x)
theorem s0_p1868 (x : Nat → Bool) : badStar (s0_n1173.eval x) (bn525.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1127.eval x) (bn117.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1726 x) (s0_p1603 x)
theorem s0_p1869 (x : Nat → Bool) : badStar (s0_n1610.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1110.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1595 x) (s0_p1493 x)
theorem s0_p1870 (x : Nat → Bool) : badStar (s0_n1770.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1173.eval x) (s0_n1610.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p1868 x) (s0_p1869 x)
theorem s0_p1871 (x : Nat → Bool) : badStar (s0_n1612.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1107.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1664 x) (s0_p1667 x)
theorem s0_p1872 (x : Nat → Bool) : badStar (s0_n1771.eval x) (bn433.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1452.eval x) (s0_n1186.eval x) (bn21.eval x) (bn79.eval x) (bn0.eval x) (bn0.eval x) (s0_p1665 x) (s0_p1341 x)
theorem s0_p1873 (x : Nat → Bool) : badStar (s0_n1772.eval x) (bn696.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1612.eval x) (s0_n1771.eval x) (bn349.eval x) (bn433.eval x) (bn0.eval x) (bn0.eval x) (s0_p1871 x) (s0_p1872 x)
theorem s0_p1874 (x : Nat → Bool) : badStar (s0_n1773.eval x) (bn722.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1770.eval x) (s0_n1772.eval x) (bn708.eval x) (bn696.eval x) (bn0.eval x) (bn0.eval x) (s0_p1870 x) (s0_p1873 x)
theorem s0_p1875 (x : Nat → Bool) : badStar (s0_n1134.eval x) (bn525.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn117.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1694 x) (s0_p1656 x)
theorem s0_p1876 (x : Nat → Bool) : badStar (s0_n1602.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1115.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1695 x) (s0_p1459 x)
theorem s0_p1877 (x : Nat → Bool) : badStar (s0_n1603.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1134.eval x) (s0_n1602.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p1875 x) (s0_p1876 x)
theorem s0_p1878 (x : Nat → Bool) : badStar (s0_n1604.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1110.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1703 x) (s0_p1834 x)
theorem s0_p1879 (x : Nat → Bool) : badStar (s0_n1599.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1452.eval x) (s0_n1107.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1665 x) (s0_p1705 x)
theorem s0_p1880 (x : Nat → Bool) : badStar (s0_n1605.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1604.eval x) (s0_n1599.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1878 x) (s0_p1879 x)
theorem s0_p1881 (x : Nat → Bool) : badStar (s0_n1606.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1603.eval x) (s0_n1605.eval x) (bn708.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1877 x) (s0_p1880 x)
theorem s0_p1882 (x : Nat → Bool) : badStar (s0_n1774.eval x) (bn723.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n1773.eval x) (s0_n1606.eval x) (bn722.eval x) (bn709.eval x) (bn0.eval x) (bn0.eval x) (s0_p1874 x) (s0_p1881 x)
theorem s0_p1883 (x : Nat → Bool) : badStar (s0_n1775.eval x) (bn724.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n1769.eval x) (s0_n1774.eval x) (bn706.eval x) (bn723.eval x) (bn0.eval x) (bn0.eval x) (s0_p1867 x) (s0_p1882 x)
theorem s0_p1884 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn20.eval x) = (bn0.eval x) := rfl
theorem s0_p1885 (x : Nat → Bool) : badStar (s0_n1173.eval x) (bn364.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1127.eval x) (bn3.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p1740 x) (s0_p1884 x)
theorem s0_p1886 (x : Nat → Bool) : badStar (s0_n1610.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1110.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1743 x) (s0_p1493 x)
theorem s0_p1887 (x : Nat → Bool) : badStar (s0_n1770.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1173.eval x) (s0_n1610.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1885 x) (s0_p1886 x)
theorem s0_p1888 (x : Nat → Bool) : badStar (s0_n1613.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1612.eval x) (s0_n1599.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1871 x) (s0_p1879 x)
theorem s0_p1889 (x : Nat → Bool) : badStar (s0_n1776.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1770.eval x) (s0_n1613.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1887 x) (s0_p1888 x)
theorem s0_p1890 (x : Nat → Bool) : badStar (s0_n1097.eval x) (bn20.eval x) = (bn0.eval x) := rfl
theorem s0_p1891 (x : Nat → Bool) : badStar (s0_n1134.eval x) (bn364.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn3.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p1749 x) (s0_p1890 x)
theorem s0_p1892 (x : Nat → Bool) : badStar (s0_n1602.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1115.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1750 x) (s0_p1459 x)
theorem s0_p1893 (x : Nat → Bool) : badStar (s0_n1603.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1134.eval x) (s0_n1602.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1891 x) (s0_p1892 x)
theorem s0_p1894 (x : Nat → Bool) : badStar (s0_n1606.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1603.eval x) (s0_n1605.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1893 x) (s0_p1880 x)
theorem s0_p1895 (x : Nat → Bool) : badStar (s0_n1777.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1776.eval x) (s0_n1606.eval x) (bn706.eval x) (bn706.eval x) (bn0.eval x) (bn0.eval x) (s0_p1889 x) (s0_p1894 x)
theorem s0_p1896 (x : Nat → Bool) : badStar (s0_n1619.eval x) (bn525.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1155.eval x) (bn117.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1756 x) (s0_p1767 x)
theorem s0_p1897 (x : Nat → Bool) : badStar (s0_n1620.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1100.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1605 x) (s0_p1768 x)
theorem s0_p1898 (x : Nat → Bool) : badStar (s0_n1621.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1619.eval x) (s0_n1620.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p1896 x) (s0_p1897 x)
theorem s0_p1899 (x : Nat → Bool) : badStar (s0_n1622.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1545.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1771 x) (s0_p1774 x)
theorem s0_p1900 (x : Nat → Bool) : badStar (s0_n1623.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1115.eval x) (s0_n1110.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1772 x) (s0_p1775 x)
theorem s0_p1901 (x : Nat → Bool) : badStar (s0_n1624.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1622.eval x) (s0_n1623.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1899 x) (s0_p1900 x)
theorem s0_p1902 (x : Nat → Bool) : badStar (s0_n1625.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1621.eval x) (s0_n1624.eval x) (bn708.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1898 x) (s0_p1901 x)
theorem s0_p1903 (x : Nat → Bool) : badStar (s0_n1778.eval x) (bn24.eval x) = (bn0.eval x) := rfl
theorem s0_p1904 (x : Nat → Bool) : badStar (s0_n1779.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1155.eval x) (s0_n1778.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1767 x) (s0_p1903 x)
theorem s0_p1905 (x : Nat → Bool) : badStar (s0_n1780.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1619.eval x) (s0_n1779.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p1896 x) (s0_p1904 x)
theorem s0_p1906 (x : Nat → Bool) : badStar (s0_n1452.eval x) (bn18.eval x) = (bn0.eval x) := rfl
theorem s0_p1907 (x : Nat → Bool) : badStar (s0_n1629.eval x) (bn21.eval x) = (bn0.eval x) := rfl
theorem s0_p1908 (x : Nat → Bool) : badStar (s0_n1630.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1452.eval x) (s0_n1629.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1906 x) (s0_p1907 x)
theorem s0_p1909 (x : Nat → Bool) : badStar (s0_n1100.eval x) (bn25.eval x) = (bn0.eval x) := rfl
theorem s0_p1910 (x : Nat → Bool) : badStar (s0_n1631.eval x) (bn352.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1629.eval x) (s0_n1100.eval x) (bn21.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1907 x) (s0_p1909 x)
theorem s0_p1911 (x : Nat → Bool) : badStar (s0_n1632.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1630.eval x) (s0_n1631.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1908 x) (s0_p1910 x)
theorem s0_p1912 (x : Nat → Bool) : badStar (s0_n1781.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1780.eval x) (s0_n1632.eval x) (bn708.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1905 x) (s0_p1911 x)
theorem s0_p1913 (x : Nat → Bool) : badStar (s0_n1782.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1625.eval x) (s0_n1781.eval x) (bn709.eval x) (bn709.eval x) (bn0.eval x) (bn0.eval x) (s0_p1902 x) (s0_p1912 x)
theorem s0_p1914 (x : Nat → Bool) : badStar (s0_n1783.eval x) (bn716.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n1777.eval x) (s0_n1782.eval x) (bn706.eval x) (bn709.eval x) (bn0.eval x) (bn0.eval x) (s0_p1895 x) (s0_p1913 x)
theorem s0_p1915 (x : Nat → Bool) : badStar (s0_n1784.eval x) (bn725.eval x) = (bn0.eval x) := merge badStar true true false (x 5) (s0_n1775.eval x) (s0_n1783.eval x) (bn724.eval x) (bn716.eval x) (bn0.eval x) (bn0.eval x) (s0_p1883 x) (s0_p1914 x)
theorem s0_p1916 (x : Nat → Bool) : badStar (s0_n1785.eval x) (bn726.eval x) = (s0_n2212.eval x) := merge badStar true true true (x 6) (s0_n1761.eval x) (s0_n1784.eval x) (bn721.eval x) (bn725.eval x) (s0_n2211.eval x) (bn0.eval x) (s0_p1854 x) (s0_p1915 x)
theorem s0_p1917 (x : Nat → Bool) : badStar (s0_n1786.eval x) (bn727.eval x) = (s0_n2213.eval x) := merge badStar true true true (x 7) (s0_n1753.eval x) (s0_n1785.eval x) (bn720.eval x) (bn726.eval x) (s0_n2210.eval x) (s0_n2212.eval x) (s0_p1841 x) (s0_p1916 x)
theorem s0_p1918 (x : Nat → Bool) : badStar (s0_n1787.eval x) (bn728.eval x) = (s0_n2213.eval x) := merge badStar true true false (x 8) (s0_n1729.eval x) (s0_n1786.eval x) (bn719.eval x) (bn727.eval x) (s0_n2213.eval x) (s0_n2213.eval x) (s0_p1783 x) (s0_p1917 x)
def s0_n2214 : Tree Nat := .node 9 s0_n2208 s0_n2213
theorem s0_p1919 (x : Nat → Bool) : badStar (s0_n1788.eval x) (bn729.eval x) = (s0_n2214.eval x) := merge badStar true true true (x 9) (s0_n1639.eval x) (s0_n1787.eval x) (bn682.eval x) (bn728.eval x) (s0_n2208.eval x) (s0_n2213.eval x) (s0_p1566 x) (s0_p1918 x)
theorem s0_p1920 (x : Nat → Bool) : badStar (s0_n1442.eval x) (bn53.eval x) = (bn0.eval x) := rfl
theorem s0_p1921 (x : Nat → Bool) : badStar (s0_n1443.eval x) (bn385.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1442.eval x) (bn0.eval x) (bn53.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1920 x)
theorem s0_p1922 (x : Nat → Bool) : badStar (s0_n1106.eval x) (bn53.eval x) = (bn0.eval x) := rfl
theorem s0_p1923 (x : Nat → Bool) : badStar (s0_n1444.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1097.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1922 x) (s0_p1322 x)
theorem s0_p1924 (x : Nat → Bool) : badStar (s0_n1445.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1444.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1921 x) (s0_p1923 x)
theorem s0_p1925 (x : Nat → Bool) : badStar (s0_n1652.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1447.eval x) (s0_n1554.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1327 x) (s0_p1470 x)
theorem s0_p1926 (x : Nat → Bool) : badStar (s0_n1653.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1445.eval x) (s0_n1652.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1924 x) (s0_p1925 x)
theorem s0_p1927 (x : Nat → Bool) : badStar (s0_n1114.eval x) (bn53.eval x) = (bn0.eval x) := rfl
theorem s0_p1928 (x : Nat → Bool) : badStar (s0_n1453.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1452.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1927 x) (s0_p1334 x)
theorem s0_p1929 (x : Nat → Bool) : badStar (s0_n1454.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1453.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1921 x) (s0_p1928 x)
theorem s0_p1930 (x : Nat → Bool) : badStar (s0_n1654.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1455.eval x) (s0_n1558.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1339 x) (s0_p1474 x)
theorem s0_p1931 (x : Nat → Bool) : badStar (s0_n1655.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1454.eval x) (s0_n1654.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1929 x) (s0_p1930 x)
theorem s0_p1932 (x : Nat → Bool) : badStar (s0_n1656.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1653.eval x) (s0_n1655.eval x) (bn731.eval x) (bn731.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1926 x) (s0_p1931 x)
theorem s0_p1933 (x : Nat → Bool) : badStar (s0_n1789.eval x) (bn732.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1656.eval x) (bn0.eval x) (bn731.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p1932 x)
theorem s0_p1934 (x : Nat → Bool) : badStar (s0_n1790.eval x) (bn733.eval x) = (s0_n2203.eval x) := merge badStar true true true (x 5) (s0_n1103.eval x) (s0_n1789.eval x) (bn0.eval x) (bn732.eval x) (s0_n2200.eval x) (s0_n2202.eval x) (s0_p1318 x) (s0_p1933 x)
theorem s0_p1935 (x : Nat → Bool) : badStar (s0_n1133.eval x) (bn385.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1106.eval x) (bn0.eval x) (bn53.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1922 x)
theorem s0_p1936 (x : Nat → Bool) : badStar (s0_n1463.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1448.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1922 x) (s0_p1329 x)
theorem s0_p1937 (x : Nat → Bool) : badStar (s0_n1464.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1463.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1935 x) (s0_p1936 x)
theorem s0_p1938 (x : Nat → Bool) : badStar (s0_n1468.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1464.eval x) (s0_n1467.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1937 x) (s0_p1354 x)
theorem s0_p1939 (x : Nat → Bool) : badStar (s0_n1455.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1127.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1922 x) (s0_p1356 x)
theorem s0_p1940 (x : Nat → Bool) : badStar (s0_n1469.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1455.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1921 x) (s0_p1939 x)
theorem s0_p1941 (x : Nat → Bool) : badStar (s0_n1472.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1469.eval x) (s0_n1471.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1940 x) (s0_p1361 x)
theorem s0_p1942 (x : Nat → Bool) : badStar (s0_n1473.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1468.eval x) (s0_n1472.eval x) (bn731.eval x) (bn731.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1938 x) (s0_p1941 x)
theorem s0_p1943 (x : Nat → Bool) : badStar (s0_n1474.eval x) (bn732.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1473.eval x) (bn0.eval x) (bn731.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p1942 x)
theorem s0_p1944 (x : Nat → Bool) : badStar (s0_n1475.eval x) (bn385.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1114.eval x) (bn0.eval x) (bn53.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1927 x)
theorem s0_p1945 (x : Nat → Bool) : badStar (s0_n1104.eval x) (bn53.eval x) = (bn0.eval x) := rfl
theorem s0_p1946 (x : Nat → Bool) : badStar (s0_n1476.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1155.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1945 x) (s0_p1367 x)
theorem s0_p1947 (x : Nat → Bool) : badStar (s0_n1477.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1476.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1944 x) (s0_p1946 x)
theorem s0_p1948 (x : Nat → Bool) : badStar (s0_n1480.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1477.eval x) (s0_n1479.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1947 x) (s0_p1374 x)
theorem s0_p1949 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn53.eval x) = (bn0.eval x) := rfl
theorem s0_p1950 (x : Nat → Bool) : badStar (s0_n1481.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1127.eval x) (s0_n1110.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1949 x) (s0_p1377 x)
theorem s0_p1951 (x : Nat → Bool) : badStar (s0_n1482.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1481.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1944 x) (s0_p1950 x)
theorem s0_p1952 (x : Nat → Bool) : badStar (s0_n1485.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1482.eval x) (s0_n1484.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1951 x) (s0_p1386 x)
theorem s0_p1953 (x : Nat → Bool) : badStar (s0_n1486.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1480.eval x) (s0_n1485.eval x) (bn731.eval x) (bn731.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1948 x) (s0_p1952 x)
theorem s0_p1954 (x : Nat → Bool) : badStar (s0_n1487.eval x) (bn732.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1486.eval x) (bn0.eval x) (bn731.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p1953 x)
theorem s0_p1955 (x : Nat → Bool) : badStar (s0_n1488.eval x) (bn732.eval x) = (s0_n2202.eval x) := merge badStar true false false (x 5) (s0_n1474.eval x) (s0_n1487.eval x) (bn732.eval x) (bn732.eval x) (s0_n2202.eval x) (s0_n2202.eval x) (s0_p1943 x) (s0_p1954 x)
theorem s0_p1956 (x : Nat → Bool) : badStar (s0_n1791.eval x) (bn734.eval x) = (s0_n2204.eval x) := merge badStar true true true (x 6) (s0_n1790.eval x) (s0_n1488.eval x) (bn733.eval x) (bn732.eval x) (s0_n2203.eval x) (s0_n2202.eval x) (s0_p1934 x) (s0_p1955 x)
theorem s0_p1957 (x : Nat → Bool) : badStar (s0_n1641.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1442.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p1351 x)
theorem s0_p1958 (x : Nat → Bool) : badStar (s0_n1792.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1641.eval x) (s0_n1466.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1957 x) (s0_p1353 x)
theorem s0_p1959 (x : Nat → Bool) : badStar (s0_n1793.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1464.eval x) (s0_n1792.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1937 x) (s0_p1958 x)
theorem s0_p1960 (x : Nat → Bool) : badStar (s0_n1794.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1793.eval x) (s0_n1472.eval x) (bn731.eval x) (bn731.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1959 x) (s0_p1941 x)
theorem s0_p1961 (x : Nat → Bool) : badStar (s0_n1795.eval x) (bn732.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1794.eval x) (bn0.eval x) (bn731.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p1960 x)
theorem s0_p1962 (x : Nat → Bool) : badStar (s0_n1448.eval x) (bn53.eval x) = (bn0.eval x) := rfl
theorem s0_p1963 (x : Nat → Bool) : badStar (s0_n1490.eval x) (bn385.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1448.eval x) (bn0.eval x) (bn53.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p1962 x)
theorem s0_p1964 (x : Nat → Bool) : badStar (s0_n1491.eval x) (bn730.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1476.eval x) (bn385.eval x) (bn387.eval x) (bn0.eval x) (bn0.eval x) (s0_p1963 x) (s0_p1946 x)
theorem s0_p1965 (x : Nat → Bool) : badStar (s0_n1494.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1491.eval x) (s0_n1493.eval x) (bn730.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1964 x) (s0_p1398 x)
theorem s0_p1966 (x : Nat → Bool) : badStar (s0_n1495.eval x) (bn730.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1481.eval x) (bn385.eval x) (bn387.eval x) (bn0.eval x) (bn0.eval x) (s0_p1963 x) (s0_p1950 x)
theorem s0_p1967 (x : Nat → Bool) : badStar (s0_n1498.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1495.eval x) (s0_n1497.eval x) (bn730.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1966 x) (s0_p1404 x)
theorem s0_p1968 (x : Nat → Bool) : badStar (s0_n1499.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1494.eval x) (s0_n1498.eval x) (bn731.eval x) (bn731.eval x) (bn0.eval x) (bn0.eval x) (s0_p1965 x) (s0_p1967 x)
theorem s0_p1969 (x : Nat → Bool) : badStar (s0_n1500.eval x) (bn731.eval x) = (s0_n2205.eval x) := merge badStar true false true (x 4) (s0_n1473.eval x) (s0_n1499.eval x) (bn731.eval x) (bn731.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1942 x) (s0_p1968 x)
theorem s0_p1970 (x : Nat → Bool) : badStar (s0_n1796.eval x) (bn735.eval x) = (s0_n2206.eval x) := merge badStar true true true (x 5) (s0_n1795.eval x) (s0_n1500.eval x) (bn732.eval x) (bn731.eval x) (s0_n2202.eval x) (s0_n2205.eval x) (s0_p1961 x) (s0_p1969 x)
theorem s0_p1971 (x : Nat → Bool) : badStar (s0_n1492.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1097.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1920 x) (s0_p1322 x)
theorem s0_p1972 (x : Nat → Bool) : badStar (s0_n1502.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1492.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1935 x) (s0_p1971 x)
theorem s0_p1973 (x : Nat → Bool) : badStar (s0_n1797.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n1504.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1360 x) (s0_p1412 x)
theorem s0_p1974 (x : Nat → Bool) : badStar (s0_n1798.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1502.eval x) (s0_n1797.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1972 x) (s0_p1973 x)
theorem s0_p1975 (x : Nat → Bool) : badStar (s0_n1507.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1444.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1935 x) (s0_p1923 x)
theorem s0_p1976 (x : Nat → Bool) : badStar (s0_n1799.eval x) (bn543.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1153.eval x) (bn0.eval x) (bn48.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p1328 x)
theorem s0_p1977 (x : Nat → Bool) : badStar (s0_n1800.eval x) (bn668.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1799.eval x) (s0_n1504.eval x) (bn543.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1976 x) (s0_p1412 x)
theorem s0_p1978 (x : Nat → Bool) : badStar (s0_n1801.eval x) (bn736.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1507.eval x) (s0_n1800.eval x) (bn730.eval x) (bn668.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1975 x) (s0_p1977 x)
theorem s0_p1979 (x : Nat → Bool) : badStar (s0_n1802.eval x) (bn737.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1798.eval x) (s0_n1801.eval x) (bn731.eval x) (bn736.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1974 x) (s0_p1978 x)
theorem s0_p1980 (x : Nat → Bool) : badStar (s0_n1512.eval x) (bn385.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1104.eval x) (bn0.eval x) (bn53.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p1945 x)
theorem s0_p1981 (x : Nat → Bool) : badStar (s0_n1513.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1155.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1962 x) (s0_p1367 x)
theorem s0_p1982 (x : Nat → Bool) : badStar (s0_n1514.eval x) (bn730.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1512.eval x) (s0_n1513.eval x) (bn385.eval x) (bn387.eval x) (bn0.eval x) (bn0.eval x) (s0_p1980 x) (s0_p1981 x)
theorem s0_p1983 (x : Nat → Bool) : badStar (s0_n1518.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1514.eval x) (s0_n1517.eval x) (bn730.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1982 x) (s0_p1425 x)
theorem s0_p1984 (x : Nat → Bool) : badStar (s0_n1519.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1107.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1962 x) (s0_p1384 x)
theorem s0_p1985 (x : Nat → Bool) : badStar (s0_n1520.eval x) (bn730.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1519.eval x) (bn385.eval x) (bn387.eval x) (bn0.eval x) (bn0.eval x) (s0_p1963 x) (s0_p1984 x)
theorem s0_p1986 (x : Nat → Bool) : badStar (s0_n1522.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1520.eval x) (s0_n1521.eval x) (bn730.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p1985 x) (s0_p1429 x)
theorem s0_p1987 (x : Nat → Bool) : badStar (s0_n1523.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1518.eval x) (s0_n1522.eval x) (bn731.eval x) (bn731.eval x) (bn0.eval x) (bn0.eval x) (s0_p1983 x) (s0_p1986 x)
theorem s0_p1988 (x : Nat → Bool) : badStar (s0_n1803.eval x) (bn738.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1802.eval x) (s0_n1523.eval x) (bn737.eval x) (bn731.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1979 x) (s0_p1987 x)
theorem s0_p1989 (x : Nat → Bool) : badStar (s0_n1105.eval x) (bn385.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1104.eval x) (bn0.eval x) (bn53.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1945 x)
theorem s0_p1990 (x : Nat → Bool) : badStar (s0_n1525.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1155.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1927 x) (s0_p1367 x)
theorem s0_p1991 (x : Nat → Bool) : badStar (s0_n1526.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1105.eval x) (s0_n1525.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1989 x) (s0_p1990 x)
theorem s0_p1992 (x : Nat → Bool) : badStar (s0_n1529.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1526.eval x) (s0_n1528.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1991 x) (s0_p1437 x)
theorem s0_p1993 (x : Nat → Bool) : badStar (s0_n1530.eval x) (bn385.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1448.eval x) (bn0.eval x) (bn53.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1962 x)
theorem s0_p1994 (x : Nat → Bool) : badStar (s0_n1531.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1530.eval x) (s0_n1519.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1993 x) (s0_p1984 x)
theorem s0_p1995 (x : Nat → Bool) : badStar (s0_n1532.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1531.eval x) (s0_n1521.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1994 x) (s0_p1429 x)
theorem s0_p1996 (x : Nat → Bool) : badStar (s0_n1533.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1529.eval x) (s0_n1532.eval x) (bn731.eval x) (bn731.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1992 x) (s0_p1995 x)
theorem s0_p1997 (x : Nat → Bool) : badStar (s0_n1456.eval x) (bn53.eval x) = (bn0.eval x) := rfl
theorem s0_p1998 (x : Nat → Bool) : badStar (s0_n1541.eval x) (bn385.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1456.eval x) (bn0.eval x) (bn53.eval x) (bn0.eval x) (bn0.eval x) (s0_p1337 x) (s0_p1997 x)
theorem s0_p1999 (x : Nat → Bool) : badStar (s0_n1536.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1535.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1997 x) (s0_p1446 x)
theorem s0_p2000 (x : Nat → Bool) : badStar (s0_n1723.eval x) (bn730.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1541.eval x) (s0_n1536.eval x) (bn385.eval x) (bn387.eval x) (bn0.eval x) (bn0.eval x) (s0_p1998 x) (s0_p1999 x)
theorem s0_p2001 (x : Nat → Bool) : badStar (s0_n1804.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1107.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p1383 x)
theorem s0_p2002 (x : Nat → Bool) : badStar (s0_n1805.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1804.eval x) (s0_n1538.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p2001 x) (s0_p1451 x)
theorem s0_p2003 (x : Nat → Bool) : badStar (s0_n1806.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1723.eval x) (s0_n1805.eval x) (bn730.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p2000 x) (s0_p2002 x)
theorem s0_p2004 (x : Nat → Bool) : badStar (s0_n1155.eval x) (bn53.eval x) = (bn0.eval x) := rfl
theorem s0_p2005 (x : Nat → Bool) : badStar (s0_n1542.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1155.eval x) (s0_n1100.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p2004 x) (s0_p1456 x)
theorem s0_p2006 (x : Nat → Bool) : badStar (s0_n1543.eval x) (bn730.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1541.eval x) (s0_n1542.eval x) (bn385.eval x) (bn387.eval x) (bn0.eval x) (bn0.eval x) (s0_p1998 x) (s0_p2005 x)
theorem s0_p2007 (x : Nat → Bool) : badStar (s0_n1548.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1543.eval x) (s0_n1547.eval x) (bn730.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p2006 x) (s0_p1463 x)
theorem s0_p2008 (x : Nat → Bool) : badStar (s0_n1807.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1806.eval x) (s0_n1548.eval x) (bn731.eval x) (bn731.eval x) (bn0.eval x) (bn0.eval x) (s0_p2003 x) (s0_p2007 x)
theorem s0_p2009 (x : Nat → Bool) : badStar (s0_n1808.eval x) (bn731.eval x) = (s0_n2205.eval x) := merge badStar true false true (x 4) (s0_n1533.eval x) (s0_n1807.eval x) (bn731.eval x) (bn731.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1996 x) (s0_p2008 x)
theorem s0_p2010 (x : Nat → Bool) : badStar (s0_n1809.eval x) (bn739.eval x) = (s0_n2205.eval x) := merge badStar true true false (x 5) (s0_n1803.eval x) (s0_n1808.eval x) (bn738.eval x) (bn731.eval x) (s0_n2205.eval x) (s0_n2205.eval x) (s0_p1988 x) (s0_p2009 x)
theorem s0_p2011 (x : Nat → Bool) : badStar (s0_n1810.eval x) (bn740.eval x) = (s0_n2207.eval x) := merge badStar true true true (x 6) (s0_n1796.eval x) (s0_n1809.eval x) (bn735.eval x) (bn739.eval x) (s0_n2206.eval x) (s0_n2205.eval x) (s0_p1970 x) (s0_p2010 x)
theorem s0_p2012 (x : Nat → Bool) : badStar (s0_n1811.eval x) (bn741.eval x) = (s0_n2208.eval x) := merge badStar true true true (x 7) (s0_n1791.eval x) (s0_n1810.eval x) (bn734.eval x) (bn740.eval x) (s0_n2204.eval x) (s0_n2207.eval x) (s0_p1956 x) (s0_p2011 x)
theorem s0_p2013 (x : Nat → Bool) : badStar (s0_n1812.eval x) (bn655.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1512.eval x) (s0_n1449.eval x) (bn337.eval x) (bn340.eval x) (bn0.eval x) (bn0.eval x) (s0_p1420 x) (s0_p1330 x)
theorem s0_p2014 (x : Nat → Bool) : badStar (s0_n1813.eval x) (bn742.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1507.eval x) (s0_n1812.eval x) (bn730.eval x) (bn655.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1975 x) (s0_p2013 x)
theorem s0_p2015 (x : Nat → Bool) : badStar (s0_n1557.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1453.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1935 x) (s0_p1928 x)
theorem s0_p2016 (x : Nat → Bool) : badStar (s0_n1814.eval x) (bn657.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1527.eval x) (s0_n1457.eval x) (bn337.eval x) (bn133.eval x) (bn0.eval x) (bn0.eval x) (s0_p1436 x) (s0_p1342 x)
theorem s0_p2017 (x : Nat → Bool) : badStar (s0_n1815.eval x) (bn743.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1557.eval x) (s0_n1814.eval x) (bn730.eval x) (bn657.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2015 x) (s0_p2016 x)
theorem s0_p2018 (x : Nat → Bool) : badStar (s0_n1816.eval x) (bn744.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1813.eval x) (s0_n1815.eval x) (bn742.eval x) (bn743.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2014 x) (s0_p2017 x)
theorem s0_p2019 (x : Nat → Bool) : badStar (s0_n1817.eval x) (bn745.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1816.eval x) (bn0.eval x) (bn744.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p2018 x)
theorem s0_p2020 (x : Nat → Bool) : badStar (s0_n1818.eval x) (bn746.eval x) = (s0_n2203.eval x) := merge badStar true true true (x 5) (s0_n1103.eval x) (s0_n1817.eval x) (bn0.eval x) (bn745.eval x) (s0_n2200.eval x) (s0_n2202.eval x) (s0_p1318 x) (s0_p2019 x)
theorem s0_p2021 (x : Nat → Bool) : badStar (s0_n1515.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1127.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1920 x) (s0_p1356 x)
theorem s0_p2022 (x : Nat → Bool) : badStar (s0_n1564.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1515.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1935 x) (s0_p2021 x)
theorem s0_p2023 (x : Nat → Bool) : badStar (s0_n1566.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1564.eval x) (s0_n1565.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2022 x) (s0_p1482 x)
theorem s0_p2024 (x : Nat → Bool) : badStar (s0_n1567.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1492.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1921 x) (s0_p1971 x)
theorem s0_p2025 (x : Nat → Bool) : badStar (s0_n1569.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1567.eval x) (s0_n1568.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2024 x) (s0_p1485 x)
theorem s0_p2026 (x : Nat → Bool) : badStar (s0_n1570.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1566.eval x) (s0_n1569.eval x) (bn731.eval x) (bn731.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2023 x) (s0_p2025 x)
theorem s0_p2027 (x : Nat → Bool) : badStar (s0_n1571.eval x) (bn732.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1570.eval x) (bn0.eval x) (bn731.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p2026 x)
theorem s0_p2028 (x : Nat → Bool) : badStar (s0_n1097.eval x) (bn53.eval x) = (bn0.eval x) := rfl
theorem s0_p2029 (x : Nat → Bool) : badStar (s0_n1544.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1115.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p2028 x) (s0_p1490 x)
theorem s0_p2030 (x : Nat → Bool) : badStar (s0_n1572.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1530.eval x) (s0_n1544.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1993 x) (s0_p2029 x)
theorem s0_p2031 (x : Nat → Bool) : badStar (s0_n1575.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1572.eval x) (s0_n1574.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2030 x) (s0_p1495 x)
theorem s0_p2032 (x : Nat → Bool) : badStar (s0_n1576.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1532.eval x) (s0_n1575.eval x) (bn731.eval x) (bn731.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p1995 x) (s0_p2031 x)
theorem s0_p2033 (x : Nat → Bool) : badStar (s0_n1577.eval x) (bn732.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1576.eval x) (bn0.eval x) (bn731.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p2032 x)
theorem s0_p2034 (x : Nat → Bool) : badStar (s0_n1578.eval x) (bn732.eval x) = (s0_n2202.eval x) := merge badStar true false false (x 5) (s0_n1571.eval x) (s0_n1577.eval x) (bn732.eval x) (bn732.eval x) (s0_n2202.eval x) (s0_n2202.eval x) (s0_p2027 x) (s0_p2033 x)
theorem s0_p2035 (x : Nat → Bool) : badStar (s0_n1819.eval x) (bn747.eval x) = (s0_n2204.eval x) := merge badStar true true true (x 6) (s0_n1818.eval x) (s0_n1578.eval x) (bn746.eval x) (bn732.eval x) (s0_n2203.eval x) (s0_n2202.eval x) (s0_p2020 x) (s0_p2034 x)
theorem s0_p2036 (x : Nat → Bool) : badStar (s0_n1820.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1508.eval x) (s0_n1554.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1416 x) (s0_p1470 x)
theorem s0_p2037 (x : Nat → Bool) : badStar (s0_n1821.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1567.eval x) (s0_n1820.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2024 x) (s0_p2036 x)
theorem s0_p2038 (x : Nat → Bool) : badStar (s0_n1822.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1566.eval x) (s0_n1821.eval x) (bn731.eval x) (bn731.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2023 x) (s0_p2037 x)
theorem s0_p2039 (x : Nat → Bool) : badStar (s0_n1823.eval x) (bn732.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1822.eval x) (bn0.eval x) (bn731.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p2038 x)
theorem s0_p2040 (x : Nat → Bool) : badStar (s0_n1580.eval x) (bn730.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1544.eval x) (bn385.eval x) (bn387.eval x) (bn0.eval x) (bn0.eval x) (s0_p1963 x) (s0_p2029 x)
theorem s0_p2041 (x : Nat → Bool) : badStar (s0_n1581.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1580.eval x) (s0_n1574.eval x) (bn730.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p2040 x) (s0_p1495 x)
theorem s0_p2042 (x : Nat → Bool) : badStar (s0_n1582.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1522.eval x) (s0_n1581.eval x) (bn731.eval x) (bn731.eval x) (bn0.eval x) (bn0.eval x) (s0_p1986 x) (s0_p2041 x)
theorem s0_p2043 (x : Nat → Bool) : badStar (s0_n1583.eval x) (bn731.eval x) = (s0_n2205.eval x) := merge badStar true false true (x 4) (s0_n1570.eval x) (s0_n1582.eval x) (bn731.eval x) (bn731.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2026 x) (s0_p2042 x)
theorem s0_p2044 (x : Nat → Bool) : badStar (s0_n1824.eval x) (bn735.eval x) = (s0_n2206.eval x) := merge badStar true true true (x 5) (s0_n1823.eval x) (s0_n1583.eval x) (bn732.eval x) (bn731.eval x) (s0_n2202.eval x) (s0_n2205.eval x) (s0_p2039 x) (s0_p2043 x)
theorem s0_p2045 (x : Nat → Bool) : badStar (s0_n1483.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1452.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1920 x) (s0_p1334 x)
theorem s0_p2046 (x : Nat → Bool) : badStar (s0_n1585.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1483.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1944 x) (s0_p2045 x)
theorem s0_p2047 (x : Nat → Bool) : badStar (s0_n1825.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1541.eval x) (s0_n1592.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p1454 x) (s0_p1515 x)
theorem s0_p2048 (x : Nat → Bool) : badStar (s0_n1826.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1585.eval x) (s0_n1825.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2046 x) (s0_p2047 x)
theorem s0_p2049 (x : Nat → Bool) : badStar (s0_n1589.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1452.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1922 x) (s0_p1334 x)
theorem s0_p2050 (x : Nat → Bool) : badStar (s0_n1590.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1589.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1944 x) (s0_p2049 x)
theorem s0_p2051 (x : Nat → Bool) : badStar (s0_n1827.eval x) (bn657.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1591.eval x) (s0_n1586.eval x) (bn337.eval x) (bn133.eval x) (bn0.eval x) (bn0.eval x) (s0_p1514 x) (s0_p1509 x)
theorem s0_p2052 (x : Nat → Bool) : badStar (s0_n1828.eval x) (bn743.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1590.eval x) (s0_n1827.eval x) (bn730.eval x) (bn657.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2050 x) (s0_p2051 x)
theorem s0_p2053 (x : Nat → Bool) : badStar (s0_n1829.eval x) (bn748.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1826.eval x) (s0_n1828.eval x) (bn731.eval x) (bn743.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2048 x) (s0_p2052 x)
theorem s0_p2054 (x : Nat → Bool) : badStar (s0_n1128.eval x) (bn385.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn0.eval x) (bn53.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p1949 x)
theorem s0_p2055 (x : Nat → Bool) : badStar (s0_n1596.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1110.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1962 x) (s0_p1377 x)
theorem s0_p2056 (x : Nat → Bool) : badStar (s0_n1597.eval x) (bn730.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1128.eval x) (s0_n1596.eval x) (bn385.eval x) (bn387.eval x) (bn0.eval x) (bn0.eval x) (s0_p2054 x) (s0_p2055 x)
theorem s0_p2057 (x : Nat → Bool) : badStar (s0_n1601.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1597.eval x) (s0_n1600.eval x) (bn730.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p2056 x) (s0_p1524 x)
theorem s0_p2058 (x : Nat → Bool) : badStar (s0_n1134.eval x) (bn385.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn0.eval x) (bn53.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p2028 x)
theorem s0_p2059 (x : Nat → Bool) : badStar (s0_n1602.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1115.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1962 x) (s0_p1490 x)
theorem s0_p2060 (x : Nat → Bool) : badStar (s0_n1603.eval x) (bn730.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1134.eval x) (s0_n1602.eval x) (bn385.eval x) (bn387.eval x) (bn0.eval x) (bn0.eval x) (s0_p2058 x) (s0_p2059 x)
theorem s0_p2061 (x : Nat → Bool) : badStar (s0_n1606.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1603.eval x) (s0_n1605.eval x) (bn730.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p2060 x) (s0_p1530 x)
theorem s0_p2062 (x : Nat → Bool) : badStar (s0_n1607.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1601.eval x) (s0_n1606.eval x) (bn731.eval x) (bn731.eval x) (bn0.eval x) (bn0.eval x) (s0_p2057 x) (s0_p2061 x)
theorem s0_p2063 (x : Nat → Bool) : badStar (s0_n1830.eval x) (bn749.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1829.eval x) (s0_n1607.eval x) (bn748.eval x) (bn731.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2053 x) (s0_p2062 x)
theorem s0_p2064 (x : Nat → Bool) : badStar (s0_n1609.eval x) (bn385.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1127.eval x) (bn0.eval x) (bn53.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1949 x)
theorem s0_p2065 (x : Nat → Bool) : badStar (s0_n1610.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1110.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1927 x) (s0_p1377 x)
theorem s0_p2066 (x : Nat → Bool) : badStar (s0_n1611.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1609.eval x) (s0_n1610.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2064 x) (s0_p2065 x)
theorem s0_p2067 (x : Nat → Bool) : badStar (s0_n1614.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1611.eval x) (s0_n1613.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2066 x) (s0_p1538 x)
theorem s0_p2068 (x : Nat → Bool) : badStar (s0_n1615.eval x) (bn385.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1097.eval x) (bn0.eval x) (bn53.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2028 x)
theorem s0_p2069 (x : Nat → Bool) : badStar (s0_n1616.eval x) (bn730.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1615.eval x) (s0_n1602.eval x) (bn385.eval x) (bn387.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2068 x) (s0_p2059 x)
theorem s0_p2070 (x : Nat → Bool) : badStar (s0_n1617.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1616.eval x) (s0_n1605.eval x) (bn730.eval x) (bn662.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2069 x) (s0_p1530 x)
theorem s0_p2071 (x : Nat → Bool) : badStar (s0_n1618.eval x) (bn731.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1614.eval x) (s0_n1617.eval x) (bn731.eval x) (bn731.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2067 x) (s0_p2070 x)
theorem s0_p2072 (x : Nat → Bool) : badStar (s0_n1619.eval x) (bn385.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1155.eval x) (bn0.eval x) (bn53.eval x) (bn0.eval x) (bn0.eval x) (s0_p1337 x) (s0_p2004 x)
theorem s0_p2073 (x : Nat → Bool) : badStar (s0_n1620.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1100.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p1997 x) (s0_p1456 x)
theorem s0_p2074 (x : Nat → Bool) : badStar (s0_n1621.eval x) (bn730.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1619.eval x) (s0_n1620.eval x) (bn385.eval x) (bn387.eval x) (bn0.eval x) (bn0.eval x) (s0_p2072 x) (s0_p2073 x)
theorem s0_p2075 (x : Nat → Bool) : badStar (s0_n1625.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1621.eval x) (s0_n1624.eval x) (bn730.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p2074 x) (s0_p1550 x)
theorem s0_p2076 (x : Nat → Bool) : badStar (s0_n1778.eval x) (bn50.eval x) = (bn0.eval x) := rfl
theorem s0_p2077 (x : Nat → Bool) : badStar (s0_n1779.eval x) (bn387.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1155.eval x) (s0_n1778.eval x) (bn53.eval x) (bn50.eval x) (bn0.eval x) (bn0.eval x) (s0_p2004 x) (s0_p2076 x)
theorem s0_p2078 (x : Nat → Bool) : badStar (s0_n1780.eval x) (bn730.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1619.eval x) (s0_n1779.eval x) (bn385.eval x) (bn387.eval x) (bn0.eval x) (bn0.eval x) (s0_p2072 x) (s0_p2077 x)
theorem s0_p2079 (x : Nat → Bool) : badStar (s0_n1831.eval x) (bn337.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1629.eval x) (bn0.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1392 x) (s0_p1556 x)
theorem s0_p2080 (x : Nat → Bool) : badStar (s0_n1832.eval x) (bn662.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1831.eval x) (s0_n1631.eval x) (bn337.eval x) (bn388.eval x) (bn0.eval x) (bn0.eval x) (s0_p2079 x) (s0_p1558 x)
theorem s0_p2081 (x : Nat → Bool) : badStar (s0_n1833.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1780.eval x) (s0_n1832.eval x) (bn730.eval x) (bn662.eval x) (bn0.eval x) (bn0.eval x) (s0_p2078 x) (s0_p2080 x)
theorem s0_p2082 (x : Nat → Bool) : badStar (s0_n1834.eval x) (bn731.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1625.eval x) (s0_n1833.eval x) (bn731.eval x) (bn731.eval x) (bn0.eval x) (bn0.eval x) (s0_p2075 x) (s0_p2081 x)
theorem s0_p2083 (x : Nat → Bool) : badStar (s0_n1835.eval x) (bn731.eval x) = (s0_n2205.eval x) := merge badStar true false true (x 4) (s0_n1618.eval x) (s0_n1834.eval x) (bn731.eval x) (bn731.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2071 x) (s0_p2082 x)
theorem s0_p2084 (x : Nat → Bool) : badStar (s0_n1836.eval x) (bn750.eval x) = (s0_n2205.eval x) := merge badStar true true false (x 5) (s0_n1830.eval x) (s0_n1835.eval x) (bn749.eval x) (bn731.eval x) (s0_n2205.eval x) (s0_n2205.eval x) (s0_p2063 x) (s0_p2083 x)
theorem s0_p2085 (x : Nat → Bool) : badStar (s0_n1837.eval x) (bn751.eval x) = (s0_n2207.eval x) := merge badStar true true true (x 6) (s0_n1824.eval x) (s0_n1836.eval x) (bn735.eval x) (bn750.eval x) (s0_n2206.eval x) (s0_n2205.eval x) (s0_p2044 x) (s0_p2084 x)
theorem s0_p2086 (x : Nat → Bool) : badStar (s0_n1838.eval x) (bn752.eval x) = (s0_n2208.eval x) := merge badStar true true true (x 7) (s0_n1819.eval x) (s0_n1837.eval x) (bn747.eval x) (bn751.eval x) (s0_n2204.eval x) (s0_n2207.eval x) (s0_p2035 x) (s0_p2085 x)
theorem s0_p2087 (x : Nat → Bool) : badStar (s0_n1839.eval x) (bn753.eval x) = (s0_n2208.eval x) := merge badStar true true false (x 8) (s0_n1811.eval x) (s0_n1838.eval x) (bn741.eval x) (bn752.eval x) (s0_n2208.eval x) (s0_n2208.eval x) (s0_p2012 x) (s0_p2086 x)
theorem s0_p2088 (x : Nat → Bool) : badStar (s0_n1643.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1446.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1740 x) (s0_p1325 x)
theorem s0_p2089 (x : Nat → Bool) : badStar (s0_n1447.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1104.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1325 x) (s0_p1574 x)
theorem s0_p2090 (x : Nat → Bool) : badStar (s0_n1644.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1643.eval x) (s0_n1447.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2088 x) (s0_p2089 x)
theorem s0_p2091 (x : Nat → Bool) : badStar (s0_n1645.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1642.eval x) (s0_n1644.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1570 x) (s0_p2090 x)
theorem s0_p2092 (x : Nat → Bool) : badStar (s0_n1648.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1124.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1740 x) (s0_p1370 x)
theorem s0_p2093 (x : Nat → Bool) : badStar (s0_n1649.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1648.eval x) (s0_n1447.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2092 x) (s0_p2089 x)
theorem s0_p2094 (x : Nat → Bool) : badStar (s0_n1650.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1647.eval x) (s0_n1649.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1581 x) (s0_p2093 x)
theorem s0_p2095 (x : Nat → Bool) : badStar (s0_n1651.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1645.eval x) (s0_n1650.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2091 x) (s0_p2094 x)
theorem s0_p2096 (x : Nat → Bool) : badStar (s0_n1445.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1444.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1824 x) (s0_p1719 x)
theorem s0_p2097 (x : Nat → Bool) : badStar (s0_n1446.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2098 (x : Nat → Bool) : badStar (s0_n1447.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1104.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2097 x) (s0_p1402 x)
theorem s0_p2099 (x : Nat → Bool) : badStar (s0_n1114.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p2100 (x : Nat → Bool) : badStar (s0_n1554.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1448.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p2099 x) (s0_p1596 x)
theorem s0_p2101 (x : Nat → Bool) : badStar (s0_n1652.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1447.eval x) (s0_n1554.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2098 x) (s0_p2100 x)
theorem s0_p2102 (x : Nat → Bool) : badStar (s0_n1653.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1445.eval x) (s0_n1652.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2096 x) (s0_p2101 x)
theorem s0_p2103 (x : Nat → Bool) : badStar (s0_n1453.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1452.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1743 x) (s0_p1381 x)
theorem s0_p2104 (x : Nat → Bool) : badStar (s0_n1454.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1453.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1824 x) (s0_p2103 x)
theorem s0_p2105 (x : Nat → Bool) : badStar (s0_n1106.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2106 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p2107 (x : Nat → Bool) : badStar (s0_n1455.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1127.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2105 x) (s0_p2106 x)
theorem s0_p2108 (x : Nat → Bool) : badStar (s0_n1456.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p2109 (x : Nat → Bool) : badStar (s0_n1558.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1155.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p2108 x) (s0_p1606 x)
theorem s0_p2110 (x : Nat → Bool) : badStar (s0_n1654.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1455.eval x) (s0_n1558.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2107 x) (s0_p2109 x)
theorem s0_p2111 (x : Nat → Bool) : badStar (s0_n1655.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1454.eval x) (s0_n1654.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2104 x) (s0_p2110 x)
theorem s0_p2112 (x : Nat → Bool) : badStar (s0_n1656.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1653.eval x) (s0_n1655.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2102 x) (s0_p2111 x)
theorem s0_p2113 (x : Nat → Bool) : badStar (s0_n1657.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 4) (s0_n1651.eval x) (s0_n1656.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2095 x) (s0_p2112 x)
theorem s0_p2114 (x : Nat → Bool) : badStar (s0_n1658.eval x) (bn756.eval x) = (s0_n2209.eval x) := merge badStar true true true (x 5) (s0_n1103.eval x) (s0_n1657.eval x) (bn0.eval x) (bn755.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p2113 x)
theorem s0_p2115 (x : Nat → Bool) : badStar (s0_n1662.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1446.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1688 x) (s0_p1325 x)
theorem s0_p2116 (x : Nat → Bool) : badStar (s0_n1663.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1662.eval x) (s0_n1447.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2115 x) (s0_p2089 x)
theorem s0_p2117 (x : Nat → Bool) : badStar (s0_n1692.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1691.eval x) (s0_n1663.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1675 x) (s0_p2116 x)
theorem s0_p2118 (x : Nat → Bool) : badStar (s0_n1693.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1645.eval x) (s0_n1692.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2091 x) (s0_p2117 x)
theorem s0_p2119 (x : Nat → Bool) : badStar (s0_n1667.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1666.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1820 x) (s0_p1638 x)
theorem s0_p2120 (x : Nat → Bool) : badStar (s0_n1095.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2121 (x : Nat → Bool) : badStar (s0_n1660.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1442.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2120 x) (s0_p1380 x)
theorem s0_p2122 (x : Nat → Bool) : badStar (s0_n1466.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1448.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1380 x) (s0_p1596 x)
theorem s0_p2123 (x : Nat → Bool) : badStar (s0_n1668.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1660.eval x) (s0_n1466.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2121 x) (s0_p2122 x)
theorem s0_p2124 (x : Nat → Bool) : badStar (s0_n1669.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1667.eval x) (s0_n1668.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2119 x) (s0_p2123 x)
theorem s0_p2125 (x : Nat → Bool) : badStar (s0_n1469.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1455.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1824 x) (s0_p1646 x)
theorem s0_p2126 (x : Nat → Bool) : badStar (s0_n1470.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1114.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2097 x) (s0_p2099 x)
theorem s0_p2127 (x : Nat → Bool) : badStar (s0_n1471.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n1466.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2126 x) (s0_p2122 x)
theorem s0_p2128 (x : Nat → Bool) : badStar (s0_n1472.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1469.eval x) (s0_n1471.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2125 x) (s0_p2127 x)
theorem s0_p2129 (x : Nat → Bool) : badStar (s0_n1670.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1669.eval x) (s0_n1472.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2124 x) (s0_p2128 x)
theorem s0_p2130 (x : Nat → Bool) : badStar (s0_n1694.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 4) (s0_n1693.eval x) (s0_n1670.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2118 x) (s0_p2129 x)
theorem s0_p2131 (x : Nat → Bool) : badStar (s0_n1673.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1442.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1688 x) (s0_p1380 x)
theorem s0_p2132 (x : Nat → Bool) : badStar (s0_n1674.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1673.eval x) (s0_n1466.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2131 x) (s0_p2122 x)
theorem s0_p2133 (x : Nat → Bool) : badStar (s0_n1675.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1672.eval x) (s0_n1674.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1639 x) (s0_p2132 x)
theorem s0_p2134 (x : Nat → Bool) : badStar (s0_n1677.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1114.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2120 x) (s0_p2099 x)
theorem s0_p2135 (x : Nat → Bool) : badStar (s0_n1678.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1677.eval x) (s0_n1466.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2134 x) (s0_p2122 x)
theorem s0_p2136 (x : Nat → Bool) : badStar (s0_n1679.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1676.eval x) (s0_n1678.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1647 x) (s0_p2135 x)
theorem s0_p2137 (x : Nat → Bool) : badStar (s0_n1680.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1675.eval x) (s0_n1679.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2133 x) (s0_p2136 x)
theorem s0_p2138 (x : Nat → Bool) : badStar (s0_n1475.eval x) (bn348.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1114.eval x) (bn0.eval x) (bn20.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1743 x)
theorem s0_p2139 (x : Nat → Bool) : badStar (s0_n1476.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1155.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1741 x) (s0_p1455 x)
theorem s0_p2140 (x : Nat → Bool) : badStar (s0_n1477.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1476.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2138 x) (s0_p2139 x)
theorem s0_p2141 (x : Nat → Bool) : badStar (s0_n1124.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2142 (x : Nat → Bool) : badStar (s0_n1478.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1097.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2141 x) (s0_p1312 x)
theorem s0_p2143 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar false true false (x 0) (s0_n1127.eval x) (s0_n1127.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p2106 x) (s0_p1658 x)
theorem s0_p2144 (x : Nat → Bool) : badStar (s0_n1479.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1478.eval x) (s0_n1127.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2142 x) (s0_p2143 x)
theorem s0_p2145 (x : Nat → Bool) : badStar (s0_n1480.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1477.eval x) (s0_n1479.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2140 x) (s0_p2144 x)
theorem s0_p2146 (x : Nat → Bool) : badStar (s0_n1481.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1127.eval x) (s0_n1110.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1884 x) (s0_p1493 x)
theorem s0_p2147 (x : Nat → Bool) : badStar (s0_n1482.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1481.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2138 x) (s0_p2146 x)
theorem s0_p2148 (x : Nat → Bool) : badStar (s0_n1442.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2149 (x : Nat → Bool) : badStar (s0_n1483.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1452.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2148 x) (s0_p1555 x)
theorem s0_p2150 (x : Nat → Bool) : badStar (s0_n1107.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p2151 (x : Nat → Bool) : badStar (s0_n1107.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar false true false (x 0) (s0_n1107.eval x) (s0_n1107.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p2150 x) (s0_p1705 x)
theorem s0_p2152 (x : Nat → Bool) : badStar (s0_n1484.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1483.eval x) (s0_n1107.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2149 x) (s0_p2151 x)
theorem s0_p2153 (x : Nat → Bool) : badStar (s0_n1485.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1482.eval x) (s0_n1484.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2147 x) (s0_p2152 x)
theorem s0_p2154 (x : Nat → Bool) : badStar (s0_n1486.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1480.eval x) (s0_n1485.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2145 x) (s0_p2153 x)
theorem s0_p2155 (x : Nat → Bool) : badStar (s0_n1840.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 4) (s0_n1680.eval x) (s0_n1486.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2137 x) (s0_p2154 x)
theorem s0_p2156 (x : Nat → Bool) : badStar (s0_n1841.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 5) (s0_n1694.eval x) (s0_n1840.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2130 x) (s0_p2155 x)
theorem s0_p2157 (x : Nat → Bool) : badStar (s0_n1842.eval x) (bn757.eval x) = (s0_n2210.eval x) := merge badStar true true true (x 6) (s0_n1658.eval x) (s0_n1841.eval x) (bn756.eval x) (bn755.eval x) (s0_n2209.eval x) (s0_n2201.eval x) (s0_p2114 x) (s0_p2156 x)
theorem s0_p2158 (x : Nat → Bool) : badStar (s0_n1843.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1754.eval x) (s0_n1463.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1842 x) (s0_p1681 x)
theorem s0_p2159 (x : Nat → Bool) : badStar (s0_n1465.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1442.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2097 x) (s0_p1380 x)
theorem s0_p2160 (x : Nat → Bool) : badStar (s0_n1467.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1465.eval x) (s0_n1466.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2159 x) (s0_p2122 x)
theorem s0_p2161 (x : Nat → Bool) : badStar (s0_n1844.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1843.eval x) (s0_n1467.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2158 x) (s0_p2160 x)
theorem s0_p2162 (x : Nat → Bool) : badStar (s0_n1703.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1702.eval x) (s0_n1471.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p1691 x) (s0_p2127 x)
theorem s0_p2163 (x : Nat → Bool) : badStar (s0_n1845.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1844.eval x) (s0_n1703.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2161 x) (s0_p2162 x)
theorem s0_p2164 (x : Nat → Bool) : badStar (s0_n1491.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1476.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1751 x) (s0_p2139 x)
theorem s0_p2165 (x : Nat → Bool) : badStar (s0_n1492.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1097.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2148 x) (s0_p1312 x)
theorem s0_p2166 (x : Nat → Bool) : badStar (s0_n1493.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1492.eval x) (s0_n1127.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2165 x) (s0_p2143 x)
theorem s0_p2167 (x : Nat → Bool) : badStar (s0_n1494.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1491.eval x) (s0_n1493.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2164 x) (s0_p2166 x)
theorem s0_p2168 (x : Nat → Bool) : badStar (s0_n1495.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1481.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1751 x) (s0_p2146 x)
theorem s0_p2169 (x : Nat → Bool) : badStar (s0_n1104.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2170 (x : Nat → Bool) : badStar (s0_n1496.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1452.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2169 x) (s0_p1555 x)
theorem s0_p2171 (x : Nat → Bool) : badStar (s0_n1497.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1496.eval x) (s0_n1107.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2170 x) (s0_p2151 x)
theorem s0_p2172 (x : Nat → Bool) : badStar (s0_n1498.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1495.eval x) (s0_n1497.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2168 x) (s0_p2171 x)
theorem s0_p2173 (x : Nat → Bool) : badStar (s0_n1499.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1494.eval x) (s0_n1498.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2167 x) (s0_p2172 x)
theorem s0_p2174 (x : Nat → Bool) : badStar (s0_n1846.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n1845.eval x) (s0_n1499.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2163 x) (s0_p2173 x)
theorem s0_p2175 (x : Nat → Bool) : badStar (s0_n1847.eval x) (bn759.eval x) = (s0_n2211.eval x) := merge badStar true true true (x 5) (s0_n1694.eval x) (s0_n1846.eval x) (bn755.eval x) (bn758.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2130 x) (s0_p2174 x)
theorem s0_p2176 (x : Nat → Bool) : badStar (s0_n1504.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1448.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1402 x) (s0_p1596 x)
theorem s0_p2177 (x : Nat → Bool) : badStar (s0_n1709.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1677.eval x) (s0_n1504.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2134 x) (s0_p2176 x)
theorem s0_p2178 (x : Nat → Bool) : badStar (s0_n1710.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1708.eval x) (s0_n1709.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p1715 x) (s0_p2177 x)
theorem s0_p2179 (x : Nat → Bool) : badStar (s0_n1508.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1114.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1749 x) (s0_p2099 x)
theorem s0_p2180 (x : Nat → Bool) : badStar (s0_n1509.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1508.eval x) (s0_n1504.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2179 x) (s0_p2176 x)
theorem s0_p2181 (x : Nat → Bool) : badStar (s0_n1712.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1711.eval x) (s0_n1509.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p1720 x) (s0_p2180 x)
theorem s0_p2182 (x : Nat → Bool) : badStar (s0_n1713.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1710.eval x) (s0_n1712.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2178 x) (s0_p2181 x)
theorem s0_p2183 (x : Nat → Bool) : badStar (s0_n1527.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1127.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2141 x) (s0_p2106 x)
theorem s0_p2184 (x : Nat → Bool) : badStar (s0_n1516.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1127.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1312 x) (s0_p1658 x)
theorem s0_p2185 (x : Nat → Bool) : badStar (s0_n1528.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1527.eval x) (s0_n1516.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2183 x) (s0_p2184 x)
theorem s0_p2186 (x : Nat → Bool) : badStar (s0_n1721.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1715.eval x) (s0_n1528.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p1745 x) (s0_p2185 x)
theorem s0_p2187 (x : Nat → Bool) : badStar (s0_n1521.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1492.eval x) (s0_n1516.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2165 x) (s0_p2184 x)
theorem s0_p2188 (x : Nat → Bool) : badStar (s0_n1522.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1520.eval x) (s0_n1521.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p1753 x) (s0_p2187 x)
theorem s0_p2189 (x : Nat → Bool) : badStar (s0_n1722.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1721.eval x) (s0_n1522.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2186 x) (s0_p2188 x)
theorem s0_p2190 (x : Nat → Bool) : badStar (s0_n1848.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n1713.eval x) (s0_n1722.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2182 x) (s0_p2189 x)
theorem s0_p2191 (x : Nat → Bool) : badStar (s0_n1456.eval x) (bn20.eval x) = (bn0.eval x) := rfl
theorem s0_p2192 (x : Nat → Bool) : badStar (s0_n1541.eval x) (bn364.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1456.eval x) (bn3.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p2105 x) (s0_p2191 x)
theorem s0_p2193 (x : Nat → Bool) : badStar (s0_n1536.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1535.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p2191 x) (s0_p1758 x)
theorem s0_p2194 (x : Nat → Bool) : badStar (s0_n1723.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1541.eval x) (s0_n1536.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p2192 x) (s0_p2193 x)
theorem s0_p2195 (x : Nat → Bool) : badStar (s0_n1448.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2196 (x : Nat → Bool) : badStar (s0_n1519.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1107.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2195 x) (s0_p2150 x)
theorem s0_p2197 (x : Nat → Bool) : badStar (s0_n1538.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1107.eval x) (s0_n1097.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p2150 x) (s0_p1763 x)
theorem s0_p2198 (x : Nat → Bool) : badStar (s0_n1539.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1519.eval x) (s0_n1538.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2196 x) (s0_p2197 x)
theorem s0_p2199 (x : Nat → Bool) : badStar (s0_n1724.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1723.eval x) (s0_n1539.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2194 x) (s0_p2198 x)
theorem s0_p2200 (x : Nat → Bool) : badStar (s0_n1155.eval x) (bn20.eval x) = (bn0.eval x) := rfl
theorem s0_p2201 (x : Nat → Bool) : badStar (s0_n1542.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1155.eval x) (s0_n1100.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p2200 x) (s0_p1768 x)
theorem s0_p2202 (x : Nat → Bool) : badStar (s0_n1543.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1541.eval x) (s0_n1542.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p2192 x) (s0_p2201 x)
theorem s0_p2203 (x : Nat → Bool) : badStar (s0_n1097.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2204 (x : Nat → Bool) : badStar (s0_n1115.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p2205 (x : Nat → Bool) : badStar (s0_n1544.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1115.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2203 x) (s0_p2204 x)
theorem s0_p2206 (x : Nat → Bool) : badStar (s0_n1545.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p2207 (x : Nat → Bool) : badStar (s0_n1546.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1545.eval x) (s0_n1110.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p2206 x) (s0_p1775 x)
theorem s0_p2208 (x : Nat → Bool) : badStar (s0_n1547.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1544.eval x) (s0_n1546.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2205 x) (s0_p2207 x)
theorem s0_p2209 (x : Nat → Bool) : badStar (s0_n1548.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1543.eval x) (s0_n1547.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2202 x) (s0_p2208 x)
theorem s0_p2210 (x : Nat → Bool) : badStar (s0_n1725.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1724.eval x) (s0_n1548.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2199 x) (s0_p2209 x)
theorem s0_p2211 (x : Nat → Bool) : badStar (s0_n1726.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n1722.eval x) (s0_n1725.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2189 x) (s0_p2210 x)
theorem s0_p2212 (x : Nat → Bool) : badStar (s0_n1849.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 5) (s0_n1848.eval x) (s0_n1726.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2190 x) (s0_p2211 x)
theorem s0_p2213 (x : Nat → Bool) : badStar (s0_n1850.eval x) (bn760.eval x) = (s0_n2212.eval x) := merge badStar true true true (x 6) (s0_n1847.eval x) (s0_n1849.eval x) (bn759.eval x) (bn758.eval x) (s0_n2211.eval x) (bn0.eval x) (s0_p2175 x) (s0_p2212 x)
theorem s0_p2214 (x : Nat → Bool) : badStar (s0_n1851.eval x) (bn761.eval x) = (s0_n2213.eval x) := merge badStar true true true (x 7) (s0_n1842.eval x) (s0_n1850.eval x) (bn757.eval x) (bn760.eval x) (s0_n2210.eval x) (s0_n2212.eval x) (s0_p2157 x) (s0_p2213 x)
theorem s0_p2215 (x : Nat → Bool) : badStar (s0_n1731.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1730.eval x) (s0_n1663.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1785 x) (s0_p2116 x)
theorem s0_p2216 (x : Nat → Bool) : badStar (s0_n1733.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1124.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1688 x) (s0_p1370 x)
theorem s0_p2217 (x : Nat → Bool) : badStar (s0_n1734.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1733.eval x) (s0_n1447.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2216 x) (s0_p2089 x)
theorem s0_p2218 (x : Nat → Bool) : badStar (s0_n1735.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1732.eval x) (s0_n1734.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1787 x) (s0_p2217 x)
theorem s0_p2219 (x : Nat → Bool) : badStar (s0_n1736.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1731.eval x) (s0_n1735.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2215 x) (s0_p2218 x)
theorem s0_p2220 (x : Nat → Bool) : badStar (s0_n1507.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1444.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1820 x) (s0_p1719 x)
theorem s0_p2221 (x : Nat → Bool) : badStar (s0_n1512.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1104.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1749 x) (s0_p1402 x)
theorem s0_p2222 (x : Nat → Bool) : badStar (s0_n1555.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1512.eval x) (s0_n1554.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2221 x) (s0_p2100 x)
theorem s0_p2223 (x : Nat → Bool) : badStar (s0_n1556.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1507.eval x) (s0_n1555.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2220 x) (s0_p2222 x)
theorem s0_p2224 (x : Nat → Bool) : badStar (s0_n1557.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1453.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1820 x) (s0_p2103 x)
theorem s0_p2225 (x : Nat → Bool) : badStar (s0_n1559.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1527.eval x) (s0_n1558.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2183 x) (s0_p2109 x)
theorem s0_p2226 (x : Nat → Bool) : badStar (s0_n1560.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1557.eval x) (s0_n1559.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2224 x) (s0_p2225 x)
theorem s0_p2227 (x : Nat → Bool) : badStar (s0_n1561.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1556.eval x) (s0_n1560.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2223 x) (s0_p2226 x)
theorem s0_p2228 (x : Nat → Bool) : badStar (s0_n1737.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 4) (s0_n1736.eval x) (s0_n1561.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2219 x) (s0_p2227 x)
theorem s0_p2229 (x : Nat → Bool) : badStar (s0_n1738.eval x) (bn756.eval x) = (s0_n2209.eval x) := merge badStar true true true (x 5) (s0_n1103.eval x) (s0_n1737.eval x) (bn0.eval x) (bn755.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p2228 x)
theorem s0_p2230 (x : Nat → Bool) : badStar (s0_n1740.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1104.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1370 x) (s0_p1574 x)
theorem s0_p2231 (x : Nat → Bool) : badStar (s0_n1741.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1643.eval x) (s0_n1740.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2088 x) (s0_p2230 x)
theorem s0_p2232 (x : Nat → Bool) : badStar (s0_n1742.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1739.eval x) (s0_n1741.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1803 x) (s0_p2231 x)
theorem s0_p2233 (x : Nat → Bool) : badStar (s0_n1852.eval x) (bn690.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1659.eval x) (s0_n1508.eval x) (bn425.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1614 x) (s0_p1580 x)
theorem s0_p2234 (x : Nat → Bool) : badStar (s0_n1743.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1662.eval x) (s0_n1740.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2115 x) (s0_p2230 x)
theorem s0_p2235 (x : Nat → Bool) : badStar (s0_n1853.eval x) (bn762.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1852.eval x) (s0_n1743.eval x) (bn690.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2233 x) (s0_p2234 x)
theorem s0_p2236 (x : Nat → Bool) : badStar (s0_n1854.eval x) (bn763.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1742.eval x) (s0_n1853.eval x) (bn755.eval x) (bn762.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2232 x) (s0_p2235 x)
theorem s0_p2237 (x : Nat → Bool) : badStar (s0_n1747.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1660.eval x) (s0_n1554.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2121 x) (s0_p2100 x)
theorem s0_p2238 (x : Nat → Bool) : badStar (s0_n1748.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1746.eval x) (s0_n1747.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1822 x) (s0_p2237 x)
theorem s0_p2239 (x : Nat → Bool) : badStar (s0_n1568.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n1554.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2126 x) (s0_p2100 x)
theorem s0_p2240 (x : Nat → Bool) : badStar (s0_n1569.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1567.eval x) (s0_n1568.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1826 x) (s0_p2239 x)
theorem s0_p2241 (x : Nat → Bool) : badStar (s0_n1749.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1748.eval x) (s0_n1569.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2238 x) (s0_p2240 x)
theorem s0_p2242 (x : Nat → Bool) : badStar (s0_n1855.eval x) (bn764.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 4) (s0_n1854.eval x) (s0_n1749.eval x) (bn763.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2236 x) (s0_p2241 x)
theorem s0_p2243 (x : Nat → Bool) : badStar (s0_n1530.eval x) (bn348.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1448.eval x) (bn0.eval x) (bn20.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1750 x)
theorem s0_p2244 (x : Nat → Bool) : badStar (s0_n1531.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1530.eval x) (s0_n1519.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2243 x) (s0_p1752 x)
theorem s0_p2245 (x : Nat → Bool) : badStar (s0_n1532.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1531.eval x) (s0_n1521.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2244 x) (s0_p2187 x)
theorem s0_p2246 (x : Nat → Bool) : badStar (s0_n1544.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1115.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1890 x) (s0_p1459 x)
theorem s0_p2247 (x : Nat → Bool) : badStar (s0_n1572.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1530.eval x) (s0_n1544.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2243 x) (s0_p2246 x)
theorem s0_p2248 (x : Nat → Bool) : badStar (s0_n1110.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p2249 (x : Nat → Bool) : badStar (s0_n1856.eval x) (bn266.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1110.eval x) (s0_n1186.eval x) (bn0.eval x) (bn79.eval x) (bn0.eval x) (bn0.eval x) (s0_p2248 x) (s0_p1341 x)
theorem s0_p2250 (x : Nat → Bool) : badStar (s0_n1857.eval x) (bn765.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1496.eval x) (s0_n1856.eval x) (bn371.eval x) (bn266.eval x) (bn0.eval x) (bn0.eval x) (s0_p2170 x) (s0_p2249 x)
theorem s0_p2251 (x : Nat → Bool) : badStar (s0_n1858.eval x) (bn766.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1572.eval x) (s0_n1857.eval x) (bn683.eval x) (bn765.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2247 x) (s0_p2250 x)
theorem s0_p2252 (x : Nat → Bool) : badStar (s0_n1859.eval x) (bn767.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1532.eval x) (s0_n1858.eval x) (bn755.eval x) (bn766.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2245 x) (s0_p2251 x)
theorem s0_p2253 (x : Nat → Bool) : badStar (s0_n1860.eval x) (bn768.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 4) (s0_n1749.eval x) (s0_n1859.eval x) (bn755.eval x) (bn767.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2241 x) (s0_p2252 x)
theorem s0_p2254 (x : Nat → Bool) : badStar (s0_n1861.eval x) (bn769.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 5) (s0_n1855.eval x) (s0_n1860.eval x) (bn764.eval x) (bn768.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2242 x) (s0_p2253 x)
theorem s0_p2255 (x : Nat → Bool) : badStar (s0_n1862.eval x) (bn770.eval x) = (s0_n2210.eval x) := merge badStar true true true (x 6) (s0_n1738.eval x) (s0_n1861.eval x) (bn756.eval x) (bn769.eval x) (s0_n2209.eval x) (s0_n2201.eval x) (s0_p2229 x) (s0_p2254 x)
theorem s0_p2256 (x : Nat → Bool) : badStar (s0_n1744.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1732.eval x) (s0_n1743.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1787 x) (s0_p2234 x)
theorem s0_p2257 (x : Nat → Bool) : badStar (s0_n1745.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1742.eval x) (s0_n1744.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2232 x) (s0_p2256 x)
theorem s0_p2258 (x : Nat → Bool) : badStar (s0_n1750.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 4) (s0_n1745.eval x) (s0_n1749.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2257 x) (s0_p2241 x)
theorem s0_p2259 (x : Nat → Bool) : badStar (s0_n1565.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1465.eval x) (s0_n1554.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2159 x) (s0_p2100 x)
theorem s0_p2260 (x : Nat → Bool) : badStar (s0_n1756.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1755.eval x) (s0_n1565.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p1844 x) (s0_p2259 x)
theorem s0_p2261 (x : Nat → Bool) : badStar (s0_n1863.eval x) (bn440.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1695.eval x) (s0_n1442.eval x) (bn103.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p1679 x) (s0_p1689 x)
theorem s0_p2262 (x : Nat → Bool) : badStar (s0_n1864.eval x) (bn702.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1863.eval x) (s0_n1492.eval x) (bn440.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p2261 x) (s0_p1825 x)
theorem s0_p2263 (x : Nat → Bool) : badStar (s0_n1865.eval x) (bn248.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1698.eval x) (bn0.eval x) (bn106.eval x) (bn0.eval x) (bn0.eval x) (s0_p2099 x) (s0_p1684 x)
theorem s0_p2264 (x : Nat → Bool) : badStar (s0_n1866.eval x) (bn771.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n1865.eval x) (bn371.eval x) (bn248.eval x) (bn0.eval x) (bn0.eval x) (s0_p2126 x) (s0_p2263 x)
theorem s0_p2265 (x : Nat → Bool) : badStar (s0_n1867.eval x) (bn772.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1864.eval x) (s0_n1866.eval x) (bn702.eval x) (bn771.eval x) (bn0.eval x) (bn0.eval x) (s0_p2262 x) (s0_p2264 x)
theorem s0_p2266 (x : Nat → Bool) : badStar (s0_n1868.eval x) (bn773.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n1756.eval x) (s0_n1867.eval x) (bn758.eval x) (bn772.eval x) (bn0.eval x) (bn0.eval x) (s0_p2260 x) (s0_p2265 x)
theorem s0_p2267 (x : Nat → Bool) : badStar (s0_n1580.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1544.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1751 x) (s0_p2246 x)
theorem s0_p2268 (x : Nat → Bool) : badStar (s0_n1573.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1110.eval x) (s0_n1107.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p2248 x) (s0_p1705 x)
theorem s0_p2269 (x : Nat → Bool) : badStar (s0_n1574.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1496.eval x) (s0_n1573.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2170 x) (s0_p2268 x)
theorem s0_p2270 (x : Nat → Bool) : badStar (s0_n1581.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1580.eval x) (s0_n1574.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2267 x) (s0_p2269 x)
theorem s0_p2271 (x : Nat → Bool) : badStar (s0_n1582.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1522.eval x) (s0_n1581.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2188 x) (s0_p2270 x)
theorem s0_p2272 (x : Nat → Bool) : badStar (s0_n1869.eval x) (bn774.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n1868.eval x) (s0_n1582.eval x) (bn773.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2266 x) (s0_p2271 x)
theorem s0_p2273 (x : Nat → Bool) : badStar (s0_n1870.eval x) (bn775.eval x) = (s0_n2211.eval x) := merge badStar true true true (x 5) (s0_n1750.eval x) (s0_n1869.eval x) (bn755.eval x) (bn774.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2258 x) (s0_p2272 x)
theorem s0_p2274 (x : Nat → Bool) : badStar (s0_n1764.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1456.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2097 x) (s0_p2108 x)
theorem s0_p2275 (x : Nat → Bool) : badStar (s0_n1592.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1127.eval x) (s0_n1155.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p2106 x) (s0_p1606 x)
theorem s0_p2276 (x : Nat → Bool) : badStar (s0_n1765.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1764.eval x) (s0_n1592.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2274 x) (s0_p2275 x)
theorem s0_p2277 (x : Nat → Bool) : badStar (s0_n1766.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1763.eval x) (s0_n1765.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p1857 x) (s0_p2276 x)
theorem s0_p2278 (x : Nat → Bool) : badStar (s0_n1591.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1456.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2141 x) (s0_p2108 x)
theorem s0_p2279 (x : Nat → Bool) : badStar (s0_n1593.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1591.eval x) (s0_n1592.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2278 x) (s0_p2275 x)
theorem s0_p2280 (x : Nat → Bool) : badStar (s0_n1768.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1767.eval x) (s0_n1593.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p1863 x) (s0_p2279 x)
theorem s0_p2281 (x : Nat → Bool) : badStar (s0_n1769.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1766.eval x) (s0_n1768.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2277 x) (s0_p2280 x)
theorem s0_p2282 (x : Nat → Bool) : badStar (s0_n1612.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1107.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2148 x) (s0_p2150 x)
theorem s0_p2283 (x : Nat → Bool) : badStar (s0_n1599.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1452.eval x) (s0_n1107.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p1555 x) (s0_p1705 x)
theorem s0_p2284 (x : Nat → Bool) : badStar (s0_n1613.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1612.eval x) (s0_n1599.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2282 x) (s0_p2283 x)
theorem s0_p2285 (x : Nat → Bool) : badStar (s0_n1776.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1770.eval x) (s0_n1613.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p1887 x) (s0_p2284 x)
theorem s0_p2286 (x : Nat → Bool) : badStar (s0_n1604.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1110.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2169 x) (s0_p2248 x)
theorem s0_p2287 (x : Nat → Bool) : badStar (s0_n1771.eval x) (bn266.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1452.eval x) (s0_n1186.eval x) (bn0.eval x) (bn79.eval x) (bn0.eval x) (bn0.eval x) (s0_p1555 x) (s0_p1341 x)
theorem s0_p2288 (x : Nat → Bool) : badStar (s0_n1871.eval x) (bn765.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1604.eval x) (s0_n1771.eval x) (bn371.eval x) (bn266.eval x) (bn0.eval x) (bn0.eval x) (s0_p2286 x) (s0_p2287 x)
theorem s0_p2289 (x : Nat → Bool) : badStar (s0_n1872.eval x) (bn776.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1603.eval x) (s0_n1871.eval x) (bn705.eval x) (bn765.eval x) (bn0.eval x) (bn0.eval x) (s0_p1893 x) (s0_p2288 x)
theorem s0_p2290 (x : Nat → Bool) : badStar (s0_n1873.eval x) (bn777.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n1776.eval x) (s0_n1872.eval x) (bn758.eval x) (bn776.eval x) (bn0.eval x) (bn0.eval x) (s0_p2285 x) (s0_p2289 x)
theorem s0_p2291 (x : Nat → Bool) : badStar (s0_n1874.eval x) (bn778.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n1769.eval x) (s0_n1873.eval x) (bn758.eval x) (bn777.eval x) (bn0.eval x) (bn0.eval x) (s0_p2281 x) (s0_p2290 x)
theorem s0_p2292 (x : Nat → Bool) : badStar (s0_n1605.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1604.eval x) (s0_n1599.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2286 x) (s0_p2283 x)
theorem s0_p2293 (x : Nat → Bool) : badStar (s0_n1606.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1603.eval x) (s0_n1605.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p1893 x) (s0_p2292 x)
theorem s0_p2294 (x : Nat → Bool) : badStar (s0_n1777.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1776.eval x) (s0_n1606.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2285 x) (s0_p2293 x)
theorem s0_p2295 (x : Nat → Bool) : badStar (s0_n1619.eval x) (bn364.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1155.eval x) (bn3.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p2105 x) (s0_p2200 x)
theorem s0_p2296 (x : Nat → Bool) : badStar (s0_n1620.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1100.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p2191 x) (s0_p1768 x)
theorem s0_p2297 (x : Nat → Bool) : badStar (s0_n1621.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1619.eval x) (s0_n1620.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p2295 x) (s0_p2296 x)
theorem s0_p2298 (x : Nat → Bool) : badStar (s0_n1622.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1545.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2203 x) (s0_p2206 x)
theorem s0_p2299 (x : Nat → Bool) : badStar (s0_n1623.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1115.eval x) (s0_n1110.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p2204 x) (s0_p1775 x)
theorem s0_p2300 (x : Nat → Bool) : badStar (s0_n1624.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1622.eval x) (s0_n1623.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2298 x) (s0_p2299 x)
theorem s0_p2301 (x : Nat → Bool) : badStar (s0_n1625.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1621.eval x) (s0_n1624.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2297 x) (s0_p2300 x)
theorem s0_p2302 (x : Nat → Bool) : badStar (s0_n1779.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1155.eval x) (s0_n1778.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p2200 x) (s0_p1903 x)
theorem s0_p2303 (x : Nat → Bool) : badStar (s0_n1780.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1619.eval x) (s0_n1779.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p2295 x) (s0_p2302 x)
theorem s0_p2304 (x : Nat → Bool) : badStar (s0_n1452.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2305 (x : Nat → Bool) : badStar (s0_n1629.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p2306 (x : Nat → Bool) : badStar (s0_n1630.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1452.eval x) (s0_n1629.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2304 x) (s0_p2305 x)
theorem s0_p2307 (x : Nat → Bool) : badStar (s0_n1631.eval x) (bn394.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1629.eval x) (s0_n1100.eval x) (bn0.eval x) (bn25.eval x) (bn0.eval x) (bn0.eval x) (s0_p2305 x) (s0_p1909 x)
theorem s0_p2308 (x : Nat → Bool) : badStar (s0_n1632.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1630.eval x) (s0_n1631.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2306 x) (s0_p2307 x)
theorem s0_p2309 (x : Nat → Bool) : badStar (s0_n1781.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1780.eval x) (s0_n1632.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2303 x) (s0_p2308 x)
theorem s0_p2310 (x : Nat → Bool) : badStar (s0_n1782.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1625.eval x) (s0_n1781.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2301 x) (s0_p2309 x)
theorem s0_p2311 (x : Nat → Bool) : badStar (s0_n1783.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n1777.eval x) (s0_n1782.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2294 x) (s0_p2310 x)
theorem s0_p2312 (x : Nat → Bool) : badStar (s0_n1875.eval x) (bn779.eval x) = (bn0.eval x) := merge badStar true true false (x 5) (s0_n1874.eval x) (s0_n1783.eval x) (bn778.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2291 x) (s0_p2311 x)
theorem s0_p2313 (x : Nat → Bool) : badStar (s0_n1876.eval x) (bn780.eval x) = (s0_n2212.eval x) := merge badStar true true true (x 6) (s0_n1870.eval x) (s0_n1875.eval x) (bn775.eval x) (bn779.eval x) (s0_n2211.eval x) (bn0.eval x) (s0_p2273 x) (s0_p2312 x)
theorem s0_p2314 (x : Nat → Bool) : badStar (s0_n1877.eval x) (bn781.eval x) = (s0_n2213.eval x) := merge badStar true true true (x 7) (s0_n1862.eval x) (s0_n1876.eval x) (bn770.eval x) (bn780.eval x) (s0_n2210.eval x) (s0_n2212.eval x) (s0_p2255 x) (s0_p2313 x)
theorem s0_p2315 (x : Nat → Bool) : badStar (s0_n1878.eval x) (bn782.eval x) = (s0_n2213.eval x) := merge badStar true true false (x 8) (s0_n1851.eval x) (s0_n1877.eval x) (bn761.eval x) (bn781.eval x) (s0_n2213.eval x) (s0_n2213.eval x) (s0_p2214 x) (s0_p2314 x)
theorem s0_p2316 (x : Nat → Bool) : badStar (s0_n1879.eval x) (bn783.eval x) = (s0_n2214.eval x) := merge badStar true true true (x 9) (s0_n1839.eval x) (s0_n1878.eval x) (bn753.eval x) (bn782.eval x) (s0_n2208.eval x) (s0_n2213.eval x) (s0_p2087 x) (s0_p2315 x)
theorem s0_p2317 (x : Nat → Bool) : badStar (s0_n1880.eval x) (bn784.eval x) = (s0_n2214.eval x) := merge badStar true true false (x 10) (s0_n1788.eval x) (s0_n1879.eval x) (bn729.eval x) (bn783.eval x) (s0_n2214.eval x) (s0_n2214.eval x) (s0_p1919 x) (s0_p2316 x)
theorem s0_p2318 (x : Nat → Bool) : badStar (s0_n1881.eval x) (bn785.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1651.eval x) (bn0.eval x) (bn685.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p1586 x)
theorem s0_p2319 (x : Nat → Bool) : badStar (s0_n1882.eval x) (bn364.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn1.eval x) (s0_n1124.eval x) (bn3.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p1712 x) (s0_p1643 x)
theorem s0_p2320 (x : Nat → Bool) : badStar (s0_n1883.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1882.eval x) (s0_n1444.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p2319 x) (s0_p1719 x)
theorem s0_p2321 (x : Nat → Bool) : badStar (s0_n1884.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1104.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1626 x) (s0_p1593 x)
theorem s0_p2322 (x : Nat → Bool) : badStar (s0_n1885.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1884.eval x) (s0_n1554.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p2321 x) (s0_p1597 x)
theorem s0_p2323 (x : Nat → Bool) : badStar (s0_n1886.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1883.eval x) (s0_n1885.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p2320 x) (s0_p2322 x)
theorem s0_p2324 (x : Nat → Bool) : badStar (s0_n1887.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1882.eval x) (s0_n1453.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p2319 x) (s0_p2103 x)
theorem s0_p2325 (x : Nat → Bool) : badStar (s0_n1888.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1127.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1592 x) (s0_p1603 x)
theorem s0_p2326 (x : Nat → Bool) : badStar (s0_n1889.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1888.eval x) (s0_n1558.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p2325 x) (s0_p1607 x)
theorem s0_p2327 (x : Nat → Bool) : badStar (s0_n1890.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1887.eval x) (s0_n1889.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p2324 x) (s0_p2326 x)
theorem s0_p2328 (x : Nat → Bool) : badStar (s0_n1891.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1886.eval x) (s0_n1890.eval x) (bn706.eval x) (bn706.eval x) (bn0.eval x) (bn0.eval x) (s0_p2323 x) (s0_p2327 x)
theorem s0_p2329 (x : Nat → Bool) : badStar (s0_n1892.eval x) (bn786.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1651.eval x) (s0_n1891.eval x) (bn685.eval x) (bn706.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1586 x) (s0_p2328 x)
theorem s0_p2330 (x : Nat → Bool) : badStar (s0_n1893.eval x) (bn787.eval x) = (s0_n2206.eval x) := merge badStar true true true (x 5) (s0_n1881.eval x) (s0_n1892.eval x) (bn785.eval x) (bn786.eval x) (s0_n2202.eval x) (s0_n2205.eval x) (s0_p2318 x) (s0_p2329 x)
theorem s0_p2331 (x : Nat → Bool) : badStar (s0_n1894.eval x) (bn788.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1693.eval x) (s0_n1704.eval x) (bn685.eval x) (bn707.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1677 x) (s0_p1693 x)
theorem s0_p2332 (x : Nat → Bool) : badStar (s0_n1895.eval x) (bn364.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1114.eval x) (bn3.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p1740 x) (s0_p1743 x)
theorem s0_p2333 (x : Nat → Bool) : badStar (s0_n1896.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1895.eval x) (s0_n1476.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p2332 x) (s0_p2139 x)
theorem s0_p2334 (x : Nat → Bool) : badStar (s0_n1479.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1478.eval x) (s0_n1127.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1657 x) (s0_p1699 x)
theorem s0_p2335 (x : Nat → Bool) : badStar (s0_n1897.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1896.eval x) (s0_n1479.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p2333 x) (s0_p2334 x)
theorem s0_p2336 (x : Nat → Bool) : badStar (s0_n1898.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1895.eval x) (s0_n1481.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p2332 x) (s0_p2146 x)
theorem s0_p2337 (x : Nat → Bool) : badStar (s0_n1484.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1483.eval x) (s0_n1107.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1666 x) (s0_p1706 x)
theorem s0_p2338 (x : Nat → Bool) : badStar (s0_n1899.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1898.eval x) (s0_n1484.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p2336 x) (s0_p2337 x)
theorem s0_p2339 (x : Nat → Bool) : badStar (s0_n1900.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1897.eval x) (s0_n1899.eval x) (bn706.eval x) (bn706.eval x) (bn0.eval x) (bn0.eval x) (s0_p2335 x) (s0_p2338 x)
theorem s0_p2340 (x : Nat → Bool) : badStar (s0_n1901.eval x) (bn786.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1680.eval x) (s0_n1900.eval x) (bn685.eval x) (bn706.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1651 x) (s0_p2339 x)
theorem s0_p2341 (x : Nat → Bool) : badStar (s0_n1902.eval x) (bn789.eval x) = (s0_n2205.eval x) := merge badStar true true false (x 5) (s0_n1894.eval x) (s0_n1901.eval x) (bn788.eval x) (bn786.eval x) (s0_n2205.eval x) (s0_n2205.eval x) (s0_p2331 x) (s0_p2340 x)
theorem s0_p2342 (x : Nat → Bool) : badStar (s0_n1903.eval x) (bn790.eval x) = (s0_n2207.eval x) := merge badStar true true true (x 6) (s0_n1893.eval x) (s0_n1902.eval x) (bn787.eval x) (bn789.eval x) (s0_n2206.eval x) (s0_n2205.eval x) (s0_p2330 x) (s0_p2341 x)
theorem s0_p2343 (x : Nat → Bool) : badStar (s0_n1646.eval x) (bn356.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1446.eval x) (bn0.eval x) (bn21.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1572 x)
theorem s0_p2344 (x : Nat → Bool) : badStar (s0_n1463.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1448.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1589 x) (s0_p1393 x)
theorem s0_p2345 (x : Nat → Bool) : badStar (s0_n1904.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1646.eval x) (s0_n1463.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2343 x) (s0_p2344 x)
theorem s0_p2346 (x : Nat → Bool) : badStar (s0_n1905.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1904.eval x) (s0_n1668.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2345 x) (s0_p1629 x)
theorem s0_p2347 (x : Nat → Bool) : badStar (s0_n1125.eval x) (bn356.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1124.eval x) (bn0.eval x) (bn21.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1582 x)
theorem s0_p2348 (x : Nat → Bool) : badStar (s0_n1676.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1125.eval x) (s0_n1455.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2347 x) (s0_p1631 x)
theorem s0_p2349 (x : Nat → Bool) : badStar (s0_n1679.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1676.eval x) (s0_n1678.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2348 x) (s0_p1649 x)
theorem s0_p2350 (x : Nat → Bool) : badStar (s0_n1906.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1905.eval x) (s0_n1679.eval x) (bn687.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2346 x) (s0_p2349 x)
theorem s0_p2351 (x : Nat → Bool) : badStar (s0_n1907.eval x) (bn791.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1906.eval x) (bn0.eval x) (bn687.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p2350 x)
theorem s0_p2352 (x : Nat → Bool) : badStar (s0_n1895.eval x) (bn525.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1114.eval x) (bn117.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1726 x) (s0_p1595 x)
theorem s0_p2353 (x : Nat → Bool) : badStar (s0_n1896.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1895.eval x) (s0_n1476.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p2352 x) (s0_p1653 x)
theorem s0_p2354 (x : Nat → Bool) : badStar (s0_n1908.eval x) (bn792.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1896.eval x) (s0_n1682.eval x) (bn708.eval x) (bn694.eval x) (bn0.eval x) (bn0.eval x) (s0_p2353 x) (s0_p1660 x)
theorem s0_p2355 (x : Nat → Bool) : badStar (s0_n1898.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1895.eval x) (s0_n1481.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p2352 x) (s0_p1662 x)
theorem s0_p2356 (x : Nat → Bool) : badStar (s0_n1909.eval x) (bn722.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1898.eval x) (s0_n1685.eval x) (bn708.eval x) (bn696.eval x) (bn0.eval x) (bn0.eval x) (s0_p2355 x) (s0_p1669 x)
theorem s0_p2357 (x : Nat → Bool) : badStar (s0_n1910.eval x) (bn793.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n1908.eval x) (s0_n1909.eval x) (bn792.eval x) (bn722.eval x) (bn0.eval x) (bn0.eval x) (s0_p2354 x) (s0_p2356 x)
theorem s0_p2358 (x : Nat → Bool) : badStar (s0_n1911.eval x) (bn794.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1906.eval x) (s0_n1910.eval x) (bn687.eval x) (bn793.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2350 x) (s0_p2357 x)
theorem s0_p2359 (x : Nat → Bool) : badStar (s0_n1912.eval x) (bn795.eval x) = (s0_n2206.eval x) := merge badStar true true true (x 5) (s0_n1907.eval x) (s0_n1911.eval x) (bn791.eval x) (bn794.eval x) (s0_n2202.eval x) (s0_n2205.eval x) (s0_p2351 x) (s0_p2358 x)
theorem s0_p2360 (x : Nat → Bool) : badStar (s0_n1502.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1492.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1623 x) (s0_p1814 x)
theorem s0_p2361 (x : Nat → Bool) : badStar (s0_n1797.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n1504.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p1633 x) (s0_p1716 x)
theorem s0_p2362 (x : Nat → Bool) : badStar (s0_n1798.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1502.eval x) (s0_n1797.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2360 x) (s0_p2361 x)
theorem s0_p2363 (x : Nat → Bool) : badStar (s0_n1510.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1507.eval x) (s0_n1509.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p1792 x) (s0_p1723 x)
theorem s0_p2364 (x : Nat → Bool) : badStar (s0_n1913.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1798.eval x) (s0_n1510.eval x) (bn687.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2362 x) (s0_p2363 x)
theorem s0_p2365 (x : Nat → Bool) : badStar (s0_n1512.eval x) (bn525.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1104.eval x) (bn117.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1694 x) (s0_p1593 x)
theorem s0_p2366 (x : Nat → Bool) : badStar (s0_n1513.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1155.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1695 x) (s0_p1455 x)
theorem s0_p2367 (x : Nat → Bool) : badStar (s0_n1514.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1512.eval x) (s0_n1513.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p2365 x) (s0_p2366 x)
theorem s0_p2368 (x : Nat → Bool) : badStar (s0_n1515.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1127.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1664 x) (s0_p1603 x)
theorem s0_p2369 (x : Nat → Bool) : badStar (s0_n1517.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1515.eval x) (s0_n1516.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p2368 x) (s0_p1731 x)
theorem s0_p2370 (x : Nat → Bool) : badStar (s0_n1518.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1514.eval x) (s0_n1517.eval x) (bn708.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p2367 x) (s0_p2369 x)
theorem s0_p2371 (x : Nat → Bool) : badStar (s0_n1523.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1518.eval x) (s0_n1522.eval x) (bn709.eval x) (bn709.eval x) (bn0.eval x) (bn0.eval x) (s0_p2370 x) (s0_p1737 x)
theorem s0_p2372 (x : Nat → Bool) : badStar (s0_n1914.eval x) (bn796.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1913.eval x) (s0_n1523.eval x) (bn687.eval x) (bn709.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2364 x) (s0_p2371 x)
theorem s0_p2373 (x : Nat → Bool) : badStar (s0_n1105.eval x) (bn356.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1104.eval x) (bn0.eval x) (bn21.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1593 x)
theorem s0_p2374 (x : Nat → Bool) : badStar (s0_n1526.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1105.eval x) (s0_n1525.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2373 x) (s0_p1728 x)
theorem s0_p2375 (x : Nat → Bool) : badStar (s0_n1915.eval x) (bn797.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1526.eval x) (s0_n1717.eval x) (bn686.eval x) (bn712.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2374 x) (s0_p1732 x)
theorem s0_p2376 (x : Nat → Bool) : badStar (s0_n1916.eval x) (bn798.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1915.eval x) (s0_n1532.eval x) (bn797.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2375 x) (s0_p1831 x)
theorem s0_p2377 (x : Nat → Bool) : badStar (s0_n1917.eval x) (bn799.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1916.eval x) (s0_n1725.eval x) (bn798.eval x) (bn709.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2376 x) (s0_p1779 x)
theorem s0_p2378 (x : Nat → Bool) : badStar (s0_n1918.eval x) (bn800.eval x) = (s0_n2205.eval x) := merge badStar true true false (x 5) (s0_n1914.eval x) (s0_n1917.eval x) (bn796.eval x) (bn799.eval x) (s0_n2205.eval x) (s0_n2205.eval x) (s0_p2372 x) (s0_p2377 x)
theorem s0_p2379 (x : Nat → Bool) : badStar (s0_n1919.eval x) (bn801.eval x) = (s0_n2207.eval x) := merge badStar true true true (x 6) (s0_n1912.eval x) (s0_n1918.eval x) (bn795.eval x) (bn800.eval x) (s0_n2206.eval x) (s0_n2205.eval x) (s0_p2359 x) (s0_p2378 x)
theorem s0_p2380 (x : Nat → Bool) : badStar (s0_n1920.eval x) (bn802.eval x) = (s0_n2207.eval x) := merge badStar true true false (x 7) (s0_n1903.eval x) (s0_n1919.eval x) (bn790.eval x) (bn801.eval x) (s0_n2207.eval x) (s0_n2207.eval x) (s0_p2342 x) (s0_p2379 x)
theorem s0_p2381 (x : Nat → Bool) : badStar (s0_n1921.eval x) (bn785.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1736.eval x) (bn0.eval x) (bn685.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p1791 x)
theorem s0_p2382 (x : Nat → Bool) : badStar (s0_n1922.eval x) (bn460.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1249.eval x) (s0_n1442.eval x) (bn143.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1613 x) (s0_p1351 x)
theorem s0_p2383 (x : Nat → Bool) : badStar (s0_n1923.eval x) (bn803.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1096.eval x) (s0_n1922.eval x) (bn348.eval x) (bn460.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1784 x) (s0_p2382 x)
theorem s0_p2384 (x : Nat → Bool) : badStar (s0_n1924.eval x) (bn804.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1923.eval x) (s0_n1663.eval x) (bn803.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2383 x) (s0_p1620 x)
theorem s0_p2385 (x : Nat → Bool) : badStar (s0_n1925.eval x) (bn805.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1924.eval x) (s0_n1735.eval x) (bn804.eval x) (bn685.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2384 x) (s0_p1790 x)
theorem s0_p2386 (x : Nat → Bool) : badStar (s0_n1926.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1711.eval x) (s0_n1555.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p1720 x) (s0_p1794 x)
theorem s0_p2387 (x : Nat → Bool) : badStar (s0_n1927.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1707.eval x) (s0_n1453.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p1713 x) (s0_p2103 x)
theorem s0_p2388 (x : Nat → Bool) : badStar (s0_n1928.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1927.eval x) (s0_n1559.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p2387 x) (s0_p1797 x)
theorem s0_p2389 (x : Nat → Bool) : badStar (s0_n1929.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1926.eval x) (s0_n1928.eval x) (bn706.eval x) (bn706.eval x) (bn0.eval x) (bn0.eval x) (s0_p2386 x) (s0_p2388 x)
theorem s0_p2390 (x : Nat → Bool) : badStar (s0_n1930.eval x) (bn806.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1925.eval x) (s0_n1929.eval x) (bn805.eval x) (bn706.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2385 x) (s0_p2389 x)
theorem s0_p2391 (x : Nat → Bool) : badStar (s0_n1931.eval x) (bn807.eval x) = (s0_n2206.eval x) := merge badStar true true true (x 5) (s0_n1921.eval x) (s0_n1930.eval x) (bn785.eval x) (bn806.eval x) (s0_n2202.eval x) (s0_n2205.eval x) (s0_p2381 x) (s0_p2390 x)
theorem s0_p2392 (x : Nat → Bool) : badStar (s0_n1932.eval x) (bn786.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1745.eval x) (s0_n1759.eval x) (bn685.eval x) (bn706.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1809 x) (s0_p1849 x)
theorem s0_p2393 (x : Nat → Bool) : badStar (s0_n1581.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1580.eval x) (s0_n1574.eval x) (bn705.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p2267 x) (s0_p1836 x)
theorem s0_p2394 (x : Nat → Bool) : badStar (s0_n1582.eval x) (bn706.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1522.eval x) (s0_n1581.eval x) (bn706.eval x) (bn706.eval x) (bn0.eval x) (bn0.eval x) (s0_p1754 x) (s0_p2393 x)
theorem s0_p2395 (x : Nat → Bool) : badStar (s0_n1933.eval x) (bn786.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1749.eval x) (s0_n1582.eval x) (bn685.eval x) (bn706.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p1828 x) (s0_p2394 x)
theorem s0_p2396 (x : Nat → Bool) : badStar (s0_n1934.eval x) (bn786.eval x) = (s0_n2205.eval x) := merge badStar true false false (x 5) (s0_n1932.eval x) (s0_n1933.eval x) (bn786.eval x) (bn786.eval x) (s0_n2205.eval x) (s0_n2205.eval x) (s0_p2392 x) (s0_p2395 x)
theorem s0_p2397 (x : Nat → Bool) : badStar (s0_n1935.eval x) (bn808.eval x) = (s0_n2207.eval x) := merge badStar true true true (x 6) (s0_n1931.eval x) (s0_n1934.eval x) (bn807.eval x) (bn786.eval x) (s0_n2206.eval x) (s0_n2205.eval x) (s0_p2391 x) (s0_p2396 x)
theorem s0_p2398 (x : Nat → Bool) : badStar (s0_n1515.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1127.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1587 x) (s0_p1338 x)
theorem s0_p2399 (x : Nat → Bool) : badStar (s0_n1564.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1515.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1623 x) (s0_p2398 x)
theorem s0_p2400 (x : Nat → Bool) : badStar (s0_n1566.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1564.eval x) (s0_n1565.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2399 x) (s0_p1845 x)
theorem s0_p2401 (x : Nat → Bool) : badStar (s0_n1570.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1566.eval x) (s0_n1569.eval x) (bn687.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2400 x) (s0_p1817 x)
theorem s0_p2402 (x : Nat → Bool) : badStar (s0_n1571.eval x) (bn791.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1570.eval x) (bn0.eval x) (bn687.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p2401 x)
theorem s0_p2403 (x : Nat → Bool) : badStar (s0_n1583.eval x) (bn796.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1570.eval x) (s0_n1582.eval x) (bn687.eval x) (bn709.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2401 x) (s0_p1852 x)
theorem s0_p2404 (x : Nat → Bool) : badStar (s0_n1584.eval x) (bn809.eval x) = (s0_n2206.eval x) := merge badStar true true true (x 5) (s0_n1571.eval x) (s0_n1583.eval x) (bn791.eval x) (bn796.eval x) (s0_n2202.eval x) (s0_n2205.eval x) (s0_p2402 x) (s0_p2403 x)
theorem s0_p2405 (x : Nat → Bool) : badStar (s0_n1483.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1452.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1587 x) (s0_p1381 x)
theorem s0_p2406 (x : Nat → Bool) : badStar (s0_n1585.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1483.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1652 x) (s0_p2405 x)
theorem s0_p2407 (x : Nat → Bool) : badStar (s0_n1541.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1456.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1602 x) (s0_p1605 x)
theorem s0_p2408 (x : Nat → Bool) : badStar (s0_n1825.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1541.eval x) (s0_n1592.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p2407 x) (s0_p1859 x)
theorem s0_p2409 (x : Nat → Bool) : badStar (s0_n1826.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1585.eval x) (s0_n1825.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2406 x) (s0_p2408 x)
theorem s0_p2410 (x : Nat → Bool) : badStar (s0_n1589.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1452.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1589 x) (s0_p1381 x)
theorem s0_p2411 (x : Nat → Bool) : badStar (s0_n1590.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1589.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1652 x) (s0_p2410 x)
theorem s0_p2412 (x : Nat → Bool) : badStar (s0_n1594.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1590.eval x) (s0_n1593.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2411 x) (s0_p1865 x)
theorem s0_p2413 (x : Nat → Bool) : badStar (s0_n1936.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1826.eval x) (s0_n1594.eval x) (bn687.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2409 x) (s0_p2412 x)
theorem s0_p2414 (x : Nat → Bool) : badStar (s0_n1128.eval x) (bn525.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn117.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1694 x) (s0_p1603 x)
theorem s0_p2415 (x : Nat → Bool) : badStar (s0_n1596.eval x) (bn358.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1110.eval x) (bn21.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1695 x) (s0_p1493 x)
theorem s0_p2416 (x : Nat → Bool) : badStar (s0_n1597.eval x) (bn708.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1128.eval x) (s0_n1596.eval x) (bn525.eval x) (bn358.eval x) (bn0.eval x) (bn0.eval x) (s0_p2414 x) (s0_p2415 x)
theorem s0_p2417 (x : Nat → Bool) : badStar (s0_n1598.eval x) (bn349.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1107.eval x) (bn18.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p1703 x) (s0_p1667 x)
theorem s0_p2418 (x : Nat → Bool) : badStar (s0_n1600.eval x) (bn684.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1598.eval x) (s0_n1599.eval x) (bn349.eval x) (bn352.eval x) (bn0.eval x) (bn0.eval x) (s0_p2417 x) (s0_p1879 x)
theorem s0_p2419 (x : Nat → Bool) : badStar (s0_n1601.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1597.eval x) (s0_n1600.eval x) (bn708.eval x) (bn684.eval x) (bn0.eval x) (bn0.eval x) (s0_p2416 x) (s0_p2418 x)
theorem s0_p2420 (x : Nat → Bool) : badStar (s0_n1607.eval x) (bn709.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1601.eval x) (s0_n1606.eval x) (bn709.eval x) (bn709.eval x) (bn0.eval x) (bn0.eval x) (s0_p2419 x) (s0_p1881 x)
theorem s0_p2421 (x : Nat → Bool) : badStar (s0_n1937.eval x) (bn796.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1936.eval x) (s0_n1607.eval x) (bn687.eval x) (bn709.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2413 x) (s0_p2420 x)
theorem s0_p2422 (x : Nat → Bool) : badStar (s0_n1609.eval x) (bn356.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1127.eval x) (bn0.eval x) (bn21.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1603 x)
theorem s0_p2423 (x : Nat → Bool) : badStar (s0_n1611.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1609.eval x) (s0_n1610.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2422 x) (s0_p1869 x)
theorem s0_p2424 (x : Nat → Bool) : badStar (s0_n1938.eval x) (bn697.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1611.eval x) (s0_n1772.eval x) (bn686.eval x) (bn696.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2423 x) (s0_p1873 x)
theorem s0_p2425 (x : Nat → Bool) : badStar (s0_n1615.eval x) (bn356.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1097.eval x) (bn0.eval x) (bn21.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1656 x)
theorem s0_p2426 (x : Nat → Bool) : badStar (s0_n1616.eval x) (bn686.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1615.eval x) (s0_n1602.eval x) (bn356.eval x) (bn358.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2425 x) (s0_p1876 x)
theorem s0_p2427 (x : Nat → Bool) : badStar (s0_n1617.eval x) (bn687.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1616.eval x) (s0_n1605.eval x) (bn686.eval x) (bn684.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2426 x) (s0_p1880 x)
theorem s0_p2428 (x : Nat → Bool) : badStar (s0_n1939.eval x) (bn810.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1938.eval x) (s0_n1617.eval x) (bn697.eval x) (bn687.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2424 x) (s0_p2427 x)
theorem s0_p2429 (x : Nat → Bool) : badStar (s0_n1940.eval x) (bn811.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1939.eval x) (s0_n1782.eval x) (bn810.eval x) (bn709.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2428 x) (s0_p1913 x)
theorem s0_p2430 (x : Nat → Bool) : badStar (s0_n1941.eval x) (bn812.eval x) = (s0_n2205.eval x) := merge badStar true true false (x 5) (s0_n1937.eval x) (s0_n1940.eval x) (bn796.eval x) (bn811.eval x) (s0_n2205.eval x) (s0_n2205.eval x) (s0_p2421 x) (s0_p2429 x)
theorem s0_p2431 (x : Nat → Bool) : badStar (s0_n1942.eval x) (bn813.eval x) = (s0_n2207.eval x) := merge badStar true true true (x 6) (s0_n1584.eval x) (s0_n1941.eval x) (bn809.eval x) (bn812.eval x) (s0_n2206.eval x) (s0_n2205.eval x) (s0_p2404 x) (s0_p2430 x)
theorem s0_p2432 (x : Nat → Bool) : badStar (s0_n1943.eval x) (bn814.eval x) = (s0_n2207.eval x) := merge badStar true true false (x 7) (s0_n1935.eval x) (s0_n1942.eval x) (bn808.eval x) (bn813.eval x) (s0_n2207.eval x) (s0_n2207.eval x) (s0_p2397 x) (s0_p2431 x)
theorem s0_p2433 (x : Nat → Bool) : badStar (s0_n1944.eval x) (bn815.eval x) = (s0_n2207.eval x) := merge badStar true true false (x 8) (s0_n1920.eval x) (s0_n1943.eval x) (bn802.eval x) (bn814.eval x) (s0_n2207.eval x) (s0_n2207.eval x) (s0_p2380 x) (s0_p2432 x)
theorem s0_p2434 (x : Nat → Bool) : badStar (s0_n1945.eval x) (bn29.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1150.eval x) (bn0.eval x) (bn3.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1688 x)
theorem s0_p2435 (x : Nat → Bool) : badStar (s0_n1946.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1126.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1688 x) (s0_p1392 x)
theorem s0_p2436 (x : Nat → Bool) : badStar (s0_n1947.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1945.eval x) (s0_n1946.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2434 x) (s0_p2435 x)
theorem s0_p2437 (x : Nat → Bool) : badStar (bn9.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2438 (x : Nat → Bool) : badStar (s0_n1948.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn9.eval x) (s0_n1172.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2437 x) (s0_p1740 x)
theorem s0_p2439 (x : Nat → Bool) : badStar (s0_n1114.eval x) (bn5.eval x) = (bn0.eval x) := rfl
theorem s0_p2440 (x : Nat → Bool) : badStar (s0_n1895.eval x) (bn372.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1114.eval x) (bn3.eval x) (bn5.eval x) (bn0.eval x) (bn0.eval x) (s0_p1740 x) (s0_p2439 x)
theorem s0_p2441 (x : Nat → Bool) : badStar (s0_n1949.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1948.eval x) (s0_n1895.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2438 x) (s0_p2440 x)
theorem s0_p2442 (x : Nat → Bool) : badStar (s0_n1950.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1947.eval x) (s0_n1949.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2436 x) (s0_p2441 x)
theorem s0_p2443 (x : Nat → Bool) : badStar (s0_n1951.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn1.eval x) (s0_n1446.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1712 x) (s0_p1325 x)
theorem s0_p2444 (x : Nat → Bool) : badStar (s0_n1952.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1945.eval x) (s0_n1951.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2434 x) (s0_p2443 x)
theorem s0_p2445 (x : Nat → Bool) : badStar (bn11.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2446 (x : Nat → Bool) : badStar (s0_n1953.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn11.eval x) (s0_n1172.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2445 x) (s0_p1740 x)
theorem s0_p2447 (x : Nat → Bool) : badStar (s0_n1954.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1953.eval x) (s0_n1895.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2446 x) (s0_p2440 x)
theorem s0_p2448 (x : Nat → Bool) : badStar (s0_n1955.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1952.eval x) (s0_n1954.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2444 x) (s0_p2447 x)
theorem s0_p2449 (x : Nat → Bool) : badStar (s0_n1956.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1950.eval x) (s0_n1955.eval x) (bn818.eval x) (bn818.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2442 x) (s0_p2448 x)
theorem s0_p2450 (x : Nat → Bool) : badStar (s0_n1640.eval x) (bn29.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1126.eval x) (bn0.eval x) (bn3.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1749 x)
theorem s0_p2451 (x : Nat → Bool) : badStar (s0_n1957.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1442.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1740 x) (s0_p1380 x)
theorem s0_p2452 (x : Nat → Bool) : badStar (s0_n1958.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1640.eval x) (s0_n1957.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2450 x) (s0_p2451 x)
theorem s0_p2453 (x : Nat → Bool) : badStar (bn1.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2454 (x : Nat → Bool) : badStar (s0_n1951.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn1.eval x) (s0_n1446.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2453 x) (s0_p2097 x)
theorem s0_p2455 (x : Nat → Bool) : badStar (s0_n1104.eval x) (bn5.eval x) = (bn0.eval x) := rfl
theorem s0_p2456 (x : Nat → Bool) : badStar (s0_n1447.eval x) (bn372.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1104.eval x) (bn3.eval x) (bn5.eval x) (bn0.eval x) (bn0.eval x) (s0_p2097 x) (s0_p2455 x)
theorem s0_p2457 (x : Nat → Bool) : badStar (s0_n1959.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1951.eval x) (s0_n1447.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2454 x) (s0_p2456 x)
theorem s0_p2458 (x : Nat → Bool) : badStar (s0_n1960.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1958.eval x) (s0_n1959.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2452 x) (s0_p2457 x)
theorem s0_p2459 (x : Nat → Bool) : badStar (s0_n1646.eval x) (bn29.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1446.eval x) (bn0.eval x) (bn3.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2097 x)
theorem s0_p2460 (x : Nat → Bool) : badStar (s0_n1647.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1646.eval x) (s0_n1508.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2459 x) (s0_p2179 x)
theorem s0_p2461 (x : Nat → Bool) : badStar (s0_n1172.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2462 (x : Nat → Bool) : badStar (s0_n1648.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1124.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2461 x) (s0_p2141 x)
theorem s0_p2463 (x : Nat → Bool) : badStar (s0_n1649.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1648.eval x) (s0_n1447.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2462 x) (s0_p2456 x)
theorem s0_p2464 (x : Nat → Bool) : badStar (s0_n1650.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1647.eval x) (s0_n1649.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2460 x) (s0_p2463 x)
theorem s0_p2465 (x : Nat → Bool) : badStar (s0_n1961.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1960.eval x) (s0_n1650.eval x) (bn818.eval x) (bn818.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2458 x) (s0_p2464 x)
theorem s0_p2466 (x : Nat → Bool) : badStar (s0_n1962.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 4) (s0_n1956.eval x) (s0_n1961.eval x) (bn818.eval x) (bn818.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2449 x) (s0_p2465 x)
theorem s0_p2467 (x : Nat → Bool) : badStar (bn3.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2468 (x : Nat → Bool) : badStar (s0_n1963.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn3.eval x) (s0_n1172.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2467 x) (s0_p1740 x)
theorem s0_p2469 (x : Nat → Bool) : badStar (s0_n1641.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1442.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1749 x) (s0_p1380 x)
theorem s0_p2470 (x : Nat → Bool) : badStar (s0_n1964.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1963.eval x) (s0_n1641.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2468 x) (s0_p2469 x)
theorem s0_p2471 (x : Nat → Bool) : badStar (s0_n1965.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1964.eval x) (s0_n1959.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2470 x) (s0_p2457 x)
theorem s0_p2472 (x : Nat → Bool) : badStar (s0_n1966.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn3.eval x) (s0_n1095.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2467 x) (s0_p2120 x)
theorem s0_p2473 (x : Nat → Bool) : badStar (s0_n1967.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1966.eval x) (s0_n1508.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2472 x) (s0_p2179 x)
theorem s0_p2474 (x : Nat → Bool) : badStar (s0_n1882.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn1.eval x) (s0_n1124.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2453 x) (s0_p2141 x)
theorem s0_p2475 (x : Nat → Bool) : badStar (s0_n1968.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1882.eval x) (s0_n1447.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2474 x) (s0_p2456 x)
theorem s0_p2476 (x : Nat → Bool) : badStar (s0_n1969.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1967.eval x) (s0_n1968.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2473 x) (s0_p2475 x)
theorem s0_p2477 (x : Nat → Bool) : badStar (s0_n1970.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1965.eval x) (s0_n1969.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2471 x) (s0_p2476 x)
theorem s0_p2478 (x : Nat → Bool) : badStar (bn70.eval x) (bn70.eval x) = (bn0.eval x) := rfl
theorem s0_p2479 (x : Nat → Bool) : badStar (s0_n1971.eval x) (bn377.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn70.eval x) (s0_n1124.eval x) (bn70.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2478 x) (s0_p2141 x)
theorem s0_p2480 (x : Nat → Bool) : badStar (s0_n1444.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1097.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2105 x) (s0_p1312 x)
theorem s0_p2481 (x : Nat → Bool) : badStar (s0_n1972.eval x) (bn821.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1971.eval x) (s0_n1444.eval x) (bn377.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2479 x) (s0_p2480 x)
theorem s0_p2482 (x : Nat → Bool) : badStar (s0_n1095.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2483 (x : Nat → Bool) : badStar (s0_n1884.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1104.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2482 x) (s0_p2169 x)
theorem s0_p2484 (x : Nat → Bool) : badStar (s0_n1114.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2485 (x : Nat → Bool) : badStar (s0_n1448.eval x) (bn5.eval x) = (bn0.eval x) := rfl
theorem s0_p2486 (x : Nat → Bool) : badStar (s0_n1554.eval x) (bn372.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1448.eval x) (bn3.eval x) (bn5.eval x) (bn0.eval x) (bn0.eval x) (s0_p2484 x) (s0_p2485 x)
theorem s0_p2487 (x : Nat → Bool) : badStar (s0_n1885.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1884.eval x) (s0_n1554.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2483 x) (s0_p2486 x)
theorem s0_p2488 (x : Nat → Bool) : badStar (s0_n1973.eval x) (bn822.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1972.eval x) (s0_n1885.eval x) (bn821.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2481 x) (s0_p2487 x)
theorem s0_p2489 (x : Nat → Bool) : badStar (s0_n1453.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1452.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2484 x) (s0_p1555 x)
theorem s0_p2490 (x : Nat → Bool) : badStar (s0_n1887.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1882.eval x) (s0_n1453.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2474 x) (s0_p2489 x)
theorem s0_p2491 (x : Nat → Bool) : badStar (s0_n1446.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2492 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2493 (x : Nat → Bool) : badStar (s0_n1888.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1127.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2491 x) (s0_p2492 x)
theorem s0_p2494 (x : Nat → Bool) : badStar (s0_n1456.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2495 (x : Nat → Bool) : badStar (s0_n1155.eval x) (bn5.eval x) = (bn0.eval x) := rfl
theorem s0_p2496 (x : Nat → Bool) : badStar (s0_n1558.eval x) (bn372.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1155.eval x) (bn3.eval x) (bn5.eval x) (bn0.eval x) (bn0.eval x) (s0_p2494 x) (s0_p2495 x)
theorem s0_p2497 (x : Nat → Bool) : badStar (s0_n1889.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1888.eval x) (s0_n1558.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2493 x) (s0_p2496 x)
theorem s0_p2498 (x : Nat → Bool) : badStar (s0_n1890.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1887.eval x) (s0_n1889.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2490 x) (s0_p2497 x)
theorem s0_p2499 (x : Nat → Bool) : badStar (s0_n1974.eval x) (bn823.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n1973.eval x) (s0_n1890.eval x) (bn822.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2488 x) (s0_p2498 x)
theorem s0_p2500 (x : Nat → Bool) : badStar (s0_n1975.eval x) (bn824.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n1970.eval x) (s0_n1974.eval x) (bn820.eval x) (bn823.eval x) (bn0.eval x) (bn0.eval x) (s0_p2477 x) (s0_p2499 x)
theorem s0_p2501 (x : Nat → Bool) : badStar (s0_n1976.eval x) (bn825.eval x) = (s0_n2211.eval x) := merge badStar true true true (x 5) (s0_n1962.eval x) (s0_n1975.eval x) (bn818.eval x) (bn824.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2466 x) (s0_p2500 x)
theorem s0_p2502 (x : Nat → Bool) : badStar (s0_n1977.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn3.eval x) (s0_n1126.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2467 x) (s0_p1749 x)
theorem s0_p2503 (x : Nat → Bool) : badStar (s0_n1978.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1977.eval x) (s0_n1957.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2502 x) (s0_p2451 x)
theorem s0_p2504 (x : Nat → Bool) : badStar (s0_n1979.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1978.eval x) (s0_n1959.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2503 x) (s0_p2457 x)
theorem s0_p2505 (x : Nat → Bool) : badStar (s0_n1980.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1977.eval x) (s0_n1660.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2502 x) (s0_p2121 x)
theorem s0_p2506 (x : Nat → Bool) : badStar (s0_n1150.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2507 (x : Nat → Bool) : badStar (s0_n1662.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1446.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2506 x) (s0_p2097 x)
theorem s0_p2508 (x : Nat → Bool) : badStar (s0_n1663.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1662.eval x) (s0_n1447.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2507 x) (s0_p2456 x)
theorem s0_p2509 (x : Nat → Bool) : badStar (s0_n1981.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1980.eval x) (s0_n1663.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2505 x) (s0_p2508 x)
theorem s0_p2510 (x : Nat → Bool) : badStar (s0_n1982.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1979.eval x) (s0_n1981.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2504 x) (s0_p2509 x)
theorem s0_p2511 (x : Nat → Bool) : badStar (s0_n1983.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn9.eval x) (s0_n1106.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2437 x) (s0_p2105 x)
theorem s0_p2512 (x : Nat → Bool) : badStar (s0_n1666.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1448.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2097 x) (s0_p1449 x)
theorem s0_p2513 (x : Nat → Bool) : badStar (s0_n1984.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1983.eval x) (s0_n1666.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2511 x) (s0_p2512 x)
theorem s0_p2514 (x : Nat → Bool) : badStar (s0_n1660.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1442.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2482 x) (s0_p2148 x)
theorem s0_p2515 (x : Nat → Bool) : badStar (s0_n1466.eval x) (bn372.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1448.eval x) (bn3.eval x) (bn5.eval x) (bn0.eval x) (bn0.eval x) (s0_p2148 x) (s0_p2485 x)
theorem s0_p2516 (x : Nat → Bool) : badStar (s0_n1668.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1660.eval x) (s0_n1466.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2514 x) (s0_p2515 x)
theorem s0_p2517 (x : Nat → Bool) : badStar (s0_n1985.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1984.eval x) (s0_n1668.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2513 x) (s0_p2516 x)
theorem s0_p2518 (x : Nat → Bool) : badStar (s0_n1673.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1442.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2506 x) (s0_p2148 x)
theorem s0_p2519 (x : Nat → Bool) : badStar (s0_n1702.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1673.eval x) (s0_n1455.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2518 x) (s0_p2107 x)
theorem s0_p2520 (x : Nat → Bool) : badStar (s0_n1470.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1114.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2491 x) (s0_p2484 x)
theorem s0_p2521 (x : Nat → Bool) : badStar (s0_n1471.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n1466.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2520 x) (s0_p2515 x)
theorem s0_p2522 (x : Nat → Bool) : badStar (s0_n1703.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1702.eval x) (s0_n1471.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2519 x) (s0_p2521 x)
theorem s0_p2523 (x : Nat → Bool) : badStar (s0_n1986.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1985.eval x) (s0_n1703.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2517 x) (s0_p2522 x)
theorem s0_p2524 (x : Nat → Bool) : badStar (s0_n1987.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n1982.eval x) (s0_n1986.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2510 x) (s0_p2523 x)
theorem s0_p2525 (x : Nat → Bool) : badStar (s0_n1988.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn3.eval x) (s0_n1446.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2467 x) (s0_p2097 x)
theorem s0_p2526 (x : Nat → Bool) : badStar (s0_n1989.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1126.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2097 x) (s0_p1392 x)
theorem s0_p2527 (x : Nat → Bool) : badStar (s0_n1990.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1988.eval x) (s0_n1989.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2525 x) (s0_p2526 x)
theorem s0_p2528 (x : Nat → Bool) : badStar (s0_n1674.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1673.eval x) (s0_n1466.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2518 x) (s0_p2515 x)
theorem s0_p2529 (x : Nat → Bool) : badStar (s0_n1991.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1990.eval x) (s0_n1674.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2527 x) (s0_p2528 x)
theorem s0_p2530 (x : Nat → Bool) : badStar (s0_n1992.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn9.eval x) (s0_n1124.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2437 x) (s0_p2141 x)
theorem s0_p2531 (x : Nat → Bool) : badStar (s0_n1993.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1992.eval x) (s0_n1455.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2530 x) (s0_p2107 x)
theorem s0_p2532 (x : Nat → Bool) : badStar (s0_n1677.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1114.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2482 x) (s0_p2484 x)
theorem s0_p2533 (x : Nat → Bool) : badStar (s0_n1678.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1677.eval x) (s0_n1466.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2532 x) (s0_p2515 x)
theorem s0_p2534 (x : Nat → Bool) : badStar (s0_n1994.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1993.eval x) (s0_n1678.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2531 x) (s0_p2533 x)
theorem s0_p2535 (x : Nat → Bool) : badStar (s0_n1995.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1991.eval x) (s0_n1994.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2529 x) (s0_p2534 x)
theorem s0_p2536 (x : Nat → Bool) : badStar (s0_n1895.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1114.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2461 x) (s0_p2484 x)
theorem s0_p2537 (x : Nat → Bool) : badStar (s0_n1155.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p2538 (x : Nat → Bool) : badStar (s0_n1476.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1155.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2169 x) (s0_p2537 x)
theorem s0_p2539 (x : Nat → Bool) : badStar (s0_n1896.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1895.eval x) (s0_n1476.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2536 x) (s0_p2538 x)
theorem s0_p2540 (x : Nat → Bool) : badStar (s0_n1124.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2541 (x : Nat → Bool) : badStar (s0_n1478.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1097.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2540 x) (s0_p2203 x)
theorem s0_p2542 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn5.eval x) = (bn0.eval x) := rfl
theorem s0_p2543 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn372.eval x) = (bn0.eval x) := merge badStar false true false (x 0) (s0_n1127.eval x) (s0_n1127.eval x) (bn3.eval x) (bn5.eval x) (bn0.eval x) (bn0.eval x) (s0_p2492 x) (s0_p2542 x)
theorem s0_p2544 (x : Nat → Bool) : badStar (s0_n1479.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1478.eval x) (s0_n1127.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2541 x) (s0_p2543 x)
theorem s0_p2545 (x : Nat → Bool) : badStar (s0_n1897.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1896.eval x) (s0_n1479.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2539 x) (s0_p2544 x)
theorem s0_p2546 (x : Nat → Bool) : badStar (s0_n1481.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1127.eval x) (s0_n1110.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2492 x) (s0_p2248 x)
theorem s0_p2547 (x : Nat → Bool) : badStar (s0_n1898.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1895.eval x) (s0_n1481.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2536 x) (s0_p2546 x)
theorem s0_p2548 (x : Nat → Bool) : badStar (s0_n1442.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2549 (x : Nat → Bool) : badStar (s0_n1483.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1452.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2548 x) (s0_p2304 x)
theorem s0_p2550 (x : Nat → Bool) : badStar (s0_n1107.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2551 (x : Nat → Bool) : badStar (s0_n1107.eval x) (bn5.eval x) = (bn0.eval x) := rfl
theorem s0_p2552 (x : Nat → Bool) : badStar (s0_n1107.eval x) (bn372.eval x) = (bn0.eval x) := merge badStar false true false (x 0) (s0_n1107.eval x) (s0_n1107.eval x) (bn3.eval x) (bn5.eval x) (bn0.eval x) (bn0.eval x) (s0_p2550 x) (s0_p2551 x)
theorem s0_p2553 (x : Nat → Bool) : badStar (s0_n1484.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1483.eval x) (s0_n1107.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2549 x) (s0_p2552 x)
theorem s0_p2554 (x : Nat → Bool) : badStar (s0_n1899.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1898.eval x) (s0_n1484.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2547 x) (s0_p2553 x)
theorem s0_p2555 (x : Nat → Bool) : badStar (s0_n1900.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1897.eval x) (s0_n1899.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2545 x) (s0_p2554 x)
theorem s0_p2556 (x : Nat → Bool) : badStar (s0_n1996.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n1995.eval x) (s0_n1900.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2535 x) (s0_p2555 x)
theorem s0_p2557 (x : Nat → Bool) : badStar (s0_n1997.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 5) (s0_n1987.eval x) (s0_n1996.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2524 x) (s0_p2556 x)
theorem s0_p2558 (x : Nat → Bool) : badStar (s0_n1998.eval x) (bn826.eval x) = (s0_n2212.eval x) := merge badStar true true true (x 6) (s0_n1976.eval x) (s0_n1997.eval x) (bn825.eval x) (bn820.eval x) (s0_n2211.eval x) (bn0.eval x) (s0_p2501 x) (s0_p2557 x)
theorem s0_p2559 (x : Nat → Bool) : badStar (s0_n1999.eval x) (bn29.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1172.eval x) (bn0.eval x) (bn3.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1740 x)
theorem s0_p2560 (x : Nat → Bool) : badStar (s0_n2000.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1999.eval x) (s0_n1641.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2559 x) (s0_p2469 x)
theorem s0_p2561 (x : Nat → Bool) : badStar (s0_n2001.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n2000.eval x) (s0_n1959.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2560 x) (s0_p2457 x)
theorem s0_p2562 (x : Nat → Bool) : badStar (s0_n2002.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1999.eval x) (s0_n1660.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2559 x) (s0_p2121 x)
theorem s0_p2563 (x : Nat → Bool) : badStar (s0_n2003.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn9.eval x) (s0_n1446.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2437 x) (s0_p2097 x)
theorem s0_p2564 (x : Nat → Bool) : badStar (s0_n2004.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n2003.eval x) (s0_n1447.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2563 x) (s0_p2456 x)
theorem s0_p2565 (x : Nat → Bool) : badStar (s0_n2005.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n2002.eval x) (s0_n2004.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2562 x) (s0_p2564 x)
theorem s0_p2566 (x : Nat → Bool) : badStar (s0_n2006.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n2001.eval x) (s0_n2005.eval x) (bn818.eval x) (bn818.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2561 x) (s0_p2565 x)
theorem s0_p2567 (x : Nat → Bool) : badStar (s0_n2007.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1646.eval x) (s0_n1989.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2459 x) (s0_p2526 x)
theorem s0_p2568 (x : Nat → Bool) : badStar (s0_n2008.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n2007.eval x) (s0_n1674.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2567 x) (s0_p2528 x)
theorem s0_p2569 (x : Nat → Bool) : badStar (s0_n1125.eval x) (bn29.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1124.eval x) (bn0.eval x) (bn3.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2141 x)
theorem s0_p2570 (x : Nat → Bool) : badStar (s0_n1676.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1125.eval x) (s0_n1455.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2569 x) (s0_p2107 x)
theorem s0_p2571 (x : Nat → Bool) : badStar (s0_n1679.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1676.eval x) (s0_n1678.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2570 x) (s0_p2533 x)
theorem s0_p2572 (x : Nat → Bool) : badStar (s0_n2009.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n2008.eval x) (s0_n1679.eval x) (bn818.eval x) (bn818.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2568 x) (s0_p2571 x)
theorem s0_p2573 (x : Nat → Bool) : badStar (s0_n2010.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 4) (s0_n2006.eval x) (s0_n2009.eval x) (bn818.eval x) (bn818.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2566 x) (s0_p2572 x)
theorem s0_p2574 (x : Nat → Bool) : badStar (s0_n1463.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1448.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2105 x) (s0_p1449 x)
theorem s0_p2575 (x : Nat → Bool) : badStar (s0_n2011.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n2003.eval x) (s0_n1463.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2563 x) (s0_p2574 x)
theorem s0_p2576 (x : Nat → Bool) : badStar (s0_n2012.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2011.eval x) (s0_n1668.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2575 x) (s0_p2516 x)
theorem s0_p2577 (x : Nat → Bool) : badStar (s0_n2013.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n2012.eval x) (s0_n1994.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2576 x) (s0_p2534 x)
theorem s0_p2578 (x : Nat → Bool) : badStar (s0_n2014.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n2013.eval x) (s0_n1900.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2577 x) (s0_p2555 x)
theorem s0_p2579 (x : Nat → Bool) : badStar (s0_n2015.eval x) (bn827.eval x) = (s0_n2211.eval x) := merge badStar true true true (x 5) (s0_n2010.eval x) (s0_n2014.eval x) (bn818.eval x) (bn820.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2573 x) (s0_p2578 x)
theorem s0_p2580 (x : Nat → Bool) : badStar (s0_n2016.eval x) (bn377.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn70.eval x) (s0_n1106.eval x) (bn70.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2478 x) (s0_p2105 x)
theorem s0_p2581 (x : Nat → Bool) : badStar (s0_n2017.eval x) (bn821.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n2016.eval x) (s0_n1478.eval x) (bn377.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2580 x) (s0_p2142 x)
theorem s0_p2582 (x : Nat → Bool) : badStar (s0_n1504.eval x) (bn372.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1448.eval x) (bn3.eval x) (bn5.eval x) (bn0.eval x) (bn0.eval x) (s0_p2169 x) (s0_p2485 x)
theorem s0_p2583 (x : Nat → Bool) : badStar (s0_n1709.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1677.eval x) (s0_n1504.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2532 x) (s0_p2582 x)
theorem s0_p2584 (x : Nat → Bool) : badStar (s0_n2018.eval x) (bn822.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2017.eval x) (s0_n1709.eval x) (bn821.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2581 x) (s0_p2583 x)
theorem s0_p2585 (x : Nat → Bool) : badStar (s0_n2019.eval x) (bn561.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn1.eval x) (s0_n1249.eval x) (bn1.eval x) (bn143.eval x) (bn0.eval x) (bn0.eval x) (s0_p2453 x) (s0_p1613 x)
theorem s0_p2586 (x : Nat → Bool) : badStar (s0_n2020.eval x) (bn828.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n2019.eval x) (s0_n1444.eval x) (bn561.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2585 x) (s0_p2480 x)
theorem s0_p2587 (x : Nat → Bool) : badStar (s0_n1126.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2588 (x : Nat → Bool) : badStar (s0_n1508.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1114.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2587 x) (s0_p2484 x)
theorem s0_p2589 (x : Nat → Bool) : badStar (s0_n1509.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1508.eval x) (s0_n1504.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2588 x) (s0_p2582 x)
theorem s0_p2590 (x : Nat → Bool) : badStar (s0_n2021.eval x) (bn829.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2020.eval x) (s0_n1509.eval x) (bn828.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2586 x) (s0_p2589 x)
theorem s0_p2591 (x : Nat → Bool) : badStar (s0_n2022.eval x) (bn830.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n2018.eval x) (s0_n2021.eval x) (bn822.eval x) (bn829.eval x) (bn0.eval x) (bn0.eval x) (s0_p2584 x) (s0_p2590 x)
theorem s0_p2592 (x : Nat → Bool) : badStar (s0_n1714.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1104.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2461 x) (s0_p2169 x)
theorem s0_p2593 (x : Nat → Bool) : badStar (s0_n1525.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1155.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2484 x) (s0_p2537 x)
theorem s0_p2594 (x : Nat → Bool) : badStar (s0_n1715.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1714.eval x) (s0_n1525.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2592 x) (s0_p2593 x)
theorem s0_p2595 (x : Nat → Bool) : badStar (s0_n1527.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1127.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2540 x) (s0_p2492 x)
theorem s0_p2596 (x : Nat → Bool) : badStar (s0_n1516.eval x) (bn372.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1127.eval x) (bn3.eval x) (bn5.eval x) (bn0.eval x) (bn0.eval x) (s0_p2203 x) (s0_p2542 x)
theorem s0_p2597 (x : Nat → Bool) : badStar (s0_n1528.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1527.eval x) (s0_n1516.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2595 x) (s0_p2596 x)
theorem s0_p2598 (x : Nat → Bool) : badStar (s0_n1721.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1715.eval x) (s0_n1528.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2594 x) (s0_p2597 x)
theorem s0_p2599 (x : Nat → Bool) : badStar (s0_n1490.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1448.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2587 x) (s0_p2195 x)
theorem s0_p2600 (x : Nat → Bool) : badStar (s0_n1520.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1519.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2599 x) (s0_p2196 x)
theorem s0_p2601 (x : Nat → Bool) : badStar (s0_n1492.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1097.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2548 x) (s0_p2203 x)
theorem s0_p2602 (x : Nat → Bool) : badStar (s0_n1521.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1492.eval x) (s0_n1516.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2601 x) (s0_p2596 x)
theorem s0_p2603 (x : Nat → Bool) : badStar (s0_n1522.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1520.eval x) (s0_n1521.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2600 x) (s0_p2602 x)
theorem s0_p2604 (x : Nat → Bool) : badStar (s0_n1722.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1721.eval x) (s0_n1522.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2598 x) (s0_p2603 x)
theorem s0_p2605 (x : Nat → Bool) : badStar (s0_n2023.eval x) (bn831.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n2022.eval x) (s0_n1722.eval x) (bn830.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2591 x) (s0_p2604 x)
theorem s0_p2606 (x : Nat → Bool) : badStar (s0_n2024.eval x) (bn186.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1695.eval x) (s0_n1456.eval x) (bn103.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p1679 x) (s0_p2494 x)
theorem s0_p2607 (x : Nat → Bool) : badStar (s0_n2025.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1126.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2494 x) (s0_p1392 x)
theorem s0_p2608 (x : Nat → Bool) : badStar (s0_n2026.eval x) (bn832.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n2024.eval x) (s0_n2025.eval x) (bn186.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2606 x) (s0_p2607 x)
theorem s0_p2609 (x : Nat → Bool) : badStar (s0_n1448.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2610 (x : Nat → Bool) : badStar (s0_n2027.eval x) (bn566.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1153.eval x) (bn1.eval x) (bn48.eval x) (bn0.eval x) (bn0.eval x) (s0_p2609 x) (s0_p1328 x)
theorem s0_p2611 (x : Nat → Bool) : badStar (s0_n2028.eval x) (bn568.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1153.eval x) (s0_n1698.eval x) (bn48.eval x) (bn106.eval x) (bn0.eval x) (bn0.eval x) (s0_p1328 x) (s0_p1684 x)
theorem s0_p2612 (x : Nat → Bool) : badStar (s0_n2029.eval x) (bn833.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n2027.eval x) (s0_n2028.eval x) (bn566.eval x) (bn568.eval x) (bn0.eval x) (bn0.eval x) (s0_p2610 x) (s0_p2611 x)
theorem s0_p2613 (x : Nat → Bool) : badStar (s0_n2030.eval x) (bn834.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2026.eval x) (s0_n2029.eval x) (bn832.eval x) (bn833.eval x) (bn0.eval x) (bn0.eval x) (s0_p2608 x) (s0_p2612 x)
theorem s0_p2614 (x : Nat → Bool) : badStar (s0_n1106.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2615 (x : Nat → Bool) : badStar (s0_n1541.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1456.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2614 x) (s0_p2494 x)
theorem s0_p2616 (x : Nat → Bool) : badStar (s0_n1155.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2617 (x : Nat → Bool) : badStar (s0_n1542.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1155.eval x) (s0_n1100.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2616 x) (s0_p1315 x)
theorem s0_p2618 (x : Nat → Bool) : badStar (s0_n1543.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1541.eval x) (s0_n1542.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2615 x) (s0_p2617 x)
theorem s0_p2619 (x : Nat → Bool) : badStar (s0_n1097.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2620 (x : Nat → Bool) : badStar (s0_n1115.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2621 (x : Nat → Bool) : badStar (s0_n1544.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1115.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2619 x) (s0_p2620 x)
theorem s0_p2622 (x : Nat → Bool) : badStar (s0_n1545.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2623 (x : Nat → Bool) : badStar (s0_n2031.eval x) (bn571.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1545.eval x) (s0_n1186.eval x) (bn3.eval x) (bn79.eval x) (bn0.eval x) (bn0.eval x) (s0_p2622 x) (s0_p1341 x)
theorem s0_p2624 (x : Nat → Bool) : badStar (s0_n2032.eval x) (bn835.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1544.eval x) (s0_n2031.eval x) (bn369.eval x) (bn571.eval x) (bn0.eval x) (bn0.eval x) (s0_p2621 x) (s0_p2623 x)
theorem s0_p2625 (x : Nat → Bool) : badStar (s0_n2033.eval x) (bn836.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1543.eval x) (s0_n2032.eval x) (bn819.eval x) (bn835.eval x) (bn0.eval x) (bn0.eval x) (s0_p2618 x) (s0_p2624 x)
theorem s0_p2626 (x : Nat → Bool) : badStar (s0_n2034.eval x) (bn837.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n2030.eval x) (s0_n2033.eval x) (bn834.eval x) (bn836.eval x) (bn0.eval x) (bn0.eval x) (s0_p2613 x) (s0_p2625 x)
theorem s0_p2627 (x : Nat → Bool) : badStar (s0_n2035.eval x) (bn838.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n1722.eval x) (s0_n2034.eval x) (bn820.eval x) (bn837.eval x) (bn0.eval x) (bn0.eval x) (s0_p2604 x) (s0_p2626 x)
theorem s0_p2628 (x : Nat → Bool) : badStar (s0_n2036.eval x) (bn839.eval x) = (bn0.eval x) := merge badStar true true false (x 5) (s0_n2023.eval x) (s0_n2035.eval x) (bn831.eval x) (bn838.eval x) (bn0.eval x) (bn0.eval x) (s0_p2605 x) (s0_p2627 x)
theorem s0_p2629 (x : Nat → Bool) : badStar (s0_n2037.eval x) (bn840.eval x) = (s0_n2212.eval x) := merge badStar true true true (x 6) (s0_n2015.eval x) (s0_n2036.eval x) (bn827.eval x) (bn839.eval x) (s0_n2211.eval x) (bn0.eval x) (s0_p2579 x) (s0_p2628 x)
theorem s0_p2630 (x : Nat → Bool) : badStar (s0_n2038.eval x) (bn841.eval x) = (s0_n2212.eval x) := merge badStar true true false (x 7) (s0_n1998.eval x) (s0_n2037.eval x) (bn826.eval x) (bn840.eval x) (s0_n2212.eval x) (s0_n2212.eval x) (s0_p2558 x) (s0_p2629 x)
theorem s0_p2631 (x : Nat → Bool) : badStar (bn2.eval x) (bn29.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (bn1.eval x) (bn0.eval x) (bn3.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1712 x)
theorem s0_p2632 (x : Nat → Bool) : badStar (s0_n2039.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (bn2.eval x) (s0_n1662.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2631 x) (s0_p2115 x)
theorem s0_p2633 (x : Nat → Bool) : badStar (s0_n2040.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n2039.eval x) (s0_n1954.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2632 x) (s0_p2447 x)
theorem s0_p2634 (x : Nat → Bool) : badStar (s0_n2041.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn1.eval x) (s0_n1126.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1712 x) (s0_p1392 x)
theorem s0_p2635 (x : Nat → Bool) : badStar (s0_n2042.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (bn2.eval x) (s0_n2041.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2631 x) (s0_p2634 x)
theorem s0_p2636 (x : Nat → Bool) : badStar (s0_n2043.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1963.eval x) (s0_n1895.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2468 x) (s0_p2440 x)
theorem s0_p2637 (x : Nat → Bool) : badStar (s0_n2044.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n2042.eval x) (s0_n2043.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2635 x) (s0_p2636 x)
theorem s0_p2638 (x : Nat → Bool) : badStar (s0_n2045.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n2040.eval x) (s0_n2044.eval x) (bn818.eval x) (bn818.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2633 x) (s0_p2637 x)
theorem s0_p2639 (x : Nat → Bool) : badStar (s0_n1096.eval x) (bn29.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn0.eval x) (bn3.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2120 x)
theorem s0_p2640 (x : Nat → Bool) : badStar (s0_n2046.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1096.eval x) (s0_n1957.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2639 x) (s0_p2451 x)
theorem s0_p2641 (x : Nat → Bool) : badStar (s0_n2047.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n2046.eval x) (s0_n2004.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2640 x) (s0_p2564 x)
theorem s0_p2642 (x : Nat → Bool) : badStar (s0_n1732.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1640.eval x) (s0_n1508.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2450 x) (s0_p2179 x)
theorem s0_p2643 (x : Nat → Bool) : badStar (s0_n1733.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1124.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2506 x) (s0_p2141 x)
theorem s0_p2644 (x : Nat → Bool) : badStar (s0_n1734.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1733.eval x) (s0_n1447.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2643 x) (s0_p2456 x)
theorem s0_p2645 (x : Nat → Bool) : badStar (s0_n1735.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1732.eval x) (s0_n1734.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2642 x) (s0_p2644 x)
theorem s0_p2646 (x : Nat → Bool) : badStar (s0_n2048.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n2047.eval x) (s0_n1735.eval x) (bn818.eval x) (bn818.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2641 x) (s0_p2645 x)
theorem s0_p2647 (x : Nat → Bool) : badStar (s0_n2049.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 4) (s0_n2045.eval x) (s0_n2048.eval x) (bn818.eval x) (bn818.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2638 x) (s0_p2646 x)
theorem s0_p2648 (x : Nat → Bool) : badStar (s0_n2050.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1966.eval x) (s0_n1641.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2472 x) (s0_p2469 x)
theorem s0_p2649 (x : Nat → Bool) : badStar (s0_n2051.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2050.eval x) (s0_n1663.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2648 x) (s0_p2508 x)
theorem s0_p2650 (x : Nat → Bool) : badStar (s0_n2052.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1977.eval x) (s0_n1508.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2502 x) (s0_p2179 x)
theorem s0_p2651 (x : Nat → Bool) : badStar (s0_n2053.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2052.eval x) (s0_n1734.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2650 x) (s0_p2644 x)
theorem s0_p2652 (x : Nat → Bool) : badStar (s0_n2054.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n2051.eval x) (s0_n2053.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2649 x) (s0_p2651 x)
theorem s0_p2653 (x : Nat → Bool) : badStar (s0_n1707.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn1.eval x) (s0_n1106.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2453 x) (s0_p2105 x)
theorem s0_p2654 (x : Nat → Bool) : badStar (s0_n1269.eval x) (bn163.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1249.eval x) (s0_n1097.eval x) (bn143.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1613 x) (s0_p1312 x)
theorem s0_p2655 (x : Nat → Bool) : badStar (s0_n2055.eval x) (bn842.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1707.eval x) (s0_n1269.eval x) (bn369.eval x) (bn163.eval x) (bn0.eval x) (bn0.eval x) (s0_p2653 x) (s0_p2654 x)
theorem s0_p2656 (x : Nat → Bool) : badStar (s0_n1512.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1104.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2587 x) (s0_p2169 x)
theorem s0_p2657 (x : Nat → Bool) : badStar (s0_n1555.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1512.eval x) (s0_n1554.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2656 x) (s0_p2486 x)
theorem s0_p2658 (x : Nat → Bool) : badStar (s0_n2056.eval x) (bn843.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2055.eval x) (s0_n1555.eval x) (bn842.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2655 x) (s0_p2657 x)
theorem s0_p2659 (x : Nat → Bool) : badStar (s0_n1927.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1707.eval x) (s0_n1453.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2653 x) (s0_p2489 x)
theorem s0_p2660 (x : Nat → Bool) : badStar (s0_n1559.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1527.eval x) (s0_n1558.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2595 x) (s0_p2496 x)
theorem s0_p2661 (x : Nat → Bool) : badStar (s0_n1928.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1927.eval x) (s0_n1559.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2659 x) (s0_p2660 x)
theorem s0_p2662 (x : Nat → Bool) : badStar (s0_n2057.eval x) (bn844.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n2056.eval x) (s0_n1928.eval x) (bn843.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2658 x) (s0_p2661 x)
theorem s0_p2663 (x : Nat → Bool) : badStar (s0_n2058.eval x) (bn845.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n2054.eval x) (s0_n2057.eval x) (bn820.eval x) (bn844.eval x) (bn0.eval x) (bn0.eval x) (s0_p2652 x) (s0_p2662 x)
theorem s0_p2664 (x : Nat → Bool) : badStar (s0_n2059.eval x) (bn846.eval x) = (s0_n2211.eval x) := merge badStar true true true (x 5) (s0_n2049.eval x) (s0_n2058.eval x) (bn818.eval x) (bn845.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2647 x) (s0_p2663 x)
theorem s0_p2665 (x : Nat → Bool) : badStar (s0_n2060.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1977.eval x) (s0_n1677.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2502 x) (s0_p2134 x)
theorem s0_p2666 (x : Nat → Bool) : badStar (s0_n1740.eval x) (bn372.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1104.eval x) (bn3.eval x) (bn5.eval x) (bn0.eval x) (bn0.eval x) (s0_p2141 x) (s0_p2455 x)
theorem s0_p2667 (x : Nat → Bool) : badStar (s0_n2061.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1951.eval x) (s0_n1740.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2454 x) (s0_p2666 x)
theorem s0_p2668 (x : Nat → Bool) : badStar (s0_n2062.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2060.eval x) (s0_n2061.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2665 x) (s0_p2667 x)
theorem s0_p2669 (x : Nat → Bool) : badStar (s0_n1743.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1662.eval x) (s0_n1740.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2507 x) (s0_p2666 x)
theorem s0_p2670 (x : Nat → Bool) : badStar (s0_n2063.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2052.eval x) (s0_n1743.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2650 x) (s0_p2669 x)
theorem s0_p2671 (x : Nat → Bool) : badStar (s0_n2064.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n2062.eval x) (s0_n2063.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2668 x) (s0_p2670 x)
theorem s0_p2672 (x : Nat → Bool) : badStar (s0_n2065.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1983.eval x) (s0_n1527.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2511 x) (s0_p2183 x)
theorem s0_p2673 (x : Nat → Bool) : badStar (s0_n1747.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1660.eval x) (s0_n1554.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2514 x) (s0_p2486 x)
theorem s0_p2674 (x : Nat → Bool) : badStar (s0_n2066.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2065.eval x) (s0_n1747.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2672 x) (s0_p2673 x)
theorem s0_p2675 (x : Nat → Bool) : badStar (s0_n1757.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1673.eval x) (s0_n1492.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2518 x) (s0_p2165 x)
theorem s0_p2676 (x : Nat → Bool) : badStar (s0_n1568.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n1554.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2520 x) (s0_p2486 x)
theorem s0_p2677 (x : Nat → Bool) : badStar (s0_n1758.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1757.eval x) (s0_n1568.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2675 x) (s0_p2676 x)
theorem s0_p2678 (x : Nat → Bool) : badStar (s0_n2067.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n2066.eval x) (s0_n1758.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2674 x) (s0_p2677 x)
theorem s0_p2679 (x : Nat → Bool) : badStar (s0_n2068.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n2064.eval x) (s0_n2067.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2671 x) (s0_p2678 x)
theorem s0_p2680 (x : Nat → Bool) : badStar (s0_n1580.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1544.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2599 x) (s0_p2205 x)
theorem s0_p2681 (x : Nat → Bool) : badStar (s0_n1104.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2682 (x : Nat → Bool) : badStar (s0_n1496.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1452.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2681 x) (s0_p2304 x)
theorem s0_p2683 (x : Nat → Bool) : badStar (s0_n1110.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2684 (x : Nat → Bool) : badStar (s0_n1573.eval x) (bn372.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1110.eval x) (s0_n1107.eval x) (bn3.eval x) (bn5.eval x) (bn0.eval x) (bn0.eval x) (s0_p2683 x) (s0_p2551 x)
theorem s0_p2685 (x : Nat → Bool) : badStar (s0_n1574.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1496.eval x) (s0_n1573.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2682 x) (s0_p2684 x)
theorem s0_p2686 (x : Nat → Bool) : badStar (s0_n1581.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1580.eval x) (s0_n1574.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2680 x) (s0_p2685 x)
theorem s0_p2687 (x : Nat → Bool) : badStar (s0_n1582.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1522.eval x) (s0_n1581.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2603 x) (s0_p2686 x)
theorem s0_p2688 (x : Nat → Bool) : badStar (s0_n2069.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n2067.eval x) (s0_n1582.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2678 x) (s0_p2687 x)
theorem s0_p2689 (x : Nat → Bool) : badStar (s0_n2070.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 5) (s0_n2068.eval x) (s0_n2069.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2679 x) (s0_p2688 x)
theorem s0_p2690 (x : Nat → Bool) : badStar (s0_n2071.eval x) (bn847.eval x) = (s0_n2212.eval x) := merge badStar true true true (x 6) (s0_n2059.eval x) (s0_n2070.eval x) (bn846.eval x) (bn820.eval x) (s0_n2211.eval x) (bn0.eval x) (s0_p2664 x) (s0_p2689 x)
theorem s0_p2691 (x : Nat → Bool) : badStar (s0_n1739.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1640.eval x) (s0_n1470.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2450 x) (s0_p2126 x)
theorem s0_p2692 (x : Nat → Bool) : badStar (s0_n1643.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1446.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2461 x) (s0_p2097 x)
theorem s0_p2693 (x : Nat → Bool) : badStar (s0_n1741.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1643.eval x) (s0_n1740.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2692 x) (s0_p2666 x)
theorem s0_p2694 (x : Nat → Bool) : badStar (s0_n1742.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1739.eval x) (s0_n1741.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2691 x) (s0_p2693 x)
theorem s0_p2695 (x : Nat → Bool) : badStar (s0_n1744.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1732.eval x) (s0_n1743.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2642 x) (s0_p2669 x)
theorem s0_p2696 (x : Nat → Bool) : badStar (s0_n1745.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1742.eval x) (s0_n1744.eval x) (bn818.eval x) (bn818.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2694 x) (s0_p2695 x)
theorem s0_p2697 (x : Nat → Bool) : badStar (s0_n1133.eval x) (bn29.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1106.eval x) (bn0.eval x) (bn3.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2105 x)
theorem s0_p2698 (x : Nat → Bool) : badStar (s0_n1746.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1527.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2697 x) (s0_p2183 x)
theorem s0_p2699 (x : Nat → Bool) : badStar (s0_n1748.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1746.eval x) (s0_n1747.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2698 x) (s0_p2673 x)
theorem s0_p2700 (x : Nat → Bool) : badStar (s0_n1443.eval x) (bn29.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1442.eval x) (bn0.eval x) (bn3.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2148 x)
theorem s0_p2701 (x : Nat → Bool) : badStar (s0_n1567.eval x) (bn816.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1492.eval x) (bn29.eval x) (bn371.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2700 x) (s0_p2165 x)
theorem s0_p2702 (x : Nat → Bool) : badStar (s0_n1569.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1567.eval x) (s0_n1568.eval x) (bn816.eval x) (bn817.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2701 x) (s0_p2676 x)
theorem s0_p2703 (x : Nat → Bool) : badStar (s0_n1749.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1748.eval x) (s0_n1569.eval x) (bn818.eval x) (bn818.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2699 x) (s0_p2702 x)
theorem s0_p2704 (x : Nat → Bool) : badStar (s0_n1750.eval x) (bn818.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 4) (s0_n1745.eval x) (s0_n1749.eval x) (bn818.eval x) (bn818.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2696 x) (s0_p2703 x)
theorem s0_p2705 (x : Nat → Bool) : badStar (s0_n1754.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1106.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2506 x) (s0_p2105 x)
theorem s0_p2706 (x : Nat → Bool) : badStar (s0_n1515.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1127.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2148 x) (s0_p2106 x)
theorem s0_p2707 (x : Nat → Bool) : badStar (s0_n1755.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1754.eval x) (s0_n1515.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2705 x) (s0_p2706 x)
theorem s0_p2708 (x : Nat → Bool) : badStar (s0_n1465.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1442.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2491 x) (s0_p2148 x)
theorem s0_p2709 (x : Nat → Bool) : badStar (s0_n1565.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1465.eval x) (s0_n1554.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2708 x) (s0_p2486 x)
theorem s0_p2710 (x : Nat → Bool) : badStar (s0_n1756.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1755.eval x) (s0_n1565.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2707 x) (s0_p2709 x)
theorem s0_p2711 (x : Nat → Bool) : badStar (s0_n1759.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1756.eval x) (s0_n1758.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2710 x) (s0_p2677 x)
theorem s0_p2712 (x : Nat → Bool) : badStar (s0_n1760.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n1759.eval x) (s0_n1582.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2711 x) (s0_p2687 x)
theorem s0_p2713 (x : Nat → Bool) : badStar (s0_n1761.eval x) (bn827.eval x) = (s0_n2211.eval x) := merge badStar true true true (x 5) (s0_n1750.eval x) (s0_n1760.eval x) (bn818.eval x) (bn820.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2704 x) (s0_p2712 x)
theorem s0_p2714 (x : Nat → Bool) : badStar (s0_n1159.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn1.eval x) (s0_n1114.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2453 x) (s0_p2484 x)
theorem s0_p2715 (x : Nat → Bool) : badStar (s0_n1762.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1452.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2141 x) (s0_p1555 x)
theorem s0_p2716 (x : Nat → Bool) : badStar (s0_n1763.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1159.eval x) (s0_n1762.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2714 x) (s0_p2715 x)
theorem s0_p2717 (x : Nat → Bool) : badStar (s0_n1764.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1456.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2491 x) (s0_p2494 x)
theorem s0_p2718 (x : Nat → Bool) : badStar (s0_n1592.eval x) (bn372.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1127.eval x) (s0_n1155.eval x) (bn3.eval x) (bn5.eval x) (bn0.eval x) (bn0.eval x) (s0_p2492 x) (s0_p2495 x)
theorem s0_p2719 (x : Nat → Bool) : badStar (s0_n1765.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1764.eval x) (s0_n1592.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2717 x) (s0_p2718 x)
theorem s0_p2720 (x : Nat → Bool) : badStar (s0_n1766.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1763.eval x) (s0_n1765.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2716 x) (s0_p2719 x)
theorem s0_p2721 (x : Nat → Bool) : badStar (s0_n1589.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1452.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2105 x) (s0_p1555 x)
theorem s0_p2722 (x : Nat → Bool) : badStar (s0_n1767.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1159.eval x) (s0_n1589.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2714 x) (s0_p2721 x)
theorem s0_p2723 (x : Nat → Bool) : badStar (s0_n1591.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1456.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2540 x) (s0_p2494 x)
theorem s0_p2724 (x : Nat → Bool) : badStar (s0_n1593.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1591.eval x) (s0_n1592.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2723 x) (s0_p2718 x)
theorem s0_p2725 (x : Nat → Bool) : badStar (s0_n1768.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1767.eval x) (s0_n1593.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2722 x) (s0_p2724 x)
theorem s0_p2726 (x : Nat → Bool) : badStar (s0_n1769.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1766.eval x) (s0_n1768.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2720 x) (s0_p2725 x)
theorem s0_p2727 (x : Nat → Bool) : badStar (s0_n1173.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1127.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2461 x) (s0_p2492 x)
theorem s0_p2728 (x : Nat → Bool) : badStar (s0_n1610.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1110.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2484 x) (s0_p2248 x)
theorem s0_p2729 (x : Nat → Bool) : badStar (s0_n1770.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1173.eval x) (s0_n1610.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2727 x) (s0_p2728 x)
theorem s0_p2730 (x : Nat → Bool) : badStar (s0_n1612.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1107.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2548 x) (s0_p2550 x)
theorem s0_p2731 (x : Nat → Bool) : badStar (s0_n1599.eval x) (bn372.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1452.eval x) (s0_n1107.eval x) (bn3.eval x) (bn5.eval x) (bn0.eval x) (bn0.eval x) (s0_p2304 x) (s0_p2551 x)
theorem s0_p2732 (x : Nat → Bool) : badStar (s0_n1613.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1612.eval x) (s0_n1599.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2730 x) (s0_p2731 x)
theorem s0_p2733 (x : Nat → Bool) : badStar (s0_n1776.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1770.eval x) (s0_n1613.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2729 x) (s0_p2732 x)
theorem s0_p2734 (x : Nat → Bool) : badStar (s0_n1134.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2587 x) (s0_p2203 x)
theorem s0_p2735 (x : Nat → Bool) : badStar (s0_n1602.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1115.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2195 x) (s0_p2204 x)
theorem s0_p2736 (x : Nat → Bool) : badStar (s0_n1603.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1134.eval x) (s0_n1602.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2734 x) (s0_p2735 x)
theorem s0_p2737 (x : Nat → Bool) : badStar (s0_n1604.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1110.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2681 x) (s0_p2683 x)
theorem s0_p2738 (x : Nat → Bool) : badStar (s0_n1605.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1604.eval x) (s0_n1599.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2737 x) (s0_p2731 x)
theorem s0_p2739 (x : Nat → Bool) : badStar (s0_n1606.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1603.eval x) (s0_n1605.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2736 x) (s0_p2738 x)
theorem s0_p2740 (x : Nat → Bool) : badStar (s0_n1777.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1776.eval x) (s0_n1606.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2733 x) (s0_p2739 x)
theorem s0_p2741 (x : Nat → Bool) : badStar (s0_n2072.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n1769.eval x) (s0_n1777.eval x) (bn820.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2726 x) (s0_p2740 x)
theorem s0_p2742 (x : Nat → Bool) : badStar (s0_n1619.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1155.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2614 x) (s0_p2616 x)
theorem s0_p2743 (x : Nat → Bool) : badStar (s0_n1620.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1100.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2494 x) (s0_p1315 x)
theorem s0_p2744 (x : Nat → Bool) : badStar (s0_n1621.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1619.eval x) (s0_n1620.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2742 x) (s0_p2743 x)
theorem s0_p2745 (x : Nat → Bool) : badStar (s0_n1622.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1545.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2619 x) (s0_p2622 x)
theorem s0_p2746 (x : Nat → Bool) : badStar (s0_n2073.eval x) (bn571.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1115.eval x) (s0_n1186.eval x) (bn3.eval x) (bn79.eval x) (bn0.eval x) (bn0.eval x) (s0_p2620 x) (s0_p1341 x)
theorem s0_p2747 (x : Nat → Bool) : badStar (s0_n2074.eval x) (bn835.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1622.eval x) (s0_n2073.eval x) (bn369.eval x) (bn571.eval x) (bn0.eval x) (bn0.eval x) (s0_p2745 x) (s0_p2746 x)
theorem s0_p2748 (x : Nat → Bool) : badStar (s0_n2075.eval x) (bn836.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1621.eval x) (s0_n2074.eval x) (bn819.eval x) (bn835.eval x) (bn0.eval x) (bn0.eval x) (s0_p2744 x) (s0_p2747 x)
theorem s0_p2749 (x : Nat → Bool) : badStar (s0_n2076.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1155.eval x) (s0_n1126.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2616 x) (s0_p1392 x)
theorem s0_p2750 (x : Nat → Bool) : badStar (s0_n2077.eval x) (bn819.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1619.eval x) (s0_n2076.eval x) (bn369.eval x) (bn371.eval x) (bn0.eval x) (bn0.eval x) (s0_p2742 x) (s0_p2749 x)
theorem s0_p2751 (x : Nat → Bool) : badStar (s0_n1452.eval x) (bn1.eval x) = (bn0.eval x) := rfl
theorem s0_p2752 (x : Nat → Bool) : badStar (s0_n1629.eval x) (bn3.eval x) = (bn0.eval x) := rfl
theorem s0_p2753 (x : Nat → Bool) : badStar (s0_n1630.eval x) (bn369.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1452.eval x) (s0_n1629.eval x) (bn1.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (s0_p2751 x) (s0_p2752 x)
theorem s0_p2754 (x : Nat → Bool) : badStar (s0_n1100.eval x) (bn5.eval x) = (bn0.eval x) := rfl
theorem s0_p2755 (x : Nat → Bool) : badStar (s0_n1631.eval x) (bn372.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1629.eval x) (s0_n1100.eval x) (bn3.eval x) (bn5.eval x) (bn0.eval x) (bn0.eval x) (s0_p2752 x) (s0_p2754 x)
theorem s0_p2756 (x : Nat → Bool) : badStar (s0_n1632.eval x) (bn817.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1630.eval x) (s0_n1631.eval x) (bn369.eval x) (bn372.eval x) (bn0.eval x) (bn0.eval x) (s0_p2753 x) (s0_p2755 x)
theorem s0_p2757 (x : Nat → Bool) : badStar (s0_n2078.eval x) (bn820.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2077.eval x) (s0_n1632.eval x) (bn819.eval x) (bn817.eval x) (bn0.eval x) (bn0.eval x) (s0_p2750 x) (s0_p2756 x)
theorem s0_p2758 (x : Nat → Bool) : badStar (s0_n2079.eval x) (bn848.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n2075.eval x) (s0_n2078.eval x) (bn836.eval x) (bn820.eval x) (bn0.eval x) (bn0.eval x) (s0_p2748 x) (s0_p2757 x)
theorem s0_p2759 (x : Nat → Bool) : badStar (s0_n2080.eval x) (bn849.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n1777.eval x) (s0_n2079.eval x) (bn820.eval x) (bn848.eval x) (bn0.eval x) (bn0.eval x) (s0_p2740 x) (s0_p2758 x)
theorem s0_p2760 (x : Nat → Bool) : badStar (s0_n2081.eval x) (bn850.eval x) = (bn0.eval x) := merge badStar true true false (x 5) (s0_n2072.eval x) (s0_n2080.eval x) (bn820.eval x) (bn849.eval x) (bn0.eval x) (bn0.eval x) (s0_p2741 x) (s0_p2759 x)
theorem s0_p2761 (x : Nat → Bool) : badStar (s0_n2082.eval x) (bn851.eval x) = (s0_n2212.eval x) := merge badStar true true true (x 6) (s0_n1761.eval x) (s0_n2081.eval x) (bn827.eval x) (bn850.eval x) (s0_n2211.eval x) (bn0.eval x) (s0_p2713 x) (s0_p2760 x)
theorem s0_p2762 (x : Nat → Bool) : badStar (s0_n2083.eval x) (bn852.eval x) = (s0_n2212.eval x) := merge badStar true true false (x 7) (s0_n2071.eval x) (s0_n2082.eval x) (bn847.eval x) (bn851.eval x) (s0_n2212.eval x) (s0_n2212.eval x) (s0_p2690 x) (s0_p2761 x)
theorem s0_p2763 (x : Nat → Bool) : badStar (s0_n2084.eval x) (bn853.eval x) = (s0_n2212.eval x) := merge badStar true true false (x 8) (s0_n2038.eval x) (s0_n2083.eval x) (bn841.eval x) (bn852.eval x) (s0_n2212.eval x) (s0_n2212.eval x) (s0_p2630 x) (s0_p2762 x)
def s0_n2215 : Tree Nat := .node 9 s0_n2207 s0_n2212
theorem s0_p2764 (x : Nat → Bool) : badStar (s0_n2085.eval x) (bn854.eval x) = (s0_n2215.eval x) := merge badStar true true true (x 9) (s0_n1944.eval x) (s0_n2084.eval x) (bn815.eval x) (bn853.eval x) (s0_n2207.eval x) (s0_n2212.eval x) (s0_p2433 x) (s0_p2763 x)
theorem s0_p2765 (x : Nat → Bool) : badStar (s0_n1881.eval x) (bn855.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1651.eval x) (bn0.eval x) (bn755.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p2095 x)
theorem s0_p2766 (x : Nat → Bool) : badStar (s0_n1884.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1104.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2120 x) (s0_p1402 x)
theorem s0_p2767 (x : Nat → Bool) : badStar (s0_n1885.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1884.eval x) (s0_n1554.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2766 x) (s0_p2100 x)
theorem s0_p2768 (x : Nat → Bool) : badStar (s0_n1886.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1883.eval x) (s0_n1885.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2320 x) (s0_p2767 x)
theorem s0_p2769 (x : Nat → Bool) : badStar (s0_n1888.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1127.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2097 x) (s0_p2106 x)
theorem s0_p2770 (x : Nat → Bool) : badStar (s0_n1889.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1888.eval x) (s0_n1558.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2769 x) (s0_p2109 x)
theorem s0_p2771 (x : Nat → Bool) : badStar (s0_n1890.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1887.eval x) (s0_n1889.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2324 x) (s0_p2770 x)
theorem s0_p2772 (x : Nat → Bool) : badStar (s0_n1891.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1886.eval x) (s0_n1890.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2768 x) (s0_p2771 x)
theorem s0_p2773 (x : Nat → Bool) : badStar (s0_n1892.eval x) (bn856.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1651.eval x) (s0_n1891.eval x) (bn755.eval x) (bn758.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2095 x) (s0_p2772 x)
theorem s0_p2774 (x : Nat → Bool) : badStar (s0_n1893.eval x) (bn857.eval x) = (s0_n2206.eval x) := merge badStar true true true (x 5) (s0_n1881.eval x) (s0_n1892.eval x) (bn855.eval x) (bn856.eval x) (s0_n2202.eval x) (s0_n2205.eval x) (s0_p2765 x) (s0_p2773 x)
theorem s0_p2775 (x : Nat → Bool) : badStar (s0_n2086.eval x) (bn856.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1693.eval x) (s0_n1845.eval x) (bn755.eval x) (bn758.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2118 x) (s0_p2163 x)
theorem s0_p2776 (x : Nat → Bool) : badStar (s0_n1897.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1896.eval x) (s0_n1479.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2333 x) (s0_p2144 x)
theorem s0_p2777 (x : Nat → Bool) : badStar (s0_n1899.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1898.eval x) (s0_n1484.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2336 x) (s0_p2152 x)
theorem s0_p2778 (x : Nat → Bool) : badStar (s0_n1900.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1897.eval x) (s0_n1899.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2776 x) (s0_p2777 x)
theorem s0_p2779 (x : Nat → Bool) : badStar (s0_n1901.eval x) (bn856.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1680.eval x) (s0_n1900.eval x) (bn755.eval x) (bn758.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2137 x) (s0_p2778 x)
theorem s0_p2780 (x : Nat → Bool) : badStar (s0_n2087.eval x) (bn856.eval x) = (s0_n2205.eval x) := merge badStar true false false (x 5) (s0_n2086.eval x) (s0_n1901.eval x) (bn856.eval x) (bn856.eval x) (s0_n2205.eval x) (s0_n2205.eval x) (s0_p2775 x) (s0_p2779 x)
theorem s0_p2781 (x : Nat → Bool) : badStar (s0_n2088.eval x) (bn858.eval x) = (s0_n2207.eval x) := merge badStar true true true (x 6) (s0_n1893.eval x) (s0_n2087.eval x) (bn857.eval x) (bn856.eval x) (s0_n2206.eval x) (s0_n2205.eval x) (s0_p2774 x) (s0_p2780 x)
theorem s0_p2782 (x : Nat → Bool) : badStar (s0_n1904.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1646.eval x) (s0_n1463.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1579 x) (s0_p1681 x)
theorem s0_p2783 (x : Nat → Bool) : badStar (s0_n1905.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1904.eval x) (s0_n1668.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2782 x) (s0_p2123 x)
theorem s0_p2784 (x : Nat → Bool) : badStar (s0_n1906.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1905.eval x) (s0_n1679.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2783 x) (s0_p2136 x)
theorem s0_p2785 (x : Nat → Bool) : badStar (s0_n1907.eval x) (bn855.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1906.eval x) (bn0.eval x) (bn755.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p2784 x)
theorem s0_p2786 (x : Nat → Bool) : badStar (s0_n2089.eval x) (bn856.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1906.eval x) (s0_n1900.eval x) (bn755.eval x) (bn758.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2784 x) (s0_p2778 x)
theorem s0_p2787 (x : Nat → Bool) : badStar (s0_n2090.eval x) (bn857.eval x) = (s0_n2206.eval x) := merge badStar true true true (x 5) (s0_n1907.eval x) (s0_n2089.eval x) (bn855.eval x) (bn856.eval x) (s0_n2202.eval x) (s0_n2205.eval x) (s0_p2785 x) (s0_p2786 x)
theorem s0_p2788 (x : Nat → Bool) : badStar (s0_n1502.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1492.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1820 x) (s0_p1825 x)
theorem s0_p2789 (x : Nat → Bool) : badStar (s0_n1797.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n1504.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2126 x) (s0_p2176 x)
theorem s0_p2790 (x : Nat → Bool) : badStar (s0_n1798.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1502.eval x) (s0_n1797.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2788 x) (s0_p2789 x)
theorem s0_p2791 (x : Nat → Bool) : badStar (s0_n1510.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1507.eval x) (s0_n1509.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2220 x) (s0_p2180 x)
theorem s0_p2792 (x : Nat → Bool) : badStar (s0_n1913.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1798.eval x) (s0_n1510.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2790 x) (s0_p2791 x)
theorem s0_p2793 (x : Nat → Bool) : badStar (s0_n1512.eval x) (bn364.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1104.eval x) (bn3.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p1749 x) (s0_p1741 x)
theorem s0_p2794 (x : Nat → Bool) : badStar (s0_n1513.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1155.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1750 x) (s0_p1455 x)
theorem s0_p2795 (x : Nat → Bool) : badStar (s0_n1514.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1512.eval x) (s0_n1513.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p2793 x) (s0_p2794 x)
theorem s0_p2796 (x : Nat → Bool) : badStar (s0_n1517.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1515.eval x) (s0_n1516.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2706 x) (s0_p2184 x)
theorem s0_p2797 (x : Nat → Bool) : badStar (s0_n1518.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1514.eval x) (s0_n1517.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2795 x) (s0_p2796 x)
theorem s0_p2798 (x : Nat → Bool) : badStar (s0_n1523.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1518.eval x) (s0_n1522.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2797 x) (s0_p2188 x)
theorem s0_p2799 (x : Nat → Bool) : badStar (s0_n1914.eval x) (bn856.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1913.eval x) (s0_n1523.eval x) (bn755.eval x) (bn758.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2792 x) (s0_p2798 x)
theorem s0_p2800 (x : Nat → Bool) : badStar (s0_n1105.eval x) (bn348.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1104.eval x) (bn0.eval x) (bn20.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1741 x)
theorem s0_p2801 (x : Nat → Bool) : badStar (s0_n1526.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1105.eval x) (s0_n1525.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2800 x) (s0_p1744 x)
theorem s0_p2802 (x : Nat → Bool) : badStar (s0_n1529.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1526.eval x) (s0_n1528.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2801 x) (s0_p2185 x)
theorem s0_p2803 (x : Nat → Bool) : badStar (s0_n1533.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1529.eval x) (s0_n1532.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2802 x) (s0_p2245 x)
theorem s0_p2804 (x : Nat → Bool) : badStar (s0_n2091.eval x) (bn856.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1533.eval x) (s0_n1725.eval x) (bn755.eval x) (bn758.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2803 x) (s0_p2210 x)
theorem s0_p2805 (x : Nat → Bool) : badStar (s0_n2092.eval x) (bn856.eval x) = (s0_n2205.eval x) := merge badStar true false false (x 5) (s0_n1914.eval x) (s0_n2091.eval x) (bn856.eval x) (bn856.eval x) (s0_n2205.eval x) (s0_n2205.eval x) (s0_p2799 x) (s0_p2804 x)
theorem s0_p2806 (x : Nat → Bool) : badStar (s0_n2093.eval x) (bn858.eval x) = (s0_n2207.eval x) := merge badStar true true true (x 6) (s0_n2090.eval x) (s0_n2092.eval x) (bn857.eval x) (bn856.eval x) (s0_n2206.eval x) (s0_n2205.eval x) (s0_p2787 x) (s0_p2805 x)
theorem s0_p2807 (x : Nat → Bool) : badStar (s0_n2094.eval x) (bn858.eval x) = (s0_n2207.eval x) := merge badStar true false false (x 7) (s0_n2088.eval x) (s0_n2093.eval x) (bn858.eval x) (bn858.eval x) (s0_n2207.eval x) (s0_n2207.eval x) (s0_p2781 x) (s0_p2806 x)
theorem s0_p2808 (x : Nat → Bool) : badStar (s0_n1921.eval x) (bn855.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1736.eval x) (bn0.eval x) (bn755.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p2219 x)
theorem s0_p2809 (x : Nat → Bool) : badStar (s0_n2095.eval x) (bn460.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1249.eval x) (s0_n1114.eval x) (bn143.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1613 x) (s0_p1359 x)
theorem s0_p2810 (x : Nat → Bool) : badStar (s0_n2096.eval x) (bn803.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1640.eval x) (s0_n2095.eval x) (bn348.eval x) (bn460.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1568 x) (s0_p2809 x)
theorem s0_p2811 (x : Nat → Bool) : badStar (s0_n2097.eval x) (bn859.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n2096.eval x) (s0_n1734.eval x) (bn803.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2810 x) (s0_p2217 x)
theorem s0_p2812 (x : Nat → Bool) : badStar (s0_n2098.eval x) (bn860.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1731.eval x) (s0_n2097.eval x) (bn755.eval x) (bn859.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2215 x) (s0_p2811 x)
theorem s0_p2813 (x : Nat → Bool) : badStar (s0_n1926.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1711.eval x) (s0_n1555.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p1720 x) (s0_p2222 x)
theorem s0_p2814 (x : Nat → Bool) : badStar (s0_n1928.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1927.eval x) (s0_n1559.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2387 x) (s0_p2225 x)
theorem s0_p2815 (x : Nat → Bool) : badStar (s0_n1929.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1926.eval x) (s0_n1928.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2813 x) (s0_p2814 x)
theorem s0_p2816 (x : Nat → Bool) : badStar (s0_n2099.eval x) (bn861.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n2098.eval x) (s0_n1929.eval x) (bn860.eval x) (bn758.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2812 x) (s0_p2815 x)
theorem s0_p2817 (x : Nat → Bool) : badStar (s0_n2100.eval x) (bn862.eval x) = (s0_n2206.eval x) := merge badStar true true true (x 5) (s0_n1921.eval x) (s0_n2099.eval x) (bn855.eval x) (bn861.eval x) (s0_n2202.eval x) (s0_n2205.eval x) (s0_p2808 x) (s0_p2816 x)
theorem s0_p2818 (x : Nat → Bool) : badStar (s0_n2101.eval x) (bn863.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1745.eval x) (s0_n1868.eval x) (bn755.eval x) (bn773.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2257 x) (s0_p2266 x)
theorem s0_p2819 (x : Nat → Bool) : badStar (s0_n1933.eval x) (bn856.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1749.eval x) (s0_n1582.eval x) (bn755.eval x) (bn758.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2241 x) (s0_p2271 x)
theorem s0_p2820 (x : Nat → Bool) : badStar (s0_n2102.eval x) (bn864.eval x) = (s0_n2205.eval x) := merge badStar true true false (x 5) (s0_n2101.eval x) (s0_n1933.eval x) (bn863.eval x) (bn856.eval x) (s0_n2205.eval x) (s0_n2205.eval x) (s0_p2818 x) (s0_p2819 x)
theorem s0_p2821 (x : Nat → Bool) : badStar (s0_n2103.eval x) (bn865.eval x) = (s0_n2207.eval x) := merge badStar true true true (x 6) (s0_n2100.eval x) (s0_n2102.eval x) (bn862.eval x) (bn864.eval x) (s0_n2206.eval x) (s0_n2205.eval x) (s0_p2817 x) (s0_p2820 x)
theorem s0_p2822 (x : Nat → Bool) : badStar (s0_n1564.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1515.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p1820 x) (s0_p1843 x)
theorem s0_p2823 (x : Nat → Bool) : badStar (s0_n1566.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1564.eval x) (s0_n1565.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2822 x) (s0_p2259 x)
theorem s0_p2824 (x : Nat → Bool) : badStar (s0_n1570.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1566.eval x) (s0_n1569.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2823 x) (s0_p2240 x)
theorem s0_p2825 (x : Nat → Bool) : badStar (s0_n1571.eval x) (bn855.eval x) = (s0_n2202.eval x) := merge badStar true true true (x 4) (s0_n1103.eval x) (s0_n1570.eval x) (bn0.eval x) (bn755.eval x) (s0_n2200.eval x) (s0_n2201.eval x) (s0_p1318 x) (s0_p2824 x)
theorem s0_p2826 (x : Nat → Bool) : badStar (s0_n2104.eval x) (bn776.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1580.eval x) (s0_n1857.eval x) (bn705.eval x) (bn765.eval x) (bn0.eval x) (bn0.eval x) (s0_p2267 x) (s0_p2250 x)
theorem s0_p2827 (x : Nat → Bool) : badStar (s0_n2105.eval x) (bn777.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n1522.eval x) (s0_n2104.eval x) (bn758.eval x) (bn776.eval x) (bn0.eval x) (bn0.eval x) (s0_p2188 x) (s0_p2826 x)
theorem s0_p2828 (x : Nat → Bool) : badStar (s0_n2106.eval x) (bn866.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1570.eval x) (s0_n2105.eval x) (bn755.eval x) (bn777.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2824 x) (s0_p2827 x)
theorem s0_p2829 (x : Nat → Bool) : badStar (s0_n2107.eval x) (bn867.eval x) = (s0_n2206.eval x) := merge badStar true true true (x 5) (s0_n1571.eval x) (s0_n2106.eval x) (bn855.eval x) (bn866.eval x) (s0_n2202.eval x) (s0_n2205.eval x) (s0_p2825 x) (s0_p2828 x)
theorem s0_p2830 (x : Nat → Bool) : badStar (s0_n1483.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1452.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1689 x) (s0_p1381 x)
theorem s0_p2831 (x : Nat → Bool) : badStar (s0_n1585.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1483.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2138 x) (s0_p2830 x)
theorem s0_p2832 (x : Nat → Bool) : badStar (s0_n1541.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1456.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2105 x) (s0_p2108 x)
theorem s0_p2833 (x : Nat → Bool) : badStar (s0_n1825.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1541.eval x) (s0_n1592.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2832 x) (s0_p2275 x)
theorem s0_p2834 (x : Nat → Bool) : badStar (s0_n1826.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1585.eval x) (s0_n1825.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2831 x) (s0_p2833 x)
theorem s0_p2835 (x : Nat → Bool) : badStar (s0_n1590.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1475.eval x) (s0_n1589.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2138 x) (s0_p1862 x)
theorem s0_p2836 (x : Nat → Bool) : badStar (s0_n1594.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1590.eval x) (s0_n1593.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2835 x) (s0_p2279 x)
theorem s0_p2837 (x : Nat → Bool) : badStar (s0_n1936.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1826.eval x) (s0_n1594.eval x) (bn755.eval x) (bn755.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2834 x) (s0_p2836 x)
theorem s0_p2838 (x : Nat → Bool) : badStar (s0_n1128.eval x) (bn364.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1127.eval x) (bn3.eval x) (bn20.eval x) (bn0.eval x) (bn0.eval x) (s0_p1749 x) (s0_p1884 x)
theorem s0_p2839 (x : Nat → Bool) : badStar (s0_n1596.eval x) (bn351.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1110.eval x) (bn20.eval x) (bn24.eval x) (bn0.eval x) (bn0.eval x) (s0_p1750 x) (s0_p1493 x)
theorem s0_p2840 (x : Nat → Bool) : badStar (s0_n1597.eval x) (bn705.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1128.eval x) (s0_n1596.eval x) (bn364.eval x) (bn351.eval x) (bn0.eval x) (bn0.eval x) (s0_p2838 x) (s0_p2839 x)
theorem s0_p2841 (x : Nat → Bool) : badStar (s0_n1598.eval x) (bn371.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1107.eval x) (bn3.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2169 x) (s0_p2150 x)
theorem s0_p2842 (x : Nat → Bool) : badStar (s0_n1600.eval x) (bn754.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1598.eval x) (s0_n1599.eval x) (bn371.eval x) (bn394.eval x) (bn0.eval x) (bn0.eval x) (s0_p2841 x) (s0_p2283 x)
theorem s0_p2843 (x : Nat → Bool) : badStar (s0_n1601.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1597.eval x) (s0_n1600.eval x) (bn705.eval x) (bn754.eval x) (bn0.eval x) (bn0.eval x) (s0_p2840 x) (s0_p2842 x)
theorem s0_p2844 (x : Nat → Bool) : badStar (s0_n1607.eval x) (bn758.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1601.eval x) (s0_n1606.eval x) (bn758.eval x) (bn758.eval x) (bn0.eval x) (bn0.eval x) (s0_p2843 x) (s0_p2293 x)
theorem s0_p2845 (x : Nat → Bool) : badStar (s0_n1937.eval x) (bn856.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n1936.eval x) (s0_n1607.eval x) (bn755.eval x) (bn758.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2837 x) (s0_p2844 x)
theorem s0_p2846 (x : Nat → Bool) : badStar (s0_n1609.eval x) (bn348.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1127.eval x) (bn0.eval x) (bn20.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1884 x)
theorem s0_p2847 (x : Nat → Bool) : badStar (s0_n1611.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1609.eval x) (s0_n1610.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2846 x) (s0_p1886 x)
theorem s0_p2848 (x : Nat → Bool) : badStar (s0_n1614.eval x) (bn755.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1611.eval x) (s0_n1613.eval x) (bn683.eval x) (bn754.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2847 x) (s0_p2284 x)
theorem s0_p2849 (x : Nat → Bool) : badStar (s0_n1615.eval x) (bn348.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1097.eval x) (bn0.eval x) (bn20.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p1890 x)
theorem s0_p2850 (x : Nat → Bool) : badStar (s0_n1616.eval x) (bn683.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1615.eval x) (s0_n1602.eval x) (bn348.eval x) (bn351.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2849 x) (s0_p1892 x)
theorem s0_p2851 (x : Nat → Bool) : badStar (s0_n2108.eval x) (bn766.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1616.eval x) (s0_n1871.eval x) (bn683.eval x) (bn765.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2850 x) (s0_p2288 x)
theorem s0_p2852 (x : Nat → Bool) : badStar (s0_n2109.eval x) (bn767.eval x) = (s0_n2201.eval x) := merge badStar true true false (x 3) (s0_n1614.eval x) (s0_n2108.eval x) (bn755.eval x) (bn766.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2848 x) (s0_p2851 x)
theorem s0_p2853 (x : Nat → Bool) : badStar (s0_n2110.eval x) (bn868.eval x) = (s0_n2205.eval x) := merge badStar true true true (x 4) (s0_n2109.eval x) (s0_n1782.eval x) (bn767.eval x) (bn758.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2852 x) (s0_p2310 x)
theorem s0_p2854 (x : Nat → Bool) : badStar (s0_n2111.eval x) (bn869.eval x) = (s0_n2205.eval x) := merge badStar true true false (x 5) (s0_n1937.eval x) (s0_n2110.eval x) (bn856.eval x) (bn868.eval x) (s0_n2205.eval x) (s0_n2205.eval x) (s0_p2845 x) (s0_p2853 x)
theorem s0_p2855 (x : Nat → Bool) : badStar (s0_n2112.eval x) (bn870.eval x) = (s0_n2207.eval x) := merge badStar true true true (x 6) (s0_n2107.eval x) (s0_n2111.eval x) (bn867.eval x) (bn869.eval x) (s0_n2206.eval x) (s0_n2205.eval x) (s0_p2829 x) (s0_p2854 x)
theorem s0_p2856 (x : Nat → Bool) : badStar (s0_n2113.eval x) (bn871.eval x) = (s0_n2207.eval x) := merge badStar true true false (x 7) (s0_n2103.eval x) (s0_n2112.eval x) (bn865.eval x) (bn870.eval x) (s0_n2207.eval x) (s0_n2207.eval x) (s0_p2821 x) (s0_p2855 x)
theorem s0_p2857 (x : Nat → Bool) : badStar (s0_n2114.eval x) (bn872.eval x) = (s0_n2207.eval x) := merge badStar true true false (x 8) (s0_n2094.eval x) (s0_n2113.eval x) (bn858.eval x) (bn871.eval x) (s0_n2207.eval x) (s0_n2207.eval x) (s0_p2807 x) (s0_p2856 x)
theorem s0_p2858 (x : Nat → Bool) : badStar (s0_n1150.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2859 (x : Nat → Bool) : badStar (s0_n1945.eval x) (bn403.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1150.eval x) (bn0.eval x) (bn9.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2858 x)
theorem s0_p2860 (x : Nat → Bool) : badStar (s0_n1446.eval x) (bn11.eval x) = (bn0.eval x) := rfl
theorem s0_p2861 (x : Nat → Bool) : badStar (s0_n1662.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1446.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2858 x) (s0_p2860 x)
theorem s0_p2862 (x : Nat → Bool) : badStar (s0_n2115.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1945.eval x) (s0_n1662.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2859 x) (s0_p2861 x)
theorem s0_p2863 (x : Nat → Bool) : badStar (s0_n1172.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2864 (x : Nat → Bool) : badStar (s0_n1948.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn9.eval x) (s0_n1172.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2437 x) (s0_p2863 x)
theorem s0_p2865 (x : Nat → Bool) : badStar (s0_n2116.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1126.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2863 x) (s0_p1392 x)
theorem s0_p2866 (x : Nat → Bool) : badStar (s0_n2117.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1948.eval x) (s0_n2116.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2864 x) (s0_p2865 x)
theorem s0_p2867 (x : Nat → Bool) : badStar (s0_n2118.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n2115.eval x) (s0_n2117.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2862 x) (s0_p2866 x)
theorem s0_p2868 (x : Nat → Bool) : badStar (bn1.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2869 (x : Nat → Bool) : badStar (s0_n1951.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn1.eval x) (s0_n1446.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2868 x) (s0_p2860 x)
theorem s0_p2870 (x : Nat → Bool) : badStar (s0_n1952.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1945.eval x) (s0_n1951.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2859 x) (s0_p2869 x)
theorem s0_p2871 (x : Nat → Bool) : badStar (s0_n1953.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn11.eval x) (s0_n1172.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2445 x) (s0_p2863 x)
theorem s0_p2872 (x : Nat → Bool) : badStar (s0_n1895.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1114.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2863 x) (s0_p2099 x)
theorem s0_p2873 (x : Nat → Bool) : badStar (s0_n1954.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1953.eval x) (s0_n1895.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2871 x) (s0_p2872 x)
theorem s0_p2874 (x : Nat → Bool) : badStar (s0_n1955.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1952.eval x) (s0_n1954.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2870 x) (s0_p2873 x)
theorem s0_p2875 (x : Nat → Bool) : badStar (s0_n2119.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n2118.eval x) (s0_n1955.eval x) (bn875.eval x) (bn875.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2867 x) (s0_p2874 x)
theorem s0_p2876 (x : Nat → Bool) : badStar (s0_n1126.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2877 (x : Nat → Bool) : badStar (s0_n1640.eval x) (bn403.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1126.eval x) (bn0.eval x) (bn9.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2876 x)
theorem s0_p2878 (x : Nat → Bool) : badStar (s0_n1442.eval x) (bn11.eval x) = (bn0.eval x) := rfl
theorem s0_p2879 (x : Nat → Bool) : badStar (s0_n1957.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1442.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2863 x) (s0_p2878 x)
theorem s0_p2880 (x : Nat → Bool) : badStar (s0_n1958.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1640.eval x) (s0_n1957.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2877 x) (s0_p2879 x)
theorem s0_p2881 (x : Nat → Bool) : badStar (s0_n1446.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2882 (x : Nat → Bool) : badStar (s0_n1951.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn1.eval x) (s0_n1446.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2453 x) (s0_p2881 x)
theorem s0_p2883 (x : Nat → Bool) : badStar (s0_n1447.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1104.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2881 x) (s0_p1402 x)
theorem s0_p2884 (x : Nat → Bool) : badStar (s0_n1959.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1951.eval x) (s0_n1447.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2882 x) (s0_p2883 x)
theorem s0_p2885 (x : Nat → Bool) : badStar (s0_n1960.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1958.eval x) (s0_n1959.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2880 x) (s0_p2884 x)
theorem s0_p2886 (x : Nat → Bool) : badStar (s0_n1646.eval x) (bn403.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1446.eval x) (bn0.eval x) (bn9.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2881 x)
theorem s0_p2887 (x : Nat → Bool) : badStar (s0_n1114.eval x) (bn11.eval x) = (bn0.eval x) := rfl
theorem s0_p2888 (x : Nat → Bool) : badStar (s0_n1508.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1114.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2876 x) (s0_p2887 x)
theorem s0_p2889 (x : Nat → Bool) : badStar (s0_n1647.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1646.eval x) (s0_n1508.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2886 x) (s0_p2888 x)
theorem s0_p2890 (x : Nat → Bool) : badStar (s0_n1124.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2891 (x : Nat → Bool) : badStar (s0_n1648.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1124.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2461 x) (s0_p2890 x)
theorem s0_p2892 (x : Nat → Bool) : badStar (s0_n1649.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1648.eval x) (s0_n1447.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2891 x) (s0_p2883 x)
theorem s0_p2893 (x : Nat → Bool) : badStar (s0_n1650.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1647.eval x) (s0_n1649.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2889 x) (s0_p2892 x)
theorem s0_p2894 (x : Nat → Bool) : badStar (s0_n1961.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1960.eval x) (s0_n1650.eval x) (bn875.eval x) (bn875.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2885 x) (s0_p2893 x)
theorem s0_p2895 (x : Nat → Bool) : badStar (s0_n2120.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 4) (s0_n2119.eval x) (s0_n1961.eval x) (bn875.eval x) (bn875.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2875 x) (s0_p2894 x)
theorem s0_p2896 (x : Nat → Bool) : badStar (s0_n1963.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn3.eval x) (s0_n1172.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2467 x) (s0_p2863 x)
theorem s0_p2897 (x : Nat → Bool) : badStar (s0_n1641.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1442.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2876 x) (s0_p2878 x)
theorem s0_p2898 (x : Nat → Bool) : badStar (s0_n1964.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1963.eval x) (s0_n1641.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2896 x) (s0_p2897 x)
theorem s0_p2899 (x : Nat → Bool) : badStar (s0_n1965.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1964.eval x) (s0_n1959.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p2898 x) (s0_p2884 x)
theorem s0_p2900 (x : Nat → Bool) : badStar (s0_n1095.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2901 (x : Nat → Bool) : badStar (s0_n1966.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn3.eval x) (s0_n1095.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2467 x) (s0_p2900 x)
theorem s0_p2902 (x : Nat → Bool) : badStar (s0_n1967.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1966.eval x) (s0_n1508.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2901 x) (s0_p2888 x)
theorem s0_p2903 (x : Nat → Bool) : badStar (s0_n1882.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn1.eval x) (s0_n1124.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2453 x) (s0_p2890 x)
theorem s0_p2904 (x : Nat → Bool) : badStar (s0_n1968.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1882.eval x) (s0_n1447.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2903 x) (s0_p2883 x)
theorem s0_p2905 (x : Nat → Bool) : badStar (s0_n1969.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1967.eval x) (s0_n1968.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p2902 x) (s0_p2904 x)
theorem s0_p2906 (x : Nat → Bool) : badStar (s0_n1970.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1965.eval x) (s0_n1969.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p2899 x) (s0_p2905 x)
theorem s0_p2907 (x : Nat → Bool) : badStar (s0_n1106.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2908 (x : Nat → Bool) : badStar (s0_n1097.eval x) (bn11.eval x) = (bn0.eval x) := rfl
theorem s0_p2909 (x : Nat → Bool) : badStar (s0_n1444.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1097.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2907 x) (s0_p2908 x)
theorem s0_p2910 (x : Nat → Bool) : badStar (s0_n1883.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1882.eval x) (s0_n1444.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2903 x) (s0_p2909 x)
theorem s0_p2911 (x : Nat → Bool) : badStar (s0_n1104.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2912 (x : Nat → Bool) : badStar (s0_n1884.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1104.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2482 x) (s0_p2911 x)
theorem s0_p2913 (x : Nat → Bool) : badStar (s0_n1114.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2914 (x : Nat → Bool) : badStar (s0_n1554.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1448.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2913 x) (s0_p1449 x)
theorem s0_p2915 (x : Nat → Bool) : badStar (s0_n1885.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1884.eval x) (s0_n1554.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2912 x) (s0_p2914 x)
theorem s0_p2916 (x : Nat → Bool) : badStar (s0_n1886.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1883.eval x) (s0_n1885.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p2910 x) (s0_p2915 x)
theorem s0_p2917 (x : Nat → Bool) : badStar (s0_n1971.eval x) (bn412.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn70.eval x) (s0_n1124.eval x) (bn70.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2478 x) (s0_p2890 x)
theorem s0_p2918 (x : Nat → Bool) : badStar (s0_n1452.eval x) (bn11.eval x) = (bn0.eval x) := rfl
theorem s0_p2919 (x : Nat → Bool) : badStar (s0_n1453.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1452.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2913 x) (s0_p2918 x)
theorem s0_p2920 (x : Nat → Bool) : badStar (s0_n2121.eval x) (bn878.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1971.eval x) (s0_n1453.eval x) (bn412.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2917 x) (s0_p2919 x)
theorem s0_p2921 (x : Nat → Bool) : badStar (s0_n1446.eval x) (bn413.eval x) = (bn0.eval x) := merge badStar false true false (x 0) (s0_n1446.eval x) (s0_n1446.eval x) (bn1.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (s0_p2491 x) (s0_p1572 x)
theorem s0_p2922 (x : Nat → Bool) : badStar (s0_n1456.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2923 (x : Nat → Bool) : badStar (s0_n1558.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1155.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2922 x) (s0_p2537 x)
theorem s0_p2924 (x : Nat → Bool) : badStar (s0_n2122.eval x) (bn879.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1446.eval x) (s0_n1558.eval x) (bn413.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2921 x) (s0_p2923 x)
theorem s0_p2925 (x : Nat → Bool) : badStar (s0_n2123.eval x) (bn880.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2121.eval x) (s0_n2122.eval x) (bn878.eval x) (bn879.eval x) (bn0.eval x) (bn0.eval x) (s0_p2920 x) (s0_p2924 x)
theorem s0_p2926 (x : Nat → Bool) : badStar (s0_n2124.eval x) (bn881.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n1886.eval x) (s0_n2123.eval x) (bn877.eval x) (bn880.eval x) (bn0.eval x) (bn0.eval x) (s0_p2916 x) (s0_p2925 x)
theorem s0_p2927 (x : Nat → Bool) : badStar (s0_n2125.eval x) (bn882.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n1970.eval x) (s0_n2124.eval x) (bn877.eval x) (bn881.eval x) (bn0.eval x) (bn0.eval x) (s0_p2906 x) (s0_p2926 x)
theorem s0_p2928 (x : Nat → Bool) : badStar (s0_n2126.eval x) (bn883.eval x) = (s0_n2211.eval x) := merge badStar true true true (x 5) (s0_n2120.eval x) (s0_n2125.eval x) (bn875.eval x) (bn882.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p2895 x) (s0_p2927 x)
theorem s0_p2929 (x : Nat → Bool) : badStar (s0_n1977.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn3.eval x) (s0_n1126.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2467 x) (s0_p2876 x)
theorem s0_p2930 (x : Nat → Bool) : badStar (s0_n1978.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1977.eval x) (s0_n1957.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2929 x) (s0_p2879 x)
theorem s0_p2931 (x : Nat → Bool) : badStar (s0_n1979.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1978.eval x) (s0_n1959.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p2930 x) (s0_p2884 x)
theorem s0_p2932 (x : Nat → Bool) : badStar (s0_n1660.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1442.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2900 x) (s0_p2878 x)
theorem s0_p2933 (x : Nat → Bool) : badStar (s0_n1980.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1977.eval x) (s0_n1660.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2929 x) (s0_p2932 x)
theorem s0_p2934 (x : Nat → Bool) : badStar (s0_n1662.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1446.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2506 x) (s0_p2881 x)
theorem s0_p2935 (x : Nat → Bool) : badStar (s0_n1663.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1662.eval x) (s0_n1447.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2934 x) (s0_p2883 x)
theorem s0_p2936 (x : Nat → Bool) : badStar (s0_n1981.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1980.eval x) (s0_n1663.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p2933 x) (s0_p2935 x)
theorem s0_p2937 (x : Nat → Bool) : badStar (s0_n1982.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1979.eval x) (s0_n1981.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p2931 x) (s0_p2936 x)
theorem s0_p2938 (x : Nat → Bool) : badStar (s0_n1983.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn9.eval x) (s0_n1106.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2437 x) (s0_p2907 x)
theorem s0_p2939 (x : Nat → Bool) : badStar (s0_n1448.eval x) (bn11.eval x) = (bn0.eval x) := rfl
theorem s0_p2940 (x : Nat → Bool) : badStar (s0_n1666.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1448.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2881 x) (s0_p2939 x)
theorem s0_p2941 (x : Nat → Bool) : badStar (s0_n1984.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1983.eval x) (s0_n1666.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2938 x) (s0_p2940 x)
theorem s0_p2942 (x : Nat → Bool) : badStar (s0_n1442.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2943 (x : Nat → Bool) : badStar (s0_n1660.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1442.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2482 x) (s0_p2942 x)
theorem s0_p2944 (x : Nat → Bool) : badStar (s0_n1466.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1448.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2942 x) (s0_p1449 x)
theorem s0_p2945 (x : Nat → Bool) : badStar (s0_n1668.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1660.eval x) (s0_n1466.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2943 x) (s0_p2944 x)
theorem s0_p2946 (x : Nat → Bool) : badStar (s0_n1985.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1984.eval x) (s0_n1668.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p2941 x) (s0_p2945 x)
theorem s0_p2947 (x : Nat → Bool) : badStar (s0_n1673.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1442.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2506 x) (s0_p2942 x)
theorem s0_p2948 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn11.eval x) = (bn0.eval x) := rfl
theorem s0_p2949 (x : Nat → Bool) : badStar (s0_n1455.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1127.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2907 x) (s0_p2948 x)
theorem s0_p2950 (x : Nat → Bool) : badStar (s0_n1702.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1673.eval x) (s0_n1455.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2947 x) (s0_p2949 x)
theorem s0_p2951 (x : Nat → Bool) : badStar (s0_n1470.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1114.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2491 x) (s0_p2913 x)
theorem s0_p2952 (x : Nat → Bool) : badStar (s0_n1471.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n1466.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2951 x) (s0_p2944 x)
theorem s0_p2953 (x : Nat → Bool) : badStar (s0_n1703.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1702.eval x) (s0_n1471.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p2950 x) (s0_p2952 x)
theorem s0_p2954 (x : Nat → Bool) : badStar (s0_n1986.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1985.eval x) (s0_n1703.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p2946 x) (s0_p2953 x)
theorem s0_p2955 (x : Nat → Bool) : badStar (s0_n1987.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n1982.eval x) (s0_n1986.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p2937 x) (s0_p2954 x)
theorem s0_p2956 (x : Nat → Bool) : badStar (s0_n1988.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn3.eval x) (s0_n1446.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2467 x) (s0_p2881 x)
theorem s0_p2957 (x : Nat → Bool) : badStar (s0_n2127.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1988.eval x) (s0_n1666.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2956 x) (s0_p2940 x)
theorem s0_p2958 (x : Nat → Bool) : badStar (s0_n2128.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1126.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2942 x) (s0_p1392 x)
theorem s0_p2959 (x : Nat → Bool) : badStar (s0_n2129.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1673.eval x) (s0_n2128.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2947 x) (s0_p2958 x)
theorem s0_p2960 (x : Nat → Bool) : badStar (s0_n2130.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2127.eval x) (s0_n2129.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p2957 x) (s0_p2959 x)
theorem s0_p2961 (x : Nat → Bool) : badStar (s0_n1992.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn9.eval x) (s0_n1124.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2437 x) (s0_p2890 x)
theorem s0_p2962 (x : Nat → Bool) : badStar (s0_n1993.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1992.eval x) (s0_n1455.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2961 x) (s0_p2949 x)
theorem s0_p2963 (x : Nat → Bool) : badStar (s0_n1677.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1114.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2482 x) (s0_p2913 x)
theorem s0_p2964 (x : Nat → Bool) : badStar (s0_n1678.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1677.eval x) (s0_n1466.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2963 x) (s0_p2944 x)
theorem s0_p2965 (x : Nat → Bool) : badStar (s0_n1994.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1993.eval x) (s0_n1678.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p2962 x) (s0_p2964 x)
theorem s0_p2966 (x : Nat → Bool) : badStar (s0_n2131.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n2130.eval x) (s0_n1994.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p2960 x) (s0_p2965 x)
theorem s0_p2967 (x : Nat → Bool) : badStar (s0_n1895.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1114.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2461 x) (s0_p2913 x)
theorem s0_p2968 (x : Nat → Bool) : badStar (s0_n1155.eval x) (bn11.eval x) = (bn0.eval x) := rfl
theorem s0_p2969 (x : Nat → Bool) : badStar (s0_n1476.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1155.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2911 x) (s0_p2968 x)
theorem s0_p2970 (x : Nat → Bool) : badStar (s0_n1896.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1895.eval x) (s0_n1476.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2967 x) (s0_p2969 x)
theorem s0_p2971 (x : Nat → Bool) : badStar (s0_n1097.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2972 (x : Nat → Bool) : badStar (s0_n1478.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1097.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2540 x) (s0_p2971 x)
theorem s0_p2973 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2974 (x : Nat → Bool) : badStar (s0_n1127.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar false true false (x 0) (s0_n1127.eval x) (s0_n1127.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2973 x) (s0_p2106 x)
theorem s0_p2975 (x : Nat → Bool) : badStar (s0_n1479.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1478.eval x) (s0_n1127.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2972 x) (s0_p2974 x)
theorem s0_p2976 (x : Nat → Bool) : badStar (s0_n1897.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1896.eval x) (s0_n1479.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p2970 x) (s0_p2975 x)
theorem s0_p2977 (x : Nat → Bool) : badStar (s0_n1110.eval x) (bn11.eval x) = (bn0.eval x) := rfl
theorem s0_p2978 (x : Nat → Bool) : badStar (s0_n1481.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1127.eval x) (s0_n1110.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2973 x) (s0_p2977 x)
theorem s0_p2979 (x : Nat → Bool) : badStar (s0_n1898.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1895.eval x) (s0_n1481.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2967 x) (s0_p2978 x)
theorem s0_p2980 (x : Nat → Bool) : badStar (s0_n1452.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2981 (x : Nat → Bool) : badStar (s0_n1483.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1452.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2548 x) (s0_p2980 x)
theorem s0_p2982 (x : Nat → Bool) : badStar (s0_n1107.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p2983 (x : Nat → Bool) : badStar (s0_n1107.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar false true false (x 0) (s0_n1107.eval x) (s0_n1107.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2982 x) (s0_p2150 x)
theorem s0_p2984 (x : Nat → Bool) : badStar (s0_n1484.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1483.eval x) (s0_n1107.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2981 x) (s0_p2983 x)
theorem s0_p2985 (x : Nat → Bool) : badStar (s0_n1899.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1898.eval x) (s0_n1484.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p2979 x) (s0_p2984 x)
theorem s0_p2986 (x : Nat → Bool) : badStar (s0_n1900.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1897.eval x) (s0_n1899.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p2976 x) (s0_p2985 x)
theorem s0_p2987 (x : Nat → Bool) : badStar (s0_n2132.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n2131.eval x) (s0_n1900.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p2966 x) (s0_p2986 x)
theorem s0_p2988 (x : Nat → Bool) : badStar (s0_n2133.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 5) (s0_n1987.eval x) (s0_n2132.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p2955 x) (s0_p2987 x)
theorem s0_p2989 (x : Nat → Bool) : badStar (s0_n2134.eval x) (bn884.eval x) = (s0_n2212.eval x) := merge badStar true true true (x 6) (s0_n2126.eval x) (s0_n2133.eval x) (bn883.eval x) (bn877.eval x) (s0_n2211.eval x) (bn0.eval x) (s0_p2928 x) (s0_p2988 x)
theorem s0_p2990 (x : Nat → Bool) : badStar (s0_n1999.eval x) (bn403.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1172.eval x) (bn0.eval x) (bn9.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2863 x)
theorem s0_p2991 (x : Nat → Bool) : badStar (s0_n2000.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1999.eval x) (s0_n1641.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2990 x) (s0_p2897 x)
theorem s0_p2992 (x : Nat → Bool) : badStar (s0_n2001.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n2000.eval x) (s0_n1959.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2991 x) (s0_p2884 x)
theorem s0_p2993 (x : Nat → Bool) : badStar (s0_n2002.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1999.eval x) (s0_n1660.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2990 x) (s0_p2932 x)
theorem s0_p2994 (x : Nat → Bool) : badStar (s0_n2003.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn9.eval x) (s0_n1446.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2437 x) (s0_p2881 x)
theorem s0_p2995 (x : Nat → Bool) : badStar (s0_n2004.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n2003.eval x) (s0_n1447.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2994 x) (s0_p2883 x)
theorem s0_p2996 (x : Nat → Bool) : badStar (s0_n2005.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n2002.eval x) (s0_n2004.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2993 x) (s0_p2995 x)
theorem s0_p2997 (x : Nat → Bool) : badStar (s0_n2006.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n2001.eval x) (s0_n2005.eval x) (bn875.eval x) (bn875.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2992 x) (s0_p2996 x)
theorem s0_p2998 (x : Nat → Bool) : badStar (s0_n1672.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1646.eval x) (s0_n1666.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2886 x) (s0_p2940 x)
theorem s0_p2999 (x : Nat → Bool) : badStar (s0_n2135.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1672.eval x) (s0_n2129.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p2998 x) (s0_p2959 x)
theorem s0_p3000 (x : Nat → Bool) : badStar (s0_n1125.eval x) (bn403.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1124.eval x) (bn0.eval x) (bn9.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2890 x)
theorem s0_p3001 (x : Nat → Bool) : badStar (s0_n1676.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1125.eval x) (s0_n1455.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p3000 x) (s0_p2949 x)
theorem s0_p3002 (x : Nat → Bool) : badStar (s0_n1679.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1676.eval x) (s0_n1678.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p3001 x) (s0_p2964 x)
theorem s0_p3003 (x : Nat → Bool) : badStar (s0_n2136.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n2135.eval x) (s0_n1679.eval x) (bn875.eval x) (bn875.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2999 x) (s0_p3002 x)
theorem s0_p3004 (x : Nat → Bool) : badStar (s0_n2137.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 4) (s0_n2006.eval x) (s0_n2136.eval x) (bn875.eval x) (bn875.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p2997 x) (s0_p3003 x)
theorem s0_p3005 (x : Nat → Bool) : badStar (s0_n1463.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1448.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2907 x) (s0_p2939 x)
theorem s0_p3006 (x : Nat → Bool) : badStar (s0_n2011.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n2003.eval x) (s0_n1463.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2994 x) (s0_p3005 x)
theorem s0_p3007 (x : Nat → Bool) : badStar (s0_n2012.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2011.eval x) (s0_n1668.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3006 x) (s0_p2945 x)
theorem s0_p3008 (x : Nat → Bool) : badStar (s0_n2013.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n2012.eval x) (s0_n1994.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3007 x) (s0_p2965 x)
theorem s0_p3009 (x : Nat → Bool) : badStar (s0_n2014.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n2013.eval x) (s0_n1900.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3008 x) (s0_p2986 x)
theorem s0_p3010 (x : Nat → Bool) : badStar (s0_n2138.eval x) (bn885.eval x) = (s0_n2211.eval x) := merge badStar true true true (x 5) (s0_n2137.eval x) (s0_n2014.eval x) (bn875.eval x) (bn877.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p3004 x) (s0_p3009 x)
theorem s0_p3011 (x : Nat → Bool) : badStar (s0_n1707.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn1.eval x) (s0_n1106.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2453 x) (s0_p2907 x)
theorem s0_p3012 (x : Nat → Bool) : badStar (s0_n1478.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1097.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2890 x) (s0_p2908 x)
theorem s0_p3013 (x : Nat → Bool) : badStar (s0_n1708.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1707.eval x) (s0_n1478.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p3011 x) (s0_p3012 x)
theorem s0_p3014 (x : Nat → Bool) : badStar (s0_n1504.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1448.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2911 x) (s0_p1449 x)
theorem s0_p3015 (x : Nat → Bool) : badStar (s0_n1709.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1677.eval x) (s0_n1504.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2963 x) (s0_p3014 x)
theorem s0_p3016 (x : Nat → Bool) : badStar (s0_n1710.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1708.eval x) (s0_n1709.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3013 x) (s0_p3015 x)
theorem s0_p3017 (x : Nat → Bool) : badStar (s0_n1711.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1707.eval x) (s0_n1444.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p3011 x) (s0_p2909 x)
theorem s0_p3018 (x : Nat → Bool) : badStar (s0_n1508.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1114.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2587 x) (s0_p2913 x)
theorem s0_p3019 (x : Nat → Bool) : badStar (s0_n1509.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1508.eval x) (s0_n1504.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3018 x) (s0_p3014 x)
theorem s0_p3020 (x : Nat → Bool) : badStar (s0_n1712.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1711.eval x) (s0_n1509.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3017 x) (s0_p3019 x)
theorem s0_p3021 (x : Nat → Bool) : badStar (s0_n1713.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1710.eval x) (s0_n1712.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3016 x) (s0_p3020 x)
theorem s0_p3022 (x : Nat → Bool) : badStar (s0_n1714.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1104.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2461 x) (s0_p2911 x)
theorem s0_p3023 (x : Nat → Bool) : badStar (s0_n1525.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1155.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2913 x) (s0_p2968 x)
theorem s0_p3024 (x : Nat → Bool) : badStar (s0_n1715.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1714.eval x) (s0_n1525.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p3022 x) (s0_p3023 x)
theorem s0_p3025 (x : Nat → Bool) : badStar (s0_n1527.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1127.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2540 x) (s0_p2973 x)
theorem s0_p3026 (x : Nat → Bool) : badStar (s0_n1516.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1127.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2971 x) (s0_p2106 x)
theorem s0_p3027 (x : Nat → Bool) : badStar (s0_n1528.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1527.eval x) (s0_n1516.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3025 x) (s0_p3026 x)
theorem s0_p3028 (x : Nat → Bool) : badStar (s0_n1721.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1715.eval x) (s0_n1528.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3024 x) (s0_p3027 x)
theorem s0_p3029 (x : Nat → Bool) : badStar (s0_n1448.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p3030 (x : Nat → Bool) : badStar (s0_n1490.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1448.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2587 x) (s0_p3029 x)
theorem s0_p3031 (x : Nat → Bool) : badStar (s0_n1107.eval x) (bn11.eval x) = (bn0.eval x) := rfl
theorem s0_p3032 (x : Nat → Bool) : badStar (s0_n1519.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1107.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p3029 x) (s0_p3031 x)
theorem s0_p3033 (x : Nat → Bool) : badStar (s0_n1520.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1519.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p3030 x) (s0_p3032 x)
theorem s0_p3034 (x : Nat → Bool) : badStar (s0_n1492.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1097.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2548 x) (s0_p2971 x)
theorem s0_p3035 (x : Nat → Bool) : badStar (s0_n1521.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1492.eval x) (s0_n1516.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3034 x) (s0_p3026 x)
theorem s0_p3036 (x : Nat → Bool) : badStar (s0_n1522.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1520.eval x) (s0_n1521.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3033 x) (s0_p3035 x)
theorem s0_p3037 (x : Nat → Bool) : badStar (s0_n1722.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1721.eval x) (s0_n1522.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3028 x) (s0_p3036 x)
theorem s0_p3038 (x : Nat → Bool) : badStar (s0_n1848.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n1713.eval x) (s0_n1722.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3021 x) (s0_p3037 x)
theorem s0_p3039 (x : Nat → Bool) : badStar (s0_n1541.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1456.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2614 x) (s0_p2922 x)
theorem s0_p3040 (x : Nat → Bool) : badStar (s0_n1535.eval x) (bn11.eval x) = (bn0.eval x) := rfl
theorem s0_p3041 (x : Nat → Bool) : badStar (s0_n1536.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1535.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2922 x) (s0_p3040 x)
theorem s0_p3042 (x : Nat → Bool) : badStar (s0_n1723.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1541.eval x) (s0_n1536.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p3039 x) (s0_p3041 x)
theorem s0_p3043 (x : Nat → Bool) : badStar (s0_n1519.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1107.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2609 x) (s0_p2982 x)
theorem s0_p3044 (x : Nat → Bool) : badStar (s0_n2139.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1107.eval x) (s0_n1126.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2982 x) (s0_p1392 x)
theorem s0_p3045 (x : Nat → Bool) : badStar (s0_n2140.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1519.eval x) (s0_n2139.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3043 x) (s0_p3044 x)
theorem s0_p3046 (x : Nat → Bool) : badStar (s0_n2141.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1723.eval x) (s0_n2140.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3042 x) (s0_p3045 x)
theorem s0_p3047 (x : Nat → Bool) : badStar (s0_n1155.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p3048 (x : Nat → Bool) : badStar (s0_n1100.eval x) (bn11.eval x) = (bn0.eval x) := rfl
theorem s0_p3049 (x : Nat → Bool) : badStar (s0_n1542.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1155.eval x) (s0_n1100.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p3047 x) (s0_p3048 x)
theorem s0_p3050 (x : Nat → Bool) : badStar (s0_n1543.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1541.eval x) (s0_n1542.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p3039 x) (s0_p3049 x)
theorem s0_p3051 (x : Nat → Bool) : badStar (s0_n2142.eval x) (bn566.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1153.eval x) (bn1.eval x) (bn48.eval x) (bn0.eval x) (bn0.eval x) (s0_p2619 x) (s0_p1328 x)
theorem s0_p3052 (x : Nat → Bool) : badStar (s0_n1545.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p3053 (x : Nat → Bool) : badStar (s0_n1546.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1545.eval x) (s0_n1110.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p3052 x) (s0_p2248 x)
theorem s0_p3054 (x : Nat → Bool) : badStar (s0_n2143.eval x) (bn886.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n2142.eval x) (s0_n1546.eval x) (bn566.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3051 x) (s0_p3053 x)
theorem s0_p3055 (x : Nat → Bool) : badStar (s0_n2144.eval x) (bn887.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1543.eval x) (s0_n2143.eval x) (bn876.eval x) (bn886.eval x) (bn0.eval x) (bn0.eval x) (s0_p3050 x) (s0_p3054 x)
theorem s0_p3056 (x : Nat → Bool) : badStar (s0_n2145.eval x) (bn888.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n2141.eval x) (s0_n2144.eval x) (bn877.eval x) (bn887.eval x) (bn0.eval x) (bn0.eval x) (s0_p3046 x) (s0_p3055 x)
theorem s0_p3057 (x : Nat → Bool) : badStar (s0_n2146.eval x) (bn889.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n1722.eval x) (s0_n2145.eval x) (bn877.eval x) (bn888.eval x) (bn0.eval x) (bn0.eval x) (s0_p3037 x) (s0_p3056 x)
theorem s0_p3058 (x : Nat → Bool) : badStar (s0_n2147.eval x) (bn890.eval x) = (bn0.eval x) := merge badStar true true false (x 5) (s0_n1848.eval x) (s0_n2146.eval x) (bn877.eval x) (bn889.eval x) (bn0.eval x) (bn0.eval x) (s0_p3038 x) (s0_p3057 x)
theorem s0_p3059 (x : Nat → Bool) : badStar (s0_n2148.eval x) (bn891.eval x) = (s0_n2212.eval x) := merge badStar true true true (x 6) (s0_n2138.eval x) (s0_n2147.eval x) (bn885.eval x) (bn890.eval x) (s0_n2211.eval x) (bn0.eval x) (s0_p3010 x) (s0_p3058 x)
theorem s0_p3060 (x : Nat → Bool) : badStar (s0_n2149.eval x) (bn892.eval x) = (s0_n2212.eval x) := merge badStar true true false (x 7) (s0_n2134.eval x) (s0_n2148.eval x) (bn884.eval x) (bn891.eval x) (s0_n2212.eval x) (s0_n2212.eval x) (s0_p2989 x) (s0_p3059 x)
theorem s0_p3061 (x : Nat → Bool) : badStar (bn2.eval x) (bn403.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (bn1.eval x) (bn0.eval x) (bn9.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2868 x)
theorem s0_p3062 (x : Nat → Bool) : badStar (s0_n2039.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (bn2.eval x) (s0_n1662.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p3061 x) (s0_p2861 x)
theorem s0_p3063 (x : Nat → Bool) : badStar (s0_n2040.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n2039.eval x) (s0_n1954.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p3062 x) (s0_p2873 x)
theorem s0_p3064 (x : Nat → Bool) : badStar (s0_n2150.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (bn2.eval x) (s0_n1951.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p3061 x) (s0_p2869 x)
theorem s0_p3065 (x : Nat → Bool) : badStar (s0_n2151.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1963.eval x) (s0_n2116.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2896 x) (s0_p2865 x)
theorem s0_p3066 (x : Nat → Bool) : badStar (s0_n2152.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n2150.eval x) (s0_n2151.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p3064 x) (s0_p3065 x)
theorem s0_p3067 (x : Nat → Bool) : badStar (s0_n2153.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n2040.eval x) (s0_n2152.eval x) (bn875.eval x) (bn875.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p3063 x) (s0_p3066 x)
theorem s0_p3068 (x : Nat → Bool) : badStar (s0_n1096.eval x) (bn403.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1095.eval x) (bn0.eval x) (bn9.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2900 x)
theorem s0_p3069 (x : Nat → Bool) : badStar (s0_n2046.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1096.eval x) (s0_n1957.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p3068 x) (s0_p2879 x)
theorem s0_p3070 (x : Nat → Bool) : badStar (s0_n2047.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n2046.eval x) (s0_n2004.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p3069 x) (s0_p2995 x)
theorem s0_p3071 (x : Nat → Bool) : badStar (s0_n1732.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1640.eval x) (s0_n1508.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2877 x) (s0_p2888 x)
theorem s0_p3072 (x : Nat → Bool) : badStar (s0_n1733.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1124.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2506 x) (s0_p2890 x)
theorem s0_p3073 (x : Nat → Bool) : badStar (s0_n1734.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1733.eval x) (s0_n1447.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3072 x) (s0_p2883 x)
theorem s0_p3074 (x : Nat → Bool) : badStar (s0_n1735.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1732.eval x) (s0_n1734.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p3071 x) (s0_p3073 x)
theorem s0_p3075 (x : Nat → Bool) : badStar (s0_n2048.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n2047.eval x) (s0_n1735.eval x) (bn875.eval x) (bn875.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p3070 x) (s0_p3074 x)
theorem s0_p3076 (x : Nat → Bool) : badStar (s0_n2154.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 4) (s0_n2153.eval x) (s0_n2048.eval x) (bn875.eval x) (bn875.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p3067 x) (s0_p3075 x)
theorem s0_p3077 (x : Nat → Bool) : badStar (s0_n2050.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1966.eval x) (s0_n1641.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2901 x) (s0_p2897 x)
theorem s0_p3078 (x : Nat → Bool) : badStar (s0_n2051.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2050.eval x) (s0_n1663.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3077 x) (s0_p2935 x)
theorem s0_p3079 (x : Nat → Bool) : badStar (s0_n2052.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1977.eval x) (s0_n1508.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2929 x) (s0_p2888 x)
theorem s0_p3080 (x : Nat → Bool) : badStar (s0_n2053.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2052.eval x) (s0_n1734.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3079 x) (s0_p3073 x)
theorem s0_p3081 (x : Nat → Bool) : badStar (s0_n2054.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n2051.eval x) (s0_n2053.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3078 x) (s0_p3080 x)
theorem s0_p3082 (x : Nat → Bool) : badStar (s0_n1512.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1104.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2587 x) (s0_p2911 x)
theorem s0_p3083 (x : Nat → Bool) : badStar (s0_n1555.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1512.eval x) (s0_n1554.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3082 x) (s0_p2914 x)
theorem s0_p3084 (x : Nat → Bool) : badStar (s0_n1926.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1711.eval x) (s0_n1555.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3017 x) (s0_p3083 x)
theorem s0_p3085 (x : Nat → Bool) : badStar (s0_n2155.eval x) (bn486.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1249.eval x) (s0_n1452.eval x) (bn143.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p1613 x) (s0_p2918 x)
theorem s0_p3086 (x : Nat → Bool) : badStar (s0_n2156.eval x) (bn893.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1707.eval x) (s0_n2155.eval x) (bn404.eval x) (bn486.eval x) (bn0.eval x) (bn0.eval x) (s0_p3011 x) (s0_p3085 x)
theorem s0_p3087 (x : Nat → Bool) : badStar (s0_n1559.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1527.eval x) (s0_n1558.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3025 x) (s0_p2923 x)
theorem s0_p3088 (x : Nat → Bool) : badStar (s0_n2157.eval x) (bn894.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2156.eval x) (s0_n1559.eval x) (bn893.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3086 x) (s0_p3087 x)
theorem s0_p3089 (x : Nat → Bool) : badStar (s0_n2158.eval x) (bn895.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n1926.eval x) (s0_n2157.eval x) (bn877.eval x) (bn894.eval x) (bn0.eval x) (bn0.eval x) (s0_p3084 x) (s0_p3088 x)
theorem s0_p3090 (x : Nat → Bool) : badStar (s0_n2159.eval x) (bn896.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n2054.eval x) (s0_n2158.eval x) (bn877.eval x) (bn895.eval x) (bn0.eval x) (bn0.eval x) (s0_p3081 x) (s0_p3089 x)
theorem s0_p3091 (x : Nat → Bool) : badStar (s0_n2160.eval x) (bn897.eval x) = (s0_n2211.eval x) := merge badStar true true true (x 5) (s0_n2154.eval x) (s0_n2159.eval x) (bn875.eval x) (bn896.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p3076 x) (s0_p3090 x)
theorem s0_p3092 (x : Nat → Bool) : badStar (s0_n1677.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1095.eval x) (s0_n1114.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2900 x) (s0_p2887 x)
theorem s0_p3093 (x : Nat → Bool) : badStar (s0_n2060.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1977.eval x) (s0_n1677.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2929 x) (s0_p3092 x)
theorem s0_p3094 (x : Nat → Bool) : badStar (s0_n1740.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1104.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2890 x) (s0_p1402 x)
theorem s0_p3095 (x : Nat → Bool) : badStar (s0_n2061.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1951.eval x) (s0_n1740.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2882 x) (s0_p3094 x)
theorem s0_p3096 (x : Nat → Bool) : badStar (s0_n2062.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2060.eval x) (s0_n2061.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3093 x) (s0_p3095 x)
theorem s0_p3097 (x : Nat → Bool) : badStar (s0_n1743.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1662.eval x) (s0_n1740.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2934 x) (s0_p3094 x)
theorem s0_p3098 (x : Nat → Bool) : badStar (s0_n2063.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2052.eval x) (s0_n1743.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3079 x) (s0_p3097 x)
theorem s0_p3099 (x : Nat → Bool) : badStar (s0_n2064.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n2062.eval x) (s0_n2063.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3096 x) (s0_p3098 x)
theorem s0_p3100 (x : Nat → Bool) : badStar (s0_n1527.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1127.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2890 x) (s0_p2948 x)
theorem s0_p3101 (x : Nat → Bool) : badStar (s0_n2065.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1983.eval x) (s0_n1527.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2938 x) (s0_p3100 x)
theorem s0_p3102 (x : Nat → Bool) : badStar (s0_n1747.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1660.eval x) (s0_n1554.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2943 x) (s0_p2914 x)
theorem s0_p3103 (x : Nat → Bool) : badStar (s0_n2066.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2065.eval x) (s0_n1747.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3101 x) (s0_p3102 x)
theorem s0_p3104 (x : Nat → Bool) : badStar (s0_n1492.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1097.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2942 x) (s0_p2908 x)
theorem s0_p3105 (x : Nat → Bool) : badStar (s0_n1757.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1673.eval x) (s0_n1492.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2947 x) (s0_p3104 x)
theorem s0_p3106 (x : Nat → Bool) : badStar (s0_n1568.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n1554.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2951 x) (s0_p2914 x)
theorem s0_p3107 (x : Nat → Bool) : badStar (s0_n1758.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1757.eval x) (s0_n1568.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3105 x) (s0_p3106 x)
theorem s0_p3108 (x : Nat → Bool) : badStar (s0_n2067.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n2066.eval x) (s0_n1758.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3103 x) (s0_p3107 x)
theorem s0_p3109 (x : Nat → Bool) : badStar (s0_n2068.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n2064.eval x) (s0_n2067.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3099 x) (s0_p3108 x)
theorem s0_p3110 (x : Nat → Bool) : badStar (s0_n2161.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1126.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2913 x) (s0_p1392 x)
theorem s0_p3111 (x : Nat → Bool) : badStar (s0_n2162.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1470.eval x) (s0_n2161.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p2951 x) (s0_p3110 x)
theorem s0_p3112 (x : Nat → Bool) : badStar (s0_n2163.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1757.eval x) (s0_n2162.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3105 x) (s0_p3111 x)
theorem s0_p3113 (x : Nat → Bool) : badStar (s0_n2164.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n2066.eval x) (s0_n2163.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3103 x) (s0_p3112 x)
theorem s0_p3114 (x : Nat → Bool) : badStar (s0_n1115.eval x) (bn11.eval x) = (bn0.eval x) := rfl
theorem s0_p3115 (x : Nat → Bool) : badStar (s0_n1544.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1115.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2971 x) (s0_p3114 x)
theorem s0_p3116 (x : Nat → Bool) : badStar (s0_n1580.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1490.eval x) (s0_n1544.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p3030 x) (s0_p3115 x)
theorem s0_p3117 (x : Nat → Bool) : badStar (s0_n1496.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1452.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2681 x) (s0_p2980 x)
theorem s0_p3118 (x : Nat → Bool) : badStar (s0_n1110.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p3119 (x : Nat → Bool) : badStar (s0_n1573.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1110.eval x) (s0_n1107.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p3118 x) (s0_p2150 x)
theorem s0_p3120 (x : Nat → Bool) : badStar (s0_n1574.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1496.eval x) (s0_n1573.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3117 x) (s0_p3119 x)
theorem s0_p3121 (x : Nat → Bool) : badStar (s0_n1581.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1580.eval x) (s0_n1574.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3116 x) (s0_p3120 x)
theorem s0_p3122 (x : Nat → Bool) : badStar (s0_n1582.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1522.eval x) (s0_n1581.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3036 x) (s0_p3121 x)
theorem s0_p3123 (x : Nat → Bool) : badStar (s0_n2165.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n2164.eval x) (s0_n1582.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3113 x) (s0_p3122 x)
theorem s0_p3124 (x : Nat → Bool) : badStar (s0_n2166.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 5) (s0_n2068.eval x) (s0_n2165.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3109 x) (s0_p3123 x)
theorem s0_p3125 (x : Nat → Bool) : badStar (s0_n2167.eval x) (bn898.eval x) = (s0_n2212.eval x) := merge badStar true true true (x 6) (s0_n2160.eval x) (s0_n2166.eval x) (bn897.eval x) (bn877.eval x) (s0_n2211.eval x) (bn0.eval x) (s0_p3091 x) (s0_p3124 x)
theorem s0_p3126 (x : Nat → Bool) : badStar (s0_n1470.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1114.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2881 x) (s0_p2887 x)
theorem s0_p3127 (x : Nat → Bool) : badStar (s0_n1739.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1640.eval x) (s0_n1470.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p2877 x) (s0_p3126 x)
theorem s0_p3128 (x : Nat → Bool) : badStar (s0_n1643.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1446.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2461 x) (s0_p2881 x)
theorem s0_p3129 (x : Nat → Bool) : badStar (s0_n1741.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1643.eval x) (s0_n1740.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3128 x) (s0_p3094 x)
theorem s0_p3130 (x : Nat → Bool) : badStar (s0_n1742.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1739.eval x) (s0_n1741.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p3127 x) (s0_p3129 x)
theorem s0_p3131 (x : Nat → Bool) : badStar (s0_n1744.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1732.eval x) (s0_n1743.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p3071 x) (s0_p3097 x)
theorem s0_p3132 (x : Nat → Bool) : badStar (s0_n1745.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1742.eval x) (s0_n1744.eval x) (bn875.eval x) (bn875.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p3130 x) (s0_p3131 x)
theorem s0_p3133 (x : Nat → Bool) : badStar (s0_n1133.eval x) (bn403.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1106.eval x) (bn0.eval x) (bn9.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2907 x)
theorem s0_p3134 (x : Nat → Bool) : badStar (s0_n1746.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1133.eval x) (s0_n1527.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p3133 x) (s0_p3100 x)
theorem s0_p3135 (x : Nat → Bool) : badStar (s0_n1748.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1746.eval x) (s0_n1747.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p3134 x) (s0_p3102 x)
theorem s0_p3136 (x : Nat → Bool) : badStar (s0_n1443.eval x) (bn403.eval x) = (s0_n2197.eval x) := merge badStar true true true (x 0) (bn0.eval x) (s0_n1442.eval x) (bn0.eval x) (bn9.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_p1309 x) (s0_p2942 x)
theorem s0_p3137 (x : Nat → Bool) : badStar (s0_n1567.eval x) (bn873.eval x) = (s0_n2199.eval x) := merge badStar true true true (x 1) (s0_n1443.eval x) (s0_n1492.eval x) (bn403.eval x) (bn406.eval x) (s0_n2197.eval x) (bn0.eval x) (s0_p3136 x) (s0_p3104 x)
theorem s0_p3138 (x : Nat → Bool) : badStar (s0_n2168.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true true true (x 2) (s0_n1567.eval x) (s0_n2162.eval x) (bn873.eval x) (bn874.eval x) (s0_n2199.eval x) (bn0.eval x) (s0_p3137 x) (s0_p3111 x)
theorem s0_p3139 (x : Nat → Bool) : badStar (s0_n2169.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 3) (s0_n1748.eval x) (s0_n2168.eval x) (bn875.eval x) (bn875.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p3135 x) (s0_p3138 x)
theorem s0_p3140 (x : Nat → Bool) : badStar (s0_n2170.eval x) (bn875.eval x) = (s0_n2201.eval x) := merge badStar true false false (x 4) (s0_n1745.eval x) (s0_n2169.eval x) (bn875.eval x) (bn875.eval x) (s0_n2201.eval x) (s0_n2201.eval x) (s0_p3132 x) (s0_p3139 x)
theorem s0_p3141 (x : Nat → Bool) : badStar (s0_n1754.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1150.eval x) (s0_n1106.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2506 x) (s0_p2907 x)
theorem s0_p3142 (x : Nat → Bool) : badStar (s0_n1515.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1127.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2942 x) (s0_p2948 x)
theorem s0_p3143 (x : Nat → Bool) : badStar (s0_n1755.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1754.eval x) (s0_n1515.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p3141 x) (s0_p3142 x)
theorem s0_p3144 (x : Nat → Bool) : badStar (s0_n1465.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1442.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2491 x) (s0_p2942 x)
theorem s0_p3145 (x : Nat → Bool) : badStar (s0_n1565.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1465.eval x) (s0_n1554.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3144 x) (s0_p2914 x)
theorem s0_p3146 (x : Nat → Bool) : badStar (s0_n1756.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1755.eval x) (s0_n1565.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3143 x) (s0_p3145 x)
theorem s0_p3147 (x : Nat → Bool) : badStar (s0_n1759.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1756.eval x) (s0_n1758.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3146 x) (s0_p3107 x)
theorem s0_p3148 (x : Nat → Bool) : badStar (s0_n1760.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 4) (s0_n1759.eval x) (s0_n1582.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3147 x) (s0_p3122 x)
theorem s0_p3149 (x : Nat → Bool) : badStar (s0_n2171.eval x) (bn885.eval x) = (s0_n2211.eval x) := merge badStar true true true (x 5) (s0_n2170.eval x) (s0_n1760.eval x) (bn875.eval x) (bn877.eval x) (s0_n2201.eval x) (bn0.eval x) (s0_p3140 x) (s0_p3148 x)
theorem s0_p3150 (x : Nat → Bool) : badStar (s0_n2172.eval x) (bn412.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (bn70.eval x) (s0_n1114.eval x) (bn70.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2478 x) (s0_p2913 x)
theorem s0_p3151 (x : Nat → Bool) : badStar (s0_n1762.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1452.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2890 x) (s0_p2918 x)
theorem s0_p3152 (x : Nat → Bool) : badStar (s0_n2173.eval x) (bn878.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n2172.eval x) (s0_n1762.eval x) (bn412.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p3150 x) (s0_p3151 x)
theorem s0_p3153 (x : Nat → Bool) : badStar (s0_n1764.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1456.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2491 x) (s0_p2922 x)
theorem s0_p3154 (x : Nat → Bool) : badStar (s0_n2174.eval x) (bn632.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1446.eval x) (s0_n1155.eval x) (bn21.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1572 x) (s0_p2537 x)
theorem s0_p3155 (x : Nat → Bool) : badStar (s0_n2175.eval x) (bn899.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1764.eval x) (s0_n2174.eval x) (bn404.eval x) (bn632.eval x) (bn0.eval x) (bn0.eval x) (s0_p3153 x) (s0_p3154 x)
theorem s0_p3156 (x : Nat → Bool) : badStar (s0_n2176.eval x) (bn900.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2173.eval x) (s0_n2175.eval x) (bn878.eval x) (bn899.eval x) (bn0.eval x) (bn0.eval x) (s0_p3152 x) (s0_p3155 x)
theorem s0_p3157 (x : Nat → Bool) : badStar (s0_n1589.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1452.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2907 x) (s0_p2918 x)
theorem s0_p3158 (x : Nat → Bool) : badStar (s0_n2177.eval x) (bn901.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n2019.eval x) (s0_n1589.eval x) (bn561.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p2585 x) (s0_p3157 x)
theorem s0_p3159 (x : Nat → Bool) : badStar (s0_n1591.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1124.eval x) (s0_n1456.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2540 x) (s0_p2922 x)
theorem s0_p3160 (x : Nat → Bool) : badStar (s0_n1592.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1127.eval x) (s0_n1155.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2973 x) (s0_p2537 x)
theorem s0_p3161 (x : Nat → Bool) : badStar (s0_n1593.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1591.eval x) (s0_n1592.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3159 x) (s0_p3160 x)
theorem s0_p3162 (x : Nat → Bool) : badStar (s0_n2178.eval x) (bn902.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2177.eval x) (s0_n1593.eval x) (bn901.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3158 x) (s0_p3161 x)
theorem s0_p3163 (x : Nat → Bool) : badStar (s0_n2179.eval x) (bn903.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n2176.eval x) (s0_n2178.eval x) (bn900.eval x) (bn902.eval x) (bn0.eval x) (bn0.eval x) (s0_p3156 x) (s0_p3162 x)
theorem s0_p3164 (x : Nat → Bool) : badStar (s0_n1173.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1172.eval x) (s0_n1127.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2461 x) (s0_p2973 x)
theorem s0_p3165 (x : Nat → Bool) : badStar (s0_n1610.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1114.eval x) (s0_n1110.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2913 x) (s0_p2977 x)
theorem s0_p3166 (x : Nat → Bool) : badStar (s0_n1770.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1173.eval x) (s0_n1610.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p3164 x) (s0_p3165 x)
theorem s0_p3167 (x : Nat → Bool) : badStar (s0_n1612.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1442.eval x) (s0_n1107.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2548 x) (s0_p2982 x)
theorem s0_p3168 (x : Nat → Bool) : badStar (s0_n1599.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1452.eval x) (s0_n1107.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p2980 x) (s0_p2150 x)
theorem s0_p3169 (x : Nat → Bool) : badStar (s0_n1613.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1612.eval x) (s0_n1599.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3167 x) (s0_p3168 x)
theorem s0_p3170 (x : Nat → Bool) : badStar (s0_n1776.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1770.eval x) (s0_n1613.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3166 x) (s0_p3169 x)
theorem s0_p3171 (x : Nat → Bool) : badStar (s0_n1134.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1126.eval x) (s0_n1097.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2587 x) (s0_p2971 x)
theorem s0_p3172 (x : Nat → Bool) : badStar (s0_n1602.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1448.eval x) (s0_n1115.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p3029 x) (s0_p3114 x)
theorem s0_p3173 (x : Nat → Bool) : badStar (s0_n1603.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1134.eval x) (s0_n1602.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p3171 x) (s0_p3172 x)
theorem s0_p3174 (x : Nat → Bool) : badStar (s0_n1604.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1104.eval x) (s0_n1110.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2681 x) (s0_p3118 x)
theorem s0_p3175 (x : Nat → Bool) : badStar (s0_n1605.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1604.eval x) (s0_n1599.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3174 x) (s0_p3168 x)
theorem s0_p3176 (x : Nat → Bool) : badStar (s0_n1606.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1603.eval x) (s0_n1605.eval x) (bn876.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3173 x) (s0_p3175 x)
theorem s0_p3177 (x : Nat → Bool) : badStar (s0_n1777.eval x) (bn877.eval x) = (bn0.eval x) := merge badStar true false false (x 3) (s0_n1776.eval x) (s0_n1606.eval x) (bn877.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3170 x) (s0_p3176 x)
theorem s0_p3178 (x : Nat → Bool) : badStar (s0_n2180.eval x) (bn904.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n2179.eval x) (s0_n1777.eval x) (bn903.eval x) (bn877.eval x) (bn0.eval x) (bn0.eval x) (s0_p3163 x) (s0_p3177 x)
theorem s0_p3179 (x : Nat → Bool) : badStar (s0_n1619.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1106.eval x) (s0_n1155.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2614 x) (s0_p3047 x)
theorem s0_p3180 (x : Nat → Bool) : badStar (s0_n1620.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1456.eval x) (s0_n1100.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p2922 x) (s0_p3048 x)
theorem s0_p3181 (x : Nat → Bool) : badStar (s0_n1621.eval x) (bn876.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1619.eval x) (s0_n1620.eval x) (bn404.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p3179 x) (s0_p3180 x)
theorem s0_p3182 (x : Nat → Bool) : badStar (s0_n1622.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1097.eval x) (s0_n1545.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2619 x) (s0_p3052 x)
theorem s0_p3183 (x : Nat → Bool) : badStar (s0_n2181.eval x) (bn639.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1153.eval x) (s0_n1110.eval x) (bn48.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p1328 x) (s0_p2248 x)
theorem s0_p3184 (x : Nat → Bool) : badStar (s0_n2182.eval x) (bn905.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1622.eval x) (s0_n2181.eval x) (bn404.eval x) (bn639.eval x) (bn0.eval x) (bn0.eval x) (s0_p3182 x) (s0_p3183 x)
theorem s0_p3185 (x : Nat → Bool) : badStar (s0_n2183.eval x) (bn906.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n1621.eval x) (s0_n2182.eval x) (bn876.eval x) (bn905.eval x) (bn0.eval x) (bn0.eval x) (s0_p3181 x) (s0_p3184 x)
theorem s0_p3186 (x : Nat → Bool) : badStar (s0_n2184.eval x) (bn642.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1695.eval x) (s0_n1155.eval x) (bn103.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p1679 x) (s0_p3047 x)
theorem s0_p3187 (x : Nat → Bool) : badStar (s0_n1778.eval x) (bn11.eval x) = (bn0.eval x) := rfl
theorem s0_p3188 (x : Nat → Bool) : badStar (s0_n1779.eval x) (bn406.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1155.eval x) (s0_n1778.eval x) (bn9.eval x) (bn11.eval x) (bn0.eval x) (bn0.eval x) (s0_p3047 x) (s0_p3187 x)
theorem s0_p3189 (x : Nat → Bool) : badStar (s0_n2185.eval x) (bn907.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n2184.eval x) (s0_n1779.eval x) (bn642.eval x) (bn406.eval x) (bn0.eval x) (bn0.eval x) (s0_p3186 x) (s0_p3188 x)
theorem s0_p3190 (x : Nat → Bool) : badStar (s0_n1629.eval x) (bn9.eval x) = (bn0.eval x) := rfl
theorem s0_p3191 (x : Nat → Bool) : badStar (s0_n1630.eval x) (bn404.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1452.eval x) (s0_n1629.eval x) (bn1.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (s0_p2751 x) (s0_p3190 x)
theorem s0_p3192 (x : Nat → Bool) : badStar (s0_n1631.eval x) (bn407.eval x) = (bn0.eval x) := merge badStar true true false (x 0) (s0_n1629.eval x) (s0_n1100.eval x) (bn9.eval x) (bn0.eval x) (bn0.eval x) (bn0.eval x) (s0_p3190 x) (s0_p1315 x)
theorem s0_p3193 (x : Nat → Bool) : badStar (s0_n1632.eval x) (bn874.eval x) = (bn0.eval x) := merge badStar true true false (x 1) (s0_n1630.eval x) (s0_n1631.eval x) (bn404.eval x) (bn407.eval x) (bn0.eval x) (bn0.eval x) (s0_p3191 x) (s0_p3192 x)
theorem s0_p3194 (x : Nat → Bool) : badStar (s0_n2186.eval x) (bn908.eval x) = (bn0.eval x) := merge badStar true true false (x 2) (s0_n2185.eval x) (s0_n1632.eval x) (bn907.eval x) (bn874.eval x) (bn0.eval x) (bn0.eval x) (s0_p3189 x) (s0_p3193 x)
theorem s0_p3195 (x : Nat → Bool) : badStar (s0_n2187.eval x) (bn909.eval x) = (bn0.eval x) := merge badStar true true false (x 3) (s0_n2183.eval x) (s0_n2186.eval x) (bn906.eval x) (bn908.eval x) (bn0.eval x) (bn0.eval x) (s0_p3185 x) (s0_p3194 x)
theorem s0_p3196 (x : Nat → Bool) : badStar (s0_n2188.eval x) (bn910.eval x) = (bn0.eval x) := merge badStar true true false (x 4) (s0_n1777.eval x) (s0_n2187.eval x) (bn877.eval x) (bn909.eval x) (bn0.eval x) (bn0.eval x) (s0_p3177 x) (s0_p3195 x)
theorem s0_p3197 (x : Nat → Bool) : badStar (s0_n2189.eval x) (bn911.eval x) = (bn0.eval x) := merge badStar true true false (x 5) (s0_n2180.eval x) (s0_n2188.eval x) (bn904.eval x) (bn910.eval x) (bn0.eval x) (bn0.eval x) (s0_p3178 x) (s0_p3196 x)
theorem s0_p3198 (x : Nat → Bool) : badStar (s0_n2190.eval x) (bn912.eval x) = (s0_n2212.eval x) := merge badStar true true true (x 6) (s0_n2171.eval x) (s0_n2189.eval x) (bn885.eval x) (bn911.eval x) (s0_n2211.eval x) (bn0.eval x) (s0_p3149 x) (s0_p3197 x)
theorem s0_p3199 (x : Nat → Bool) : badStar (s0_n2191.eval x) (bn913.eval x) = (s0_n2212.eval x) := merge badStar true true false (x 7) (s0_n2167.eval x) (s0_n2190.eval x) (bn898.eval x) (bn912.eval x) (s0_n2212.eval x) (s0_n2212.eval x) (s0_p3125 x) (s0_p3198 x)
theorem s0_p3200 (x : Nat → Bool) : badStar (s0_n2192.eval x) (bn914.eval x) = (s0_n2212.eval x) := merge badStar true true false (x 8) (s0_n2149.eval x) (s0_n2191.eval x) (bn892.eval x) (bn913.eval x) (s0_n2212.eval x) (s0_n2212.eval x) (s0_p3060 x) (s0_p3199 x)
theorem s0_p3201 (x : Nat → Bool) : badStar (s0_n2193.eval x) (bn915.eval x) = (s0_n2215.eval x) := merge badStar true true true (x 9) (s0_n2114.eval x) (s0_n2192.eval x) (bn872.eval x) (bn914.eval x) (s0_n2207.eval x) (s0_n2212.eval x) (s0_p2857 x) (s0_p3200 x)
theorem s0_p3202 (x : Nat → Bool) : badStar (s0_n2194.eval x) (bn916.eval x) = (s0_n2215.eval x) := merge badStar true true false (x 10) (s0_n2085.eval x) (s0_n2193.eval x) (bn854.eval x) (bn915.eval x) (s0_n2215.eval x) (s0_n2215.eval x) (s0_p2764 x) (s0_p3201 x)
def s0_n2216 : Tree Nat := .node 11 s0_n2214 s0_n2215
theorem s0_p3203 (x : Nat → Bool) : badStar (s0_n2195.eval x) (bn917.eval x) = (s0_n2216.eval x) := merge badStar true true true (x 11) (s0_n1880.eval x) (s0_n2194.eval x) (bn784.eval x) (bn916.eval x) (s0_n2214.eval x) (s0_n2215.eval x) (s0_p2317 x) (s0_p3202 x)
def s0_n2217 : Tree Nat := .node 0 bn0 s0_n2196
def s0_n2218 : Tree Nat := .node 1 s0_n2217 s0_n2196
def s0_n2219 : Tree Nat := .node 2 s0_n2218 s0_n2196
def s0_n2220 : Tree Nat := .node 5 s0_n2219 s0_n2196
def s0_n2221 : Tree Nat := .node 6 s0_n2220 s0_n2196
theorem s0_p3204 (x : Nat → Bool) : mul (s0_n2196.eval x) (s0_n2217.eval x) = (s0_n2217.eval x) := by change 1 * (s0_n2217.eval x) = (s0_n2217.eval x); simp [ s0_n2196, Tree.eval]
theorem s0_p3205 (x : Nat → Bool) : mul (s0_n2197.eval x) (s0_n2196.eval x) = (s0_n2197.eval x) := by change (s0_n2197.eval x) * 1 = (s0_n2197.eval x); simp [s0_n2196, Tree.eval]
def s0_n2222 : Tree Nat := .node 1 s0_n2217 s0_n2197
theorem s0_p3206 (x : Nat → Bool) : mul (s0_n2198.eval x) (s0_n2218.eval x) = (s0_n2222.eval x) := merge mul true true true (x 1) (s0_n2196.eval x) (s0_n2197.eval x) (s0_n2217.eval x) (s0_n2196.eval x) (s0_n2217.eval x) (s0_n2197.eval x) (s0_p3204 x) (s0_p3205 x)
theorem s0_p3207 (x : Nat → Bool) : mul (s0_n2199.eval x) (s0_n2196.eval x) = (s0_n2199.eval x) := by change (s0_n2199.eval x) * 1 = (s0_n2199.eval x); simp [s0_n2196, Tree.eval]
def s0_n2223 : Tree Nat := .node 2 s0_n2222 s0_n2199
theorem s0_p3208 (x : Nat → Bool) : mul (s0_n2200.eval x) (s0_n2219.eval x) = (s0_n2223.eval x) := merge mul true true true (x 2) (s0_n2198.eval x) (s0_n2199.eval x) (s0_n2218.eval x) (s0_n2196.eval x) (s0_n2222.eval x) (s0_n2199.eval x) (s0_p3206 x) (s0_p3207 x)
theorem s0_p3209 (x : Nat → Bool) : mul (s0_n2202.eval x) (s0_n2196.eval x) = (s0_n2202.eval x) := by change (s0_n2202.eval x) * 1 = (s0_n2202.eval x); simp [s0_n2196, Tree.eval]
def s0_n2224 : Tree Nat := .node 5 s0_n2223 s0_n2202
theorem s0_p3210 (x : Nat → Bool) : mul (s0_n2203.eval x) (s0_n2220.eval x) = (s0_n2224.eval x) := merge mul true true true (x 5) (s0_n2200.eval x) (s0_n2202.eval x) (s0_n2219.eval x) (s0_n2196.eval x) (s0_n2223.eval x) (s0_n2202.eval x) (s0_p3208 x) (s0_p3209 x)
def s0_n2225 : Tree Nat := .node 6 s0_n2224 s0_n2202
theorem s0_p3211 (x : Nat → Bool) : mul (s0_n2204.eval x) (s0_n2221.eval x) = (s0_n2225.eval x) := merge mul true true true (x 6) (s0_n2203.eval x) (s0_n2202.eval x) (s0_n2220.eval x) (s0_n2196.eval x) (s0_n2224.eval x) (s0_n2202.eval x) (s0_p3210 x) (s0_p3209 x)
theorem s0_p3212 (x : Nat → Bool) : mul (s0_n2196.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p3213 (x : Nat → Bool) : mul (bn0.eval x) (s0_n2196.eval x) = (bn0.eval x) := rfl
theorem s0_p3214 (x : Nat → Bool) : mul (s0_n2197.eval x) (s0_n2217.eval x) = (bn0.eval x) := merge mul true true false (x 0) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3212 x) (s0_p3213 x)
theorem s0_p3215 (x : Nat → Bool) : mul (s0_n2199.eval x) (s0_n2218.eval x) = (bn0.eval x) := merge mul true true false (x 1) (s0_n2197.eval x) (bn0.eval x) (s0_n2217.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3214 x) (s0_p3213 x)
theorem s0_p3216 (x : Nat → Bool) : mul (s0_n2201.eval x) (s0_n2219.eval x) = (bn0.eval x) := merge mul true true false (x 2) (s0_n2199.eval x) (bn0.eval x) (s0_n2218.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3215 x) (s0_p3213 x)
def s0_n2226 : Tree Nat := .node 4 s0_n2223 bn0
theorem s0_p3217 (x : Nat → Bool) : mul (s0_n2202.eval x) (s0_n2219.eval x) = (s0_n2226.eval x) := merge mul true false true (x 4) (s0_n2200.eval x) (s0_n2201.eval x) (s0_n2219.eval x) (s0_n2219.eval x) (s0_n2223.eval x) (bn0.eval x) (s0_p3208 x) (s0_p3216 x)
theorem s0_p3218 (x : Nat → Bool) : mul (s0_n2205.eval x) (s0_n2196.eval x) = (s0_n2205.eval x) := by change (s0_n2205.eval x) * 1 = (s0_n2205.eval x); simp [s0_n2196, Tree.eval]
def s0_n2227 : Tree Nat := .node 5 s0_n2226 s0_n2205
theorem s0_p3219 (x : Nat → Bool) : mul (s0_n2206.eval x) (s0_n2220.eval x) = (s0_n2227.eval x) := merge mul true true true (x 5) (s0_n2202.eval x) (s0_n2205.eval x) (s0_n2219.eval x) (s0_n2196.eval x) (s0_n2226.eval x) (s0_n2205.eval x) (s0_p3217 x) (s0_p3218 x)
def s0_n2228 : Tree Nat := .node 6 s0_n2227 s0_n2205
theorem s0_p3220 (x : Nat → Bool) : mul (s0_n2207.eval x) (s0_n2221.eval x) = (s0_n2228.eval x) := merge mul true true true (x 6) (s0_n2206.eval x) (s0_n2205.eval x) (s0_n2220.eval x) (s0_n2196.eval x) (s0_n2227.eval x) (s0_n2205.eval x) (s0_p3219 x) (s0_p3218 x)
def s0_n2229 : Tree Nat := .node 7 s0_n2225 s0_n2228
theorem s0_p3221 (x : Nat → Bool) : mul (s0_n2208.eval x) (s0_n2221.eval x) = (s0_n2229.eval x) := merge mul true false true (x 7) (s0_n2204.eval x) (s0_n2207.eval x) (s0_n2221.eval x) (s0_n2221.eval x) (s0_n2225.eval x) (s0_n2228.eval x) (s0_p3211 x) (s0_p3220 x)
theorem s0_p3222 (x : Nat → Bool) : mul (s0_n2201.eval x) (s0_n2196.eval x) = (s0_n2201.eval x) := by change (s0_n2201.eval x) * 1 = (s0_n2201.eval x); simp [s0_n2196, Tree.eval]
def s0_n2230 : Tree Nat := .node 5 s0_n2223 s0_n2201
theorem s0_p3223 (x : Nat → Bool) : mul (s0_n2209.eval x) (s0_n2220.eval x) = (s0_n2230.eval x) := merge mul true true true (x 5) (s0_n2200.eval x) (s0_n2201.eval x) (s0_n2219.eval x) (s0_n2196.eval x) (s0_n2223.eval x) (s0_n2201.eval x) (s0_p3208 x) (s0_p3222 x)
def s0_n2231 : Tree Nat := .node 6 s0_n2230 s0_n2201
theorem s0_p3224 (x : Nat → Bool) : mul (s0_n2210.eval x) (s0_n2221.eval x) = (s0_n2231.eval x) := merge mul true true true (x 6) (s0_n2209.eval x) (s0_n2201.eval x) (s0_n2220.eval x) (s0_n2196.eval x) (s0_n2230.eval x) (s0_n2201.eval x) (s0_p3223 x) (s0_p3222 x)
theorem s0_p3225 (x : Nat → Bool) : mul (s0_n2211.eval x) (s0_n2220.eval x) = (bn0.eval x) := merge mul true true false (x 5) (s0_n2201.eval x) (bn0.eval x) (s0_n2219.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3216 x) (s0_p3213 x)
theorem s0_p3226 (x : Nat → Bool) : mul (s0_n2212.eval x) (s0_n2221.eval x) = (bn0.eval x) := merge mul true true false (x 6) (s0_n2211.eval x) (bn0.eval x) (s0_n2220.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3225 x) (s0_p3213 x)
def s0_n2232 : Tree Nat := .node 7 s0_n2231 bn0
theorem s0_p3227 (x : Nat → Bool) : mul (s0_n2213.eval x) (s0_n2221.eval x) = (s0_n2232.eval x) := merge mul true false true (x 7) (s0_n2210.eval x) (s0_n2212.eval x) (s0_n2221.eval x) (s0_n2221.eval x) (s0_n2231.eval x) (bn0.eval x) (s0_p3224 x) (s0_p3226 x)
def s0_n2233 : Tree Nat := .node 9 s0_n2229 s0_n2232
theorem s0_p3228 (x : Nat → Bool) : mul (s0_n2214.eval x) (s0_n2221.eval x) = (s0_n2233.eval x) := merge mul true false true (x 9) (s0_n2208.eval x) (s0_n2213.eval x) (s0_n2221.eval x) (s0_n2221.eval x) (s0_n2229.eval x) (s0_n2232.eval x) (s0_p3221 x) (s0_p3227 x)
def s0_n2234 : Tree Nat := .node 9 s0_n2228 bn0
theorem s0_p3229 (x : Nat → Bool) : mul (s0_n2215.eval x) (s0_n2221.eval x) = (s0_n2234.eval x) := merge mul true false true (x 9) (s0_n2207.eval x) (s0_n2212.eval x) (s0_n2221.eval x) (s0_n2221.eval x) (s0_n2228.eval x) (bn0.eval x) (s0_p3220 x) (s0_p3226 x)
def s0_n2235 : Tree Nat := .node 11 s0_n2233 s0_n2234
theorem s0_p3230 (x : Nat → Bool) : mul (s0_n2216.eval x) (s0_n2221.eval x) = (s0_n2235.eval x) := merge mul true false true (x 11) (s0_n2214.eval x) (s0_n2215.eval x) (s0_n2221.eval x) (s0_n2221.eval x) (s0_n2233.eval x) (s0_n2234.eval x) (s0_p3228 x) (s0_p3229 x)
def s0_n2236 : Tree Nat := .node 4 s0_n2219 s0_n2196
def s0_n2237 : Tree Nat := .node 9 s0_n2236 s0_n2196
theorem s0_p3231 (x : Nat → Bool) : mul (bn0.eval x) (bn0.eval x) = (bn0.eval x) := rfl
theorem s0_p3232 (x : Nat → Bool) : mul (s0_n2196.eval x) (s0_n2196.eval x) = (s0_n2196.eval x) := rfl
theorem s0_p3233 (x : Nat → Bool) : mul (s0_n2217.eval x) (s0_n2217.eval x) = (s0_n2217.eval x) := merge mul true true true (x 0) (bn0.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_n2196.eval x) (s0_p3231 x) (s0_p3232 x)
theorem s0_p3234 (x : Nat → Bool) : mul (s0_n2222.eval x) (s0_n2218.eval x) = (s0_n2222.eval x) := merge mul true true true (x 1) (s0_n2217.eval x) (s0_n2197.eval x) (s0_n2217.eval x) (s0_n2196.eval x) (s0_n2217.eval x) (s0_n2197.eval x) (s0_p3233 x) (s0_p3205 x)
theorem s0_p3235 (x : Nat → Bool) : mul (s0_n2223.eval x) (s0_n2219.eval x) = (s0_n2223.eval x) := merge mul true true true (x 2) (s0_n2222.eval x) (s0_n2199.eval x) (s0_n2218.eval x) (s0_n2196.eval x) (s0_n2222.eval x) (s0_n2199.eval x) (s0_p3234 x) (s0_p3207 x)
theorem s0_p3236 (x : Nat → Bool) : mul (s0_n2223.eval x) (s0_n2196.eval x) = (s0_n2223.eval x) := by change (s0_n2223.eval x) * 1 = (s0_n2223.eval x); simp [s0_n2196, Tree.eval]
theorem s0_p3237 (x : Nat → Bool) : mul (s0_n2223.eval x) (s0_n2236.eval x) = (s0_n2223.eval x) := merge mul false true false (x 4) (s0_n2223.eval x) (s0_n2223.eval x) (s0_n2219.eval x) (s0_n2196.eval x) (s0_n2223.eval x) (s0_n2223.eval x) (s0_p3235 x) (s0_p3236 x)
def s0_n2238 : Tree Nat := .node 4 s0_n2223 s0_n2201
theorem s0_p3238 (x : Nat → Bool) : mul (s0_n2202.eval x) (s0_n2236.eval x) = (s0_n2238.eval x) := merge mul true true true (x 4) (s0_n2200.eval x) (s0_n2201.eval x) (s0_n2219.eval x) (s0_n2196.eval x) (s0_n2223.eval x) (s0_n2201.eval x) (s0_p3208 x) (s0_p3222 x)
def s0_n2239 : Tree Nat := .node 5 s0_n2223 s0_n2238
theorem s0_p3239 (x : Nat → Bool) : mul (s0_n2224.eval x) (s0_n2236.eval x) = (s0_n2239.eval x) := merge mul true false true (x 5) (s0_n2223.eval x) (s0_n2202.eval x) (s0_n2236.eval x) (s0_n2236.eval x) (s0_n2223.eval x) (s0_n2238.eval x) (s0_p3237 x) (s0_p3238 x)
def s0_n2240 : Tree Nat := .node 6 s0_n2239 s0_n2238
theorem s0_p3240 (x : Nat → Bool) : mul (s0_n2225.eval x) (s0_n2236.eval x) = (s0_n2240.eval x) := merge mul true false true (x 6) (s0_n2224.eval x) (s0_n2202.eval x) (s0_n2236.eval x) (s0_n2236.eval x) (s0_n2239.eval x) (s0_n2238.eval x) (s0_p3239 x) (s0_p3238 x)
theorem s0_p3241 (x : Nat → Bool) : mul (s0_n2226.eval x) (s0_n2236.eval x) = (s0_n2226.eval x) := merge mul true true true (x 4) (s0_n2223.eval x) (bn0.eval x) (s0_n2219.eval x) (s0_n2196.eval x) (s0_n2223.eval x) (bn0.eval x) (s0_p3235 x) (s0_p3213 x)
theorem s0_p3242 (x : Nat → Bool) : mul (s0_n2205.eval x) (s0_n2236.eval x) = (bn0.eval x) := merge mul true true false (x 4) (s0_n2201.eval x) (bn0.eval x) (s0_n2219.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3216 x) (s0_p3213 x)
def s0_n2241 : Tree Nat := .node 5 s0_n2226 bn0
theorem s0_p3243 (x : Nat → Bool) : mul (s0_n2227.eval x) (s0_n2236.eval x) = (s0_n2241.eval x) := merge mul true false true (x 5) (s0_n2226.eval x) (s0_n2205.eval x) (s0_n2236.eval x) (s0_n2236.eval x) (s0_n2226.eval x) (bn0.eval x) (s0_p3241 x) (s0_p3242 x)
def s0_n2242 : Tree Nat := .node 6 s0_n2241 bn0
theorem s0_p3244 (x : Nat → Bool) : mul (s0_n2228.eval x) (s0_n2236.eval x) = (s0_n2242.eval x) := merge mul true false true (x 6) (s0_n2227.eval x) (s0_n2205.eval x) (s0_n2236.eval x) (s0_n2236.eval x) (s0_n2241.eval x) (bn0.eval x) (s0_p3243 x) (s0_p3242 x)
def s0_n2243 : Tree Nat := .node 7 s0_n2240 s0_n2242
theorem s0_p3245 (x : Nat → Bool) : mul (s0_n2229.eval x) (s0_n2236.eval x) = (s0_n2243.eval x) := merge mul true false true (x 7) (s0_n2225.eval x) (s0_n2228.eval x) (s0_n2236.eval x) (s0_n2236.eval x) (s0_n2240.eval x) (s0_n2242.eval x) (s0_p3240 x) (s0_p3244 x)
theorem s0_p3246 (x : Nat → Bool) : mul (s0_n2232.eval x) (s0_n2196.eval x) = (s0_n2232.eval x) := by change (s0_n2232.eval x) * 1 = (s0_n2232.eval x); simp [s0_n2196, Tree.eval]
def s0_n2244 : Tree Nat := .node 9 s0_n2243 s0_n2232
theorem s0_p3247 (x : Nat → Bool) : mul (s0_n2233.eval x) (s0_n2237.eval x) = (s0_n2244.eval x) := merge mul true true true (x 9) (s0_n2229.eval x) (s0_n2232.eval x) (s0_n2236.eval x) (s0_n2196.eval x) (s0_n2243.eval x) (s0_n2232.eval x) (s0_p3245 x) (s0_p3246 x)
def s0_n2245 : Tree Nat := .node 9 s0_n2242 bn0
theorem s0_p3248 (x : Nat → Bool) : mul (s0_n2234.eval x) (s0_n2237.eval x) = (s0_n2245.eval x) := merge mul true true true (x 9) (s0_n2228.eval x) (bn0.eval x) (s0_n2236.eval x) (s0_n2196.eval x) (s0_n2242.eval x) (bn0.eval x) (s0_p3244 x) (s0_p3213 x)
def s0_n2246 : Tree Nat := .node 11 s0_n2244 s0_n2245
theorem s0_p3249 (x : Nat → Bool) : mul (s0_n2235.eval x) (s0_n2237.eval x) = (s0_n2246.eval x) := merge mul true false true (x 11) (s0_n2233.eval x) (s0_n2234.eval x) (s0_n2237.eval x) (s0_n2237.eval x) (s0_n2244.eval x) (s0_n2245.eval x) (s0_p3247 x) (s0_p3248 x)
def s0_n2247 : Tree Nat := .node 4 bn0 s0_n2196
def s0_n2248 : Tree Nat := .node 5 s0_n2247 s0_n2196
def s0_n2249 : Tree Nat := .node 6 s0_n2248 s0_n2196
def s0_n2250 : Tree Nat := .node 9 s0_n2249 s0_n2196
theorem s0_p3250 (x : Nat → Bool) : mul (s0_n2223.eval x) (bn0.eval x) = (bn0.eval x) := by change (s0_n2223.eval x) * 0 = (bn0.eval x); simp [bn0, Tree.eval]
def s0_n2251 : Tree Nat := .node 4 bn0 s0_n2223
theorem s0_p3251 (x : Nat → Bool) : mul (s0_n2223.eval x) (s0_n2247.eval x) = (s0_n2251.eval x) := merge mul false true true (x 4) (s0_n2223.eval x) (s0_n2223.eval x) (bn0.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_n2223.eval x) (s0_p3250 x) (s0_p3236 x)
theorem s0_p3252 (x : Nat → Bool) : mul (s0_n2238.eval x) (s0_n2196.eval x) = (s0_n2238.eval x) := by change (s0_n2238.eval x) * 1 = (s0_n2238.eval x); simp [s0_n2196, Tree.eval]
def s0_n2252 : Tree Nat := .node 5 s0_n2251 s0_n2238
theorem s0_p3253 (x : Nat → Bool) : mul (s0_n2239.eval x) (s0_n2248.eval x) = (s0_n2252.eval x) := merge mul true true true (x 5) (s0_n2223.eval x) (s0_n2238.eval x) (s0_n2247.eval x) (s0_n2196.eval x) (s0_n2251.eval x) (s0_n2238.eval x) (s0_p3251 x) (s0_p3252 x)
def s0_n2253 : Tree Nat := .node 6 s0_n2252 s0_n2238
theorem s0_p3254 (x : Nat → Bool) : mul (s0_n2240.eval x) (s0_n2249.eval x) = (s0_n2253.eval x) := merge mul true true true (x 6) (s0_n2239.eval x) (s0_n2238.eval x) (s0_n2248.eval x) (s0_n2196.eval x) (s0_n2252.eval x) (s0_n2238.eval x) (s0_p3253 x) (s0_p3252 x)
theorem s0_p3255 (x : Nat → Bool) : mul (s0_n2226.eval x) (s0_n2247.eval x) = (bn0.eval x) := merge mul true true false (x 4) (s0_n2223.eval x) (bn0.eval x) (bn0.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3250 x) (s0_p3213 x)
theorem s0_p3256 (x : Nat → Bool) : mul (s0_n2241.eval x) (s0_n2248.eval x) = (bn0.eval x) := merge mul true true false (x 5) (s0_n2226.eval x) (bn0.eval x) (s0_n2247.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3255 x) (s0_p3213 x)
theorem s0_p3257 (x : Nat → Bool) : mul (s0_n2242.eval x) (s0_n2249.eval x) = (bn0.eval x) := merge mul true true false (x 6) (s0_n2241.eval x) (bn0.eval x) (s0_n2248.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3256 x) (s0_p3213 x)
def s0_n2254 : Tree Nat := .node 7 s0_n2253 bn0
theorem s0_p3258 (x : Nat → Bool) : mul (s0_n2243.eval x) (s0_n2249.eval x) = (s0_n2254.eval x) := merge mul true false true (x 7) (s0_n2240.eval x) (s0_n2242.eval x) (s0_n2249.eval x) (s0_n2249.eval x) (s0_n2253.eval x) (bn0.eval x) (s0_p3254 x) (s0_p3257 x)
def s0_n2255 : Tree Nat := .node 9 s0_n2254 s0_n2232
theorem s0_p3259 (x : Nat → Bool) : mul (s0_n2244.eval x) (s0_n2250.eval x) = (s0_n2255.eval x) := merge mul true true true (x 9) (s0_n2243.eval x) (s0_n2232.eval x) (s0_n2249.eval x) (s0_n2196.eval x) (s0_n2254.eval x) (s0_n2232.eval x) (s0_p3258 x) (s0_p3246 x)
theorem s0_p3260 (x : Nat → Bool) : mul (s0_n2245.eval x) (s0_n2250.eval x) = (bn0.eval x) := merge mul true true false (x 9) (s0_n2242.eval x) (bn0.eval x) (s0_n2249.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3257 x) (s0_p3213 x)
def s0_n2256 : Tree Nat := .node 11 s0_n2255 bn0
theorem s0_p3261 (x : Nat → Bool) : mul (s0_n2246.eval x) (s0_n2250.eval x) = (s0_n2256.eval x) := merge mul true false true (x 11) (s0_n2244.eval x) (s0_n2245.eval x) (s0_n2250.eval x) (s0_n2250.eval x) (s0_n2255.eval x) (bn0.eval x) (s0_p3259 x) (s0_p3260 x)
def s0_n2257 : Tree Nat := .node 7 s0_n2219 s0_n2196
def s0_n2258 : Tree Nat := .node 11 s0_n2257 s0_n2196
theorem s0_p3262 (x : Nat → Bool) : mul (bn0.eval x) (s0_n2219.eval x) = (bn0.eval x) := by change 0 * (s0_n2219.eval x) = (bn0.eval x); simp [ bn0, Tree.eval]
theorem s0_p3263 (x : Nat → Bool) : mul (s0_n2251.eval x) (s0_n2219.eval x) = (s0_n2251.eval x) := merge mul true false true (x 4) (bn0.eval x) (s0_n2223.eval x) (s0_n2219.eval x) (s0_n2219.eval x) (bn0.eval x) (s0_n2223.eval x) (s0_p3262 x) (s0_p3235 x)
theorem s0_p3264 (x : Nat → Bool) : mul (s0_n2238.eval x) (s0_n2219.eval x) = (s0_n2226.eval x) := merge mul true false true (x 4) (s0_n2223.eval x) (s0_n2201.eval x) (s0_n2219.eval x) (s0_n2219.eval x) (s0_n2223.eval x) (bn0.eval x) (s0_p3235 x) (s0_p3216 x)
def s0_n2259 : Tree Nat := .node 5 s0_n2251 s0_n2226
theorem s0_p3265 (x : Nat → Bool) : mul (s0_n2252.eval x) (s0_n2219.eval x) = (s0_n2259.eval x) := merge mul true false true (x 5) (s0_n2251.eval x) (s0_n2238.eval x) (s0_n2219.eval x) (s0_n2219.eval x) (s0_n2251.eval x) (s0_n2226.eval x) (s0_p3263 x) (s0_p3264 x)
def s0_n2260 : Tree Nat := .node 6 s0_n2259 s0_n2226
theorem s0_p3266 (x : Nat → Bool) : mul (s0_n2253.eval x) (s0_n2219.eval x) = (s0_n2260.eval x) := merge mul true false true (x 6) (s0_n2252.eval x) (s0_n2238.eval x) (s0_n2219.eval x) (s0_n2219.eval x) (s0_n2259.eval x) (s0_n2226.eval x) (s0_p3265 x) (s0_p3264 x)
def s0_n2261 : Tree Nat := .node 7 s0_n2260 bn0
theorem s0_p3267 (x : Nat → Bool) : mul (s0_n2254.eval x) (s0_n2257.eval x) = (s0_n2261.eval x) := merge mul true true true (x 7) (s0_n2253.eval x) (bn0.eval x) (s0_n2219.eval x) (s0_n2196.eval x) (s0_n2260.eval x) (bn0.eval x) (s0_p3266 x) (s0_p3213 x)
def s0_n2262 : Tree Nat := .node 5 s0_n2223 bn0
theorem s0_p3268 (x : Nat → Bool) : mul (s0_n2230.eval x) (s0_n2219.eval x) = (s0_n2262.eval x) := merge mul true false true (x 5) (s0_n2223.eval x) (s0_n2201.eval x) (s0_n2219.eval x) (s0_n2219.eval x) (s0_n2223.eval x) (bn0.eval x) (s0_p3235 x) (s0_p3216 x)
def s0_n2263 : Tree Nat := .node 6 s0_n2262 bn0
theorem s0_p3269 (x : Nat → Bool) : mul (s0_n2231.eval x) (s0_n2219.eval x) = (s0_n2263.eval x) := merge mul true false true (x 6) (s0_n2230.eval x) (s0_n2201.eval x) (s0_n2219.eval x) (s0_n2219.eval x) (s0_n2262.eval x) (bn0.eval x) (s0_p3268 x) (s0_p3216 x)
def s0_n2264 : Tree Nat := .node 7 s0_n2263 bn0
theorem s0_p3270 (x : Nat → Bool) : mul (s0_n2232.eval x) (s0_n2257.eval x) = (s0_n2264.eval x) := merge mul true true true (x 7) (s0_n2231.eval x) (bn0.eval x) (s0_n2219.eval x) (s0_n2196.eval x) (s0_n2263.eval x) (bn0.eval x) (s0_p3269 x) (s0_p3213 x)
def s0_n2265 : Tree Nat := .node 9 s0_n2261 s0_n2264
theorem s0_p3271 (x : Nat → Bool) : mul (s0_n2255.eval x) (s0_n2257.eval x) = (s0_n2265.eval x) := merge mul true false true (x 9) (s0_n2254.eval x) (s0_n2232.eval x) (s0_n2257.eval x) (s0_n2257.eval x) (s0_n2261.eval x) (s0_n2264.eval x) (s0_p3267 x) (s0_p3270 x)
def s0_n2266 : Tree Nat := .node 11 s0_n2265 bn0
theorem s0_p3272 (x : Nat → Bool) : mul (s0_n2256.eval x) (s0_n2258.eval x) = (s0_n2266.eval x) := merge mul true true true (x 11) (s0_n2255.eval x) (bn0.eval x) (s0_n2257.eval x) (s0_n2196.eval x) (s0_n2265.eval x) (bn0.eval x) (s0_p3271 x) (s0_p3213 x)
def s0_n2267 : Tree Nat := .node 5 bn0 s0_n2196
def s0_n2268 : Tree Nat := .node 6 s0_n2267 s0_n2196
def s0_n2269 : Tree Nat := .node 7 s0_n2268 s0_n2196
def s0_n2270 : Tree Nat := .node 11 s0_n2269 s0_n2196
theorem s0_p3273 (x : Nat → Bool) : mul (s0_n2251.eval x) (bn0.eval x) = (bn0.eval x) := by change (s0_n2251.eval x) * 0 = (bn0.eval x); simp [bn0, Tree.eval]
theorem s0_p3274 (x : Nat → Bool) : mul (s0_n2226.eval x) (s0_n2196.eval x) = (s0_n2226.eval x) := by change (s0_n2226.eval x) * 1 = (s0_n2226.eval x); simp [s0_n2196, Tree.eval]
def s0_n2271 : Tree Nat := .node 5 bn0 s0_n2226
theorem s0_p3275 (x : Nat → Bool) : mul (s0_n2259.eval x) (s0_n2267.eval x) = (s0_n2271.eval x) := merge mul true true true (x 5) (s0_n2251.eval x) (s0_n2226.eval x) (bn0.eval x) (s0_n2196.eval x) (bn0.eval x) (s0_n2226.eval x) (s0_p3273 x) (s0_p3274 x)
def s0_n2272 : Tree Nat := .node 6 s0_n2271 s0_n2226
theorem s0_p3276 (x : Nat → Bool) : mul (s0_n2260.eval x) (s0_n2268.eval x) = (s0_n2272.eval x) := merge mul true true true (x 6) (s0_n2259.eval x) (s0_n2226.eval x) (s0_n2267.eval x) (s0_n2196.eval x) (s0_n2271.eval x) (s0_n2226.eval x) (s0_p3275 x) (s0_p3274 x)
def s0_n2273 : Tree Nat := .node 7 s0_n2272 bn0
theorem s0_p3277 (x : Nat → Bool) : mul (s0_n2261.eval x) (s0_n2269.eval x) = (s0_n2273.eval x) := merge mul true true true (x 7) (s0_n2260.eval x) (bn0.eval x) (s0_n2268.eval x) (s0_n2196.eval x) (s0_n2272.eval x) (bn0.eval x) (s0_p3276 x) (s0_p3213 x)
theorem s0_p3278 (x : Nat → Bool) : mul (s0_n2262.eval x) (s0_n2267.eval x) = (bn0.eval x) := merge mul true true false (x 5) (s0_n2223.eval x) (bn0.eval x) (bn0.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3250 x) (s0_p3213 x)
theorem s0_p3279 (x : Nat → Bool) : mul (s0_n2263.eval x) (s0_n2268.eval x) = (bn0.eval x) := merge mul true true false (x 6) (s0_n2262.eval x) (bn0.eval x) (s0_n2267.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3278 x) (s0_p3213 x)
theorem s0_p3280 (x : Nat → Bool) : mul (s0_n2264.eval x) (s0_n2269.eval x) = (bn0.eval x) := merge mul true true false (x 7) (s0_n2263.eval x) (bn0.eval x) (s0_n2268.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3279 x) (s0_p3213 x)
def s0_n2274 : Tree Nat := .node 9 s0_n2273 bn0
theorem s0_p3281 (x : Nat → Bool) : mul (s0_n2265.eval x) (s0_n2269.eval x) = (s0_n2274.eval x) := merge mul true false true (x 9) (s0_n2261.eval x) (s0_n2264.eval x) (s0_n2269.eval x) (s0_n2269.eval x) (s0_n2273.eval x) (bn0.eval x) (s0_p3277 x) (s0_p3280 x)
def s0_n2275 : Tree Nat := .node 11 s0_n2274 bn0
theorem s0_p3282 (x : Nat → Bool) : mul (s0_n2266.eval x) (s0_n2270.eval x) = (s0_n2275.eval x) := merge mul true true true (x 11) (s0_n2265.eval x) (bn0.eval x) (s0_n2269.eval x) (s0_n2196.eval x) (s0_n2274.eval x) (bn0.eval x) (s0_p3281 x) (s0_p3213 x)
def s0_n2276 : Tree Nat := .node 7 s0_n2247 s0_n2196
def s0_n2277 : Tree Nat := .node 9 s0_n2276 s0_n2196
def s0_n2278 : Tree Nat := .node 11 s0_n2277 s0_n2196
theorem s0_p3283 (x : Nat → Bool) : mul (bn0.eval x) (s0_n2247.eval x) = (bn0.eval x) := by change 0 * (s0_n2247.eval x) = (bn0.eval x); simp [ bn0, Tree.eval]
theorem s0_p3284 (x : Nat → Bool) : mul (s0_n2271.eval x) (s0_n2247.eval x) = (bn0.eval x) := merge mul true false false (x 5) (bn0.eval x) (s0_n2226.eval x) (s0_n2247.eval x) (s0_n2247.eval x) (bn0.eval x) (bn0.eval x) (s0_p3283 x) (s0_p3255 x)
theorem s0_p3285 (x : Nat → Bool) : mul (s0_n2272.eval x) (s0_n2247.eval x) = (bn0.eval x) := merge mul true false false (x 6) (s0_n2271.eval x) (s0_n2226.eval x) (s0_n2247.eval x) (s0_n2247.eval x) (bn0.eval x) (bn0.eval x) (s0_p3284 x) (s0_p3255 x)
theorem s0_p3286 (x : Nat → Bool) : mul (s0_n2273.eval x) (s0_n2276.eval x) = (bn0.eval x) := merge mul true true false (x 7) (s0_n2272.eval x) (bn0.eval x) (s0_n2247.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3285 x) (s0_p3213 x)
theorem s0_p3287 (x : Nat → Bool) : mul (s0_n2274.eval x) (s0_n2277.eval x) = (bn0.eval x) := merge mul true true false (x 9) (s0_n2273.eval x) (bn0.eval x) (s0_n2276.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3286 x) (s0_p3213 x)
theorem s0_p3288 (x : Nat → Bool) : mul (s0_n2275.eval x) (s0_n2278.eval x) = (bn0.eval x) := merge mul true true false (x 11) (s0_n2274.eval x) (bn0.eval x) (s0_n2277.eval x) (s0_n2196.eval x) (bn0.eval x) (bn0.eval x) (s0_p3287 x) (s0_p3213 x)
theorem s0_count (z : Nat) : (s0_n1103.eval z.testBit) = 60*countBits z := by
  simp only [bn0,s0_n1095,s0_n1096,s0_n1097,s0_n1098,s0_n1099,s0_n1100,s0_n1101,s0_n1102,s0_n1103,Tree.eval,countBits]
  cases z.testBit 0 <;> cases z.testBit 1 <;> cases z.testBit 2 <;> decide
theorem star0_dag (z : Nat) (ha : ([103,535,624,2183,2272,2704] : List Nat).all (fun r => (z &&& r) != 0) = true) : 66 ≤ 60*countBits z + dagCoeff 0 z + dagCoeff 1 z + dagCoeff 2 z := by
  let x := z.testBit
  have hc := s0_count z
  have h1 := s0_p353 x
  have h2 := s0_p1308 x
  have hb := s0_p3203 x
  by_cases hgood : 66 ≤ 60*countBits z + dagCoeff 0 z + dagCoeff 1 z + dagCoeff 2 z
  · exact hgood
  · have hf : (s0_n2195.eval x) + (bn917.eval x) < 66 := by
      change (s0_n1103.eval x) = 60*countBits z at hc
      change ¬ (66 ≤ 60*countBits z + (bn335.eval x) + (bn653.eval x) + (bn917.eval x)) at hgood
      unfold add at h1 h2
      omega
    have pos0 : 0 < (s0_n2216.eval x) := by rw [← hb]; simp [badStar,hf]
    have m0 : 0 < (s0_n2221.eval x) := by
      exact mask_nonzero_pos 12 z 103 (by decide) (by simpa using (List.all_eq_true.mp ha 103 (by decide)))
    have pos1 : 0 < (s0_n2235.eval x) := by
      rw [← s0_p3230 x]; exact Int.mul_pos pos0 m0
    have m1 : 0 < (s0_n2237.eval x) := by
      exact mask_nonzero_pos 12 z 535 (by decide) (by simpa using (List.all_eq_true.mp ha 535 (by decide)))
    have pos2 : 0 < (s0_n2246.eval x) := by
      rw [← s0_p3249 x]; exact Int.mul_pos pos1 m1
    have m2 : 0 < (s0_n2250.eval x) := by
      exact mask_nonzero_pos 12 z 624 (by decide) (by simpa using (List.all_eq_true.mp ha 624 (by decide)))
    have pos3 : 0 < (s0_n2256.eval x) := by
      rw [← s0_p3261 x]; exact Int.mul_pos pos2 m2
    have m3 : 0 < (s0_n2258.eval x) := by
      exact mask_nonzero_pos 12 z 2183 (by decide) (by simpa using (List.all_eq_true.mp ha 2183 (by decide)))
    have pos4 : 0 < (s0_n2266.eval x) := by
      rw [← s0_p3272 x]; exact Int.mul_pos pos3 m3
    have m4 : 0 < (s0_n2270.eval x) := by
      exact mask_nonzero_pos 12 z 2272 (by decide) (by simpa using (List.all_eq_true.mp ha 2272 (by decide)))
    have pos5 : 0 < (s0_n2275.eval x) := by
      rw [← s0_p3282 x]; exact Int.mul_pos pos4 m4
    have m5 : 0 < (s0_n2278.eval x) := by
      exact mask_nonzero_pos 12 z 2704 (by decide) (by simpa using (List.all_eq_true.mp ha 2704 (by decide)))
    have pos6 : 0 < (bn0.eval x) := by
      rw [← s0_p3288 x]; exact Int.mul_pos pos5 m5
    simp [bn0, Tree.eval] at pos6
#print axioms star0_dag
end RhombDag
