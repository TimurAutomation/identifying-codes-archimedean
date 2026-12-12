import RhombFactsR067
namespace RhombDag
open RhombCertificate RhombIntegrated
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem star0_tight : ([103, 535, 624, 2183, 2272, 2704] : List Nat).all (fun r => (54 &&& r) != 0) = true ∧ 60*countBits 54 + dagCoeff 0 54 + dagCoeff 1 54 + dagCoeff 2 54 = 66 := by decide
#print axioms star0_tight
theorem star1_tight : ([87, 551, 624, 1287, 1360, 1824] : List Nat).all (fun r => (54 &&& r) != 0) = true ∧ 60*countBits 54 + dagCoeff 3 54 + dagCoeff 4 54 + dagCoeff 5 54 = 66 := by decide
#print axioms star1_tight
theorem edge0_tight : ([482, 1066, 1480, 2083, 2497, 3081, 5825, 6856, 7906, 7936, 34625, 35656, 36480, 36706, 37248, 141249, 142280, 142848, 143616, 172160] : List Nat).all (fun r => (899 &&& r) != 0) = true ∧ dagCoeff 0 (pick 899 l0) + dagCoeff 3 (pick 899 r0) = 0 := by decide
#print axioms edge0_tight
theorem edge1_tight : ([124, 4154, 4166, 14504, 16568, 16580, 20610, 26666, 30736, 30828, 68112, 78520, 90682, 94720, 133144, 143536, 155698, 159752, 159860, 197128] : List Nat).all (fun r => (542 &&& r) != 0) = true ∧ dagCoeff 1 (pick 542 l1) + dagCoeff 4 (pick 542 r1) = 0 := by decide
#print axioms edge1_tight
theorem edge2_tight : ([992, 3298, 3842, 8514, 11680, 11840, 16643, 19937, 19969, 24641, 33232, 33328, 36562, 44944, 132544, 132640, 133826, 142208, 150465, 164880] : List Nat).all (fun r => (243 &&& r) != 0) = true ∧ dagCoeff 2 (pick 243 l2) + dagCoeff 5 (pick 243 r2) = 0 := by decide
#print axioms edge2_tight
end RhombDag
