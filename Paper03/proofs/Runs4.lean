import Endpoint
open PathAudit
namespace Runs4
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000
theorem seed0 : SeedOK 5 4 0 0 2 (PathAudit.seq [0, 0, 1, 1, 2]) = true := by decide +kernel
theorem seed1 : SeedOK 6 4 0 0 2 (PathAudit.seq [0, 0, 1, 1, 2, 2]) = true := by decide +kernel
theorem seed2 : SeedOK 16 4 1 4 3 (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) = true := by decide +kernel
theorem seed3 : SeedOK 18 4 1 4 4 (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 8, 8, 5, 5, 6, 6, 2, 3, 3, 4]) = true := by decide +kernel
theorem seed4 : SeedOK 20 4 1 4 5 (PathAudit.seq [4, 0, 0, 1, 1, 2, 9, 9, 8, 8, 7, 7, 6, 6, 3, 4, 2, 3, 5, 5]) = true := by decide +kernel
theorem seed5 : SeedOK 22 4 1 4 6 (PathAudit.seq [4, 0, 0, 1, 1, 2, 10, 10, 9, 9, 8, 8, 7, 7, 6, 5, 5, 4, 3, 3, 2, 6]) = true := by decide +kernel
theorem seed6 : SeedOK 24 4 1 4 7 (PathAudit.seq [4, 0, 0, 1, 1, 2, 10, 11, 11, 9, 9, 10, 7, 8, 8, 6, 5, 5, 3, 4, 2, 3, 6, 7]) = true := by decide +kernel
theorem seed7 : SeedOK 15 4 1 4 3 (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 6, 6, 5, 5, 3, 2, 4, 3]) = true := by decide +kernel
theorem seed8 : SeedOK 17 4 1 5 3 (PathAudit.seq [5, 0, 0, 1, 1, 2, 2, 7, 8, 6, 7, 5, 6, 4, 4, 3, 3]) = true := by decide +kernel
theorem seed9 : SeedOK 19 4 1 4 5 (PathAudit.seq [4, 0, 0, 1, 1, 2, 9, 8, 8, 7, 7, 6, 6, 3, 2, 4, 3, 5, 5]) = true := by decide +kernel
theorem seed10 : SeedOK 21 4 1 4 6 (PathAudit.seq [4, 0, 0, 1, 1, 2, 10, 9, 9, 8, 8, 7, 7, 6, 5, 5, 3, 4, 2, 3, 6]) = true := by decide +kernel
theorem seed11 : SeedOK 13 4 1 4 2 (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) = true := by decide +kernel
theorem seed12 : SeedOK 15 4 2 3 4 (PathAudit.seq [3, 4, 0, 0, 1, 1, 2, 3, 5, 5, 6, 6, 7, 2, 4]) = true := by decide +kernel
theorem seed13 : SeedOK 17 4 2 3 5 (PathAudit.seq [3, 5, 0, 0, 1, 1, 2, 2, 4, 3, 8, 7, 7, 6, 6, 4, 5]) = true := by decide +kernel
theorem seed14 : SeedOK 19 4 2 3 6 (PathAudit.seq [3, 5, 0, 0, 1, 1, 2, 2, 4, 3, 9, 8, 8, 7, 7, 6, 5, 4, 6]) = true := by decide +kernel
theorem seed15 : SeedOK 21 4 2 3 7 (PathAudit.seq [3, 5, 0, 0, 1, 1, 2, 2, 4, 3, 9, 9, 10, 7, 8, 8, 6, 4, 5, 6, 7]) = true := by decide +kernel
theorem seed16 : SeedOK 16 4 2 3 4 (PathAudit.seq [3, 5, 0, 0, 1, 1, 2, 2, 4, 3, 7, 7, 6, 6, 5, 4]) = true := by decide +kernel
theorem seed17 : SeedOK 18 4 2 3 5 (PathAudit.seq [3, 4, 0, 0, 1, 1, 2, 3, 7, 8, 8, 6, 5, 7, 6, 2, 4, 5]) = true := by decide +kernel
theorem seed18 : SeedOK 12 4 2 3 2 (PathAudit.seq [3, 4, 0, 0, 1, 1, 2, 3, 5, 5, 4, 2]) = true := by decide +kernel
theorem seed19 : SeedOK 16 4 3 3 4 (PathAudit.seq [3, 5, 6, 0, 0, 1, 1, 2, 2, 3, 4, 6, 7, 7, 5, 4]) = true := by decide +kernel
theorem seed20 : SeedOK 18 4 3 2 6 (PathAudit.seq [2, 5, 4, 0, 0, 1, 1, 2, 3, 3, 5, 8, 8, 7, 7, 4, 6, 6]) = true := by decide +kernel
theorem seed21 : SeedOK 14 4 3 2 4 (PathAudit.seq [2, 5, 4, 0, 0, 1, 1, 2, 3, 3, 5, 6, 6, 4]) = true := by decide +kernel
theorem seed22 : SeedOK 15 4 3 3 4 (PathAudit.seq [3, 4, 6, 0, 0, 1, 1, 2, 2, 3, 5, 6, 7, 5, 4]) = true := by decide +kernel
theorem seed23 : SeedOK 17 4 3 2 6 (PathAudit.seq [2, 5, 4, 0, 0, 1, 1, 2, 3, 3, 5, 7, 8, 6, 7, 4, 6]) = true := by decide +kernel
theorem seed24 : SeedOK 19 4 3 2 7 (PathAudit.seq [2, 5, 4, 0, 0, 1, 1, 2, 3, 3, 5, 8, 9, 7, 8, 6, 6, 4, 7]) = true := by decide +kernel
theorem seed25 : SeedOK 21 4 3 2 8 (PathAudit.seq [2, 5, 4, 0, 0, 1, 1, 2, 3, 3, 5, 8, 9, 9, 10, 6, 6, 4, 7, 7, 8]) = true := by decide +kernel
theorem seed26 : SeedOK 15 4 4 4 3 (PathAudit.seq [4, 2, 5, 4, 0, 0, 1, 1, 2, 3, 7, 6, 6, 5, 3]) = true := by decide +kernel
theorem seed27 : SeedOK 17 4 4 3 5 (PathAudit.seq [3, 4, 7, 5, 0, 0, 1, 1, 2, 2, 4, 6, 8, 7, 6, 3, 5]) = true := by decide +kernel
theorem seed28 : SeedOK 19 4 4 3 6 (PathAudit.seq [3, 6, 8, 5, 0, 0, 1, 1, 2, 2, 4, 3, 5, 7, 9, 8, 7, 4, 6]) = true := by decide +kernel
theorem seed29 : SeedOK 21 4 4 3 7 (PathAudit.seq [3, 3, 8, 5, 0, 0, 1, 1, 2, 2, 5, 4, 4, 6, 6, 9, 10, 8, 9, 7, 7]) = true := by decide +kernel
theorem seed30 : SeedOK 23 4 4 3 8 (PathAudit.seq [3, 8, 10, 5, 0, 0, 1, 1, 2, 2, 4, 3, 5, 4, 6, 6, 7, 7, 9, 10, 11, 9, 8]) = true := by decide +kernel
theorem seed31 : SeedOK 16 4 4 3 4 (PathAudit.seq [3, 3, 6, 5, 0, 0, 1, 1, 2, 2, 5, 7, 7, 6, 4, 4]) = true := by decide +kernel
theorem seed32 : SeedOK 18 4 4 3 5 (PathAudit.seq [3, 6, 7, 4, 0, 0, 1, 1, 2, 3, 4, 2, 6, 8, 8, 7, 5, 5]) = true := by decide +kernel
theorem seed33 : SeedOK 12 4 4 3 2 (PathAudit.seq [3, 5, 5, 4, 0, 0, 1, 1, 2, 3, 4, 2]) = true := by decide +kernel
theorem seed34 : SeedOK 10 4 5 2 2 (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) = true := by decide +kernel
theorem seed35 : SeedOK 15 4 5 2 5 (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2, 7, 6, 6, 5, 5]) = true := by decide +kernel
theorem seed36 : SeedOK 11 4 5 2 3 (PathAudit.seq [2, 4, 5, 3, 4, 0, 0, 1, 1, 2, 3]) = true := by decide +kernel
theorem seed37 : SeedOK 17 4 6 3 5 (PathAudit.seq [3, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 4, 6, 6, 3, 5]) = true := by decide +kernel
theorem seed38 : SeedOK 18 4 6 3 5 (PathAudit.seq [3, 2, 4, 3, 5, 4, 0, 0, 1, 1, 2, 8, 8, 7, 7, 6, 6, 5]) = true := by decide +kernel
theorem seed39 : SeedOK 12 4 7 3 2 (PathAudit.seq [3, 4, 2, 3, 5, 5, 4, 0, 0, 1, 1, 2]) = true := by decide +kernel
theorem seed40 : SeedOK 15 4 7 2 5 (PathAudit.seq [2, 4, 7, 6, 6, 3, 4, 0, 0, 1, 1, 2, 3, 5, 5]) = true := by decide +kernel
theorem seed41 : SeedOK 21 4 8 3 7 (PathAudit.seq [3, 3, 8, 8, 9, 9, 10, 5, 0, 0, 1, 1, 2, 2, 5, 4, 4, 6, 6, 7, 7]) = true := by decide +kernel
theorem seed42 : SeedOK 14 4 8 3 3 (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) = true := by decide +kernel
theorem seed43 : SeedOK 16 4 9 2 5 (PathAudit.seq [2, 3, 3, 4, 5, 7, 7, 6, 4, 0, 0, 1, 1, 2, 6, 5]) = true := by decide +kernel
theorem seed44 : SeedOK 15 4 9 2 5 (PathAudit.seq [2, 3, 3, 6, 7, 5, 6, 4, 4, 0, 0, 1, 1, 2, 5]) = true := by decide +kernel
theorem seed45 : SeedOK 17 4 10 3 5 (PathAudit.seq [3, 3, 6, 6, 4, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 5]) = true := by decide +kernel
theorem seed46 : SeedOK 16 4 10 4 3 (PathAudit.seq [4, 2, 5, 5, 3, 6, 6, 7, 7, 4, 0, 0, 1, 1, 2, 3]) = true := by decide +kernel
theorem seed47 : SeedOK 17 4 11 2 6 (PathAudit.seq [2, 3, 3, 4, 5, 5, 7, 6, 8, 7, 4, 0, 0, 1, 1, 2, 6]) = true := by decide +kernel
theorem seed48 : SeedOK 19 4 12 3 6 (PathAudit.seq [3, 3, 4, 6, 7, 4, 5, 7, 8, 8, 9, 5, 0, 0, 1, 1, 2, 2, 6]) = true := by decide +kernel
theorem seed49 : SeedOK 18 4 12 3 5 (PathAudit.seq [3, 2, 4, 6, 5, 3, 6, 7, 7, 8, 8, 4, 0, 0, 1, 1, 2, 5]) = true := by decide +kernel
theorem seed50 : SeedOK 19 4 13 3 6 (PathAudit.seq [3, 3, 2, 5, 5, 4, 7, 6, 8, 7, 9, 8, 4, 0, 0, 1, 1, 2, 6]) = true := by decide +kernel
theorem seed51 : SeedOK 21 4 14 3 7 (PathAudit.seq [3, 3, 4, 4, 6, 7, 5, 6, 8, 8, 9, 9, 10, 5, 0, 0, 1, 1, 2, 2, 7]) = true := by decide +kernel
theorem seed52 : SeedOK 20 4 14 3 6 (PathAudit.seq [3, 2, 4, 3, 6, 5, 5, 7, 7, 8, 8, 9, 9, 4, 0, 0, 1, 1, 2, 6]) = true := by decide +kernel
theorem seed53 : SeedOK 21 4 15 3 7 (PathAudit.seq [3, 4, 2, 3, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 4, 0, 0, 1, 1, 2, 7]) = true := by decide +kernel
theorem seed54 : SeedOK 23 4 16 3 8 (PathAudit.seq [3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 9, 9, 10, 10, 11, 5, 0, 0, 1, 1, 2, 2, 8]) = true := by decide +kernel
theorem seed55 : SeedOK 23 4 17 3 8 (PathAudit.seq [3, 4, 2, 3, 5, 6, 6, 7, 7, 8, 9, 9, 10, 10, 11, 5, 4, 0, 0, 1, 1, 2, 8]) = true := by decide +kernel
theorem seed56 : SeedOK 25 4 2 5 7 (PathAudit.seq [5, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 12, 11, 11, 10, 10, 9, 9, 7, 8, 6, 6, 4, 7]) = true := by decide +kernel
theorem seed57 : SeedOK 25 4 19 5 7 (PathAudit.seq [5, 5, 3, 4, 2, 3, 8, 6, 6, 7, 9, 8, 10, 9, 11, 10, 12, 11, 4, 0, 0, 1, 1, 2, 7]) = true := by decide +kernel
theorem seed58 : SeedOK 27 4 2 5 8 (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 13, 12, 12, 11, 11, 10, 10, 8, 9, 7, 8]) = true := by decide +kernel
theorem seed59 : SeedOK 11 4 5 3 2 (PathAudit.seq [3, 3, 4, 4, 5, 0, 0, 1, 1, 2, 2]) = true := by decide +kernel
theorem seed60 : SeedOK 18 4 11 2 6 (PathAudit.seq [2, 3, 3, 4, 5, 5, 8, 8, 7, 7, 4, 0, 0, 1, 1, 2, 6, 6]) = true := by decide +kernel
theorem seed61 : SeedOK 12 4 5 2 3 (PathAudit.seq [2, 5, 5, 4, 4, 0, 0, 1, 1, 2, 3, 3]) = true := by decide +kernel
theorem seed62 : SeedOK 17 4 9 2 6 (PathAudit.seq [2, 3, 3, 5, 7, 6, 8, 7, 4, 0, 0, 1, 1, 2, 5, 4, 6]) = true := by decide +kernel
theorem seed63 : SeedOK 19 4 11 2 7 (PathAudit.seq [2, 3, 3, 4, 5, 5, 9, 8, 8, 7, 4, 0, 0, 1, 1, 2, 6, 6, 7]) = true := by decide +kernel
theorem seed64 : SeedOK 15 4 7 5 2 (PathAudit.seq [5, 3, 6, 5, 7, 6, 4, 0, 0, 1, 1, 2, 3, 4, 2]) = true := by decide +kernel
theorem seed65 : SeedOK 15 4 6 3 4 (PathAudit.seq [3, 3, 7, 6, 6, 5, 0, 0, 1, 1, 2, 2, 5, 4, 4]) = true := by decide +kernel
theorem seed66 : SeedOK 17 4 8 3 5 (PathAudit.seq [3, 6, 6, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 4, 3, 5]) = true := by decide +kernel
theorem seed67 : SeedOK 16 4 7 2 5 (PathAudit.seq [2, 3, 3, 4, 5, 6, 4, 0, 0, 1, 1, 2, 6, 7, 7, 5]) = true := by decide +kernel
theorem seed68 : SeedOK 18 4 9 2 6 (PathAudit.seq [2, 3, 3, 5, 8, 8, 7, 7, 4, 0, 0, 1, 1, 2, 5, 4, 6, 6]) = true := by decide +kernel
theorem seed69 : SeedOK 20 4 11 2 7 (PathAudit.seq [2, 3, 3, 4, 5, 8, 8, 9, 9, 6, 4, 0, 0, 1, 1, 2, 6, 5, 7, 7]) = true := by decide +kernel
theorem seed70 : SeedOK 14 4 5 3 3 (PathAudit.seq [3, 6, 6, 5, 5, 0, 0, 1, 1, 2, 2, 4, 4, 3]) = true := by decide +kernel
theorem seed71 : SeedOK 16 4 6 3 4 (PathAudit.seq [3, 3, 6, 7, 7, 5, 0, 0, 1, 1, 2, 2, 5, 6, 4, 4]) = true := by decide +kernel
theorem seed72 : SeedOK 17 4 7 2 6 (PathAudit.seq [2, 5, 7, 6, 8, 7, 4, 0, 0, 1, 1, 2, 3, 3, 5, 4, 6]) = true := by decide +kernel
theorem seed73 : SeedOK 19 4 9 2 7 (PathAudit.seq [2, 3, 3, 4, 8, 6, 5, 5, 4, 0, 0, 1, 1, 2, 6, 7, 9, 8, 7]) = true := by decide +kernel
theorem seed74 : SeedOK 15 4 5 5 2 (PathAudit.seq [5, 6, 7, 5, 4, 0, 0, 1, 1, 2, 6, 4, 3, 3, 2]) = true := by decide +kernel
theorem seed75 : SeedOK 19 4 8 3 6 (PathAudit.seq [3, 3, 4, 4, 5, 6, 7, 5, 0, 0, 1, 1, 2, 2, 8, 7, 9, 8, 6]) = true := by decide +kernel
theorem seed76 : SeedOK 21 4 10 3 7 (PathAudit.seq [3, 3, 4, 6, 8, 8, 9, 9, 10, 5, 0, 0, 1, 1, 2, 2, 6, 7, 5, 4, 7]) = true := by decide +kernel
theorem seed77 : SeedOK 18 4 7 2 6 (PathAudit.seq [2, 5, 8, 8, 7, 7, 4, 0, 0, 1, 1, 2, 3, 3, 5, 4, 6, 6]) = true := by decide +kernel
theorem seed78 : SeedOK 20 4 9 2 7 (PathAudit.seq [2, 3, 3, 5, 6, 8, 7, 6, 4, 0, 0, 1, 1, 2, 5, 4, 8, 9, 9, 7]) = true := by decide +kernel
theorem seed79 : SeedOK 14 4 3 3 3 (PathAudit.seq [3, 5, 4, 0, 0, 1, 1, 2, 5, 6, 6, 4, 2, 3]) = true := by decide +kernel
theorem seed80 : SeedOK 14 4 2 4 2 (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) = true := by decide +kernel
theorem seed81 : SeedOK 23 4 10 3 8 (PathAudit.seq [3, 3, 4, 8, 9, 9, 10, 10, 11, 5, 0, 0, 1, 1, 2, 2, 6, 4, 5, 6, 7, 7, 8]) = true := by decide +kernel
theorem seed82 : SeedOK 16 4 3 4 3 (PathAudit.seq [4, 6, 5, 0, 0, 1, 1, 2, 2, 4, 3, 5, 7, 7, 6, 3]) = true := by decide +kernel
theorem seed83 : SeedOK 16 4 2 4 3 (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 2, 3, 3]) = true := by decide +kernel
theorem seed84 : SeedOK 17 4 2 5 3 (PathAudit.seq [5, 4, 0, 0, 1, 1, 2, 6, 8, 7, 6, 5, 7, 3, 4, 2, 3]) = true := by decide +kernel
theorem seed85 : SeedOK 18 4 2 4 4 (PathAudit.seq [4, 5, 0, 0, 1, 1, 2, 2, 8, 8, 7, 7, 6, 6, 5, 3, 3, 4]) = true := by decide +kernel
theorem seed86 : SeedOK 19 4 2 5 4 (PathAudit.seq [5, 6, 0, 0, 1, 1, 2, 2, 3, 5, 7, 7, 8, 8, 9, 4, 6, 3, 4]) = true := by decide +kernel
theorem seed87 : SeedOK 20 4 2 4 5 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 9, 9, 8, 8, 6, 7, 5]) = true := by decide +kernel
theorem seed88 : SeedOK 21 4 2 6 4 (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) = true := by decide +kernel
theorem seed89 : SeedOK 22 4 2 4 6 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 10, 10, 9, 9, 8, 7, 5, 8, 6]) = true := by decide +kernel
theorem seed90 : SeedOK 23 4 2 5 6 (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 10, 11, 9, 10, 6, 7, 8, 9, 5, 4, 4, 6]) = true := by decide +kernel
theorem row0_0 (l r : Nat) (h : l=0) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 5 0 0 2 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 6 0 0 2 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2]) seed1 <;> omega
theorem row0_1 (l r : Nat) (h : l=1) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h10 : r=l+9
    · apply useBlock 16 1 4 3 ((l-1)/2) ((r-10)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) seed2 <;> omega
    by_cases h12 : r=l+11
    · apply useBlock 18 1 4 4 ((l-1)/2) ((r-12)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 8, 8, 5, 5, 6, 6, 2, 3, 3, 4]) seed3 <;> omega
    by_cases h14 : r=l+13
    · apply useBlock 20 1 4 5 ((l-1)/2) ((r-14)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 9, 9, 8, 8, 7, 7, 6, 6, 3, 4, 2, 3, 5, 5]) seed4 <;> omega
    by_cases h16 : r=l+15
    · apply useBlock 22 1 4 6 ((l-1)/2) ((r-16)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 10, 10, 9, 9, 8, 8, 7, 7, 6, 5, 5, 4, 3, 3, 2, 6]) seed5 <;> omega
    by_cases h18 : r=l+17
    · apply useBlock 24 1 4 7 ((l-1)/2) ((r-18)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 10, 11, 11, 9, 9, 10, 7, 8, 8, 6, 5, 5, 3, 4, 2, 3, 6, 7]) seed6 <;> omega
    apply useBlock 16 1 4 3 ((l-1)/2) ((r-10)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) seed2 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h9 : r=l+8
    · apply useBlock 15 1 4 3 ((l-1)/2) ((r-9)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 6, 6, 5, 5, 3, 2, 4, 3]) seed7 <;> omega
    by_cases h11 : r=l+10
    · apply useBlock 17 1 5 3 ((l-1)/2) ((r-11)/2) (PathAudit.seq [5, 0, 0, 1, 1, 2, 2, 7, 8, 6, 7, 5, 6, 4, 4, 3, 3]) seed8 <;> omega
    by_cases h13 : r=l+12
    · apply useBlock 19 1 4 5 ((l-1)/2) ((r-13)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 9, 8, 8, 7, 7, 6, 6, 3, 2, 4, 3, 5, 5]) seed9 <;> omega
    by_cases h15 : r=l+14
    · apply useBlock 21 1 4 6 ((l-1)/2) ((r-15)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 10, 9, 9, 8, 8, 7, 7, 6, 5, 5, 3, 4, 2, 3, 6]) seed10 <;> omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem row0_2 (l r : Nat) (h : l=2) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h8 : r=l+6
    · apply useBlock 15 2 3 4 ((l-2)/2) ((r-8)/2) (PathAudit.seq [3, 4, 0, 0, 1, 1, 2, 3, 5, 5, 6, 6, 7, 2, 4]) seed12 <;> omega
    by_cases h10 : r=l+8
    · apply useBlock 17 2 3 5 ((l-2)/2) ((r-10)/2) (PathAudit.seq [3, 5, 0, 0, 1, 1, 2, 2, 4, 3, 8, 7, 7, 6, 6, 4, 5]) seed13 <;> omega
    by_cases h12 : r=l+10
    · apply useBlock 19 2 3 6 ((l-2)/2) ((r-12)/2) (PathAudit.seq [3, 5, 0, 0, 1, 1, 2, 2, 4, 3, 9, 8, 8, 7, 7, 6, 5, 4, 6]) seed14 <;> omega
    by_cases h14 : r=l+12
    · apply useBlock 21 2 3 7 ((l-2)/2) ((r-14)/2) (PathAudit.seq [3, 5, 0, 0, 1, 1, 2, 2, 4, 3, 9, 9, 10, 7, 8, 8, 6, 4, 5, 6, 7]) seed15 <;> omega
    apply useBlock 15 2 3 4 ((l-2)/2) ((r-8)/2) (PathAudit.seq [3, 4, 0, 0, 1, 1, 2, 3, 5, 5, 6, 6, 7, 2, 4]) seed12 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h9 : r=l+7
    · apply useBlock 16 2 3 4 ((l-2)/2) ((r-9)/2) (PathAudit.seq [3, 5, 0, 0, 1, 1, 2, 2, 4, 3, 7, 7, 6, 6, 5, 4]) seed16 <;> omega
    by_cases h11 : r=l+9
    · apply useBlock 18 2 3 5 ((l-2)/2) ((r-11)/2) (PathAudit.seq [3, 4, 0, 0, 1, 1, 2, 3, 7, 8, 8, 6, 5, 7, 6, 2, 4, 5]) seed17 <;> omega
    apply useBlock 12 2 3 2 ((l-2)/2) ((r-5)/2) (PathAudit.seq [3, 4, 0, 0, 1, 1, 2, 3, 5, 5, 4, 2]) seed18 <;> omega
theorem row0_3 (l r : Nat) (h : l=3) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h8 : r=l+5
    · apply useBlock 16 3 3 4 ((l-3)/2) ((r-8)/2) (PathAudit.seq [3, 5, 6, 0, 0, 1, 1, 2, 2, 3, 4, 6, 7, 7, 5, 4]) seed19 <;> omega
    by_cases h10 : r=l+7
    · apply useBlock 18 3 2 6 ((l-3)/2) ((r-10)/2) (PathAudit.seq [2, 5, 4, 0, 0, 1, 1, 2, 3, 3, 5, 8, 8, 7, 7, 4, 6, 6]) seed20 <;> omega
    apply useBlock 14 3 2 4 ((l-3)/2) ((r-6)/2) (PathAudit.seq [2, 5, 4, 0, 0, 1, 1, 2, 3, 3, 5, 6, 6, 4]) seed21 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h7 : r=l+4
    · apply useBlock 15 3 3 4 ((l-3)/2) ((r-7)/2) (PathAudit.seq [3, 4, 6, 0, 0, 1, 1, 2, 2, 3, 5, 6, 7, 5, 4]) seed22 <;> omega
    by_cases h9 : r=l+6
    · apply useBlock 17 3 2 6 ((l-3)/2) ((r-9)/2) (PathAudit.seq [2, 5, 4, 0, 0, 1, 1, 2, 3, 3, 5, 7, 8, 6, 7, 4, 6]) seed23 <;> omega
    by_cases h11 : r=l+8
    · apply useBlock 19 3 2 7 ((l-3)/2) ((r-11)/2) (PathAudit.seq [2, 5, 4, 0, 0, 1, 1, 2, 3, 3, 5, 8, 9, 7, 8, 6, 6, 4, 7]) seed24 <;> omega
    by_cases h13 : r=l+10
    · apply useBlock 21 3 2 8 ((l-3)/2) ((r-13)/2) (PathAudit.seq [2, 5, 4, 0, 0, 1, 1, 2, 3, 3, 5, 8, 9, 9, 10, 6, 6, 4, 7, 7, 8]) seed25 <;> omega
    apply useBlock 15 3 3 4 ((l-3)/2) ((r-7)/2) (PathAudit.seq [3, 4, 6, 0, 0, 1, 1, 2, 2, 3, 5, 6, 7, 5, 4]) seed22 <;> omega
theorem row0_4 (l r : Nat) (h : l=4) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h6 : r=l+2
    · apply useBlock 15 4 4 3 ((l-4)/2) ((r-6)/2) (PathAudit.seq [4, 2, 5, 4, 0, 0, 1, 1, 2, 3, 7, 6, 6, 5, 3]) seed26 <;> omega
    by_cases h8 : r=l+4
    · apply useBlock 17 4 3 5 ((l-4)/2) ((r-8)/2) (PathAudit.seq [3, 4, 7, 5, 0, 0, 1, 1, 2, 2, 4, 6, 8, 7, 6, 3, 5]) seed27 <;> omega
    by_cases h10 : r=l+6
    · apply useBlock 19 4 3 6 ((l-4)/2) ((r-10)/2) (PathAudit.seq [3, 6, 8, 5, 0, 0, 1, 1, 2, 2, 4, 3, 5, 7, 9, 8, 7, 4, 6]) seed28 <;> omega
    by_cases h12 : r=l+8
    · apply useBlock 21 4 3 7 ((l-4)/2) ((r-12)/2) (PathAudit.seq [3, 3, 8, 5, 0, 0, 1, 1, 2, 2, 5, 4, 4, 6, 6, 9, 10, 8, 9, 7, 7]) seed29 <;> omega
    by_cases h14 : r=l+10
    · apply useBlock 23 4 3 8 ((l-4)/2) ((r-14)/2) (PathAudit.seq [3, 8, 10, 5, 0, 0, 1, 1, 2, 2, 4, 3, 5, 4, 6, 6, 7, 7, 9, 10, 11, 9, 8]) seed30 <;> omega
    apply useBlock 15 4 4 3 ((l-4)/2) ((r-6)/2) (PathAudit.seq [4, 2, 5, 4, 0, 0, 1, 1, 2, 3, 7, 6, 6, 5, 3]) seed26 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h7 : r=l+3
    · apply useBlock 16 4 3 4 ((l-4)/2) ((r-7)/2) (PathAudit.seq [3, 3, 6, 5, 0, 0, 1, 1, 2, 2, 5, 7, 7, 6, 4, 4]) seed31 <;> omega
    by_cases h9 : r=l+5
    · apply useBlock 18 4 3 5 ((l-4)/2) ((r-9)/2) (PathAudit.seq [3, 6, 7, 4, 0, 0, 1, 1, 2, 3, 4, 2, 6, 8, 8, 7, 5, 5]) seed32 <;> omega
    apply useBlock 12 4 3 2 ((l-4)/2) ((r-3)/2) (PathAudit.seq [3, 5, 5, 4, 0, 0, 1, 1, 2, 3, 4, 2]) seed33 <;> omega
theorem row0_5 (l r : Nat) (h : l=5) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h5 : r=l+0
    · apply useBlock 15 5 2 5 ((l-5)/2) ((r-5)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2, 7, 6, 6, 5, 5]) seed35 <;> omega
    apply useBlock 11 5 2 3 ((l-5)/2) ((r-1)/2) (PathAudit.seq [2, 4, 5, 3, 4, 0, 0, 1, 1, 2, 3]) seed36 <;> omega
theorem row0_6 (l r : Nat) (h : l=6) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h6 : r=l+0
    · apply useBlock 17 6 3 5 ((l-6)/2) ((r-6)/2) (PathAudit.seq [3, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 4, 6, 6, 3, 5]) seed37 <;> omega
    apply useBlock 5 0 0 2 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h7 : r=l+1
    · apply useBlock 18 6 3 5 ((l-6)/2) ((r-7)/2) (PathAudit.seq [3, 2, 4, 3, 5, 4, 0, 0, 1, 1, 2, 8, 8, 7, 7, 6, 6, 5]) seed38 <;> omega
    apply useBlock 6 0 0 2 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2]) seed1 <;> omega
theorem row0_7 (l r : Nat) (h : l=7) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 12 7 3 2 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 2, 3, 5, 5, 4, 0, 0, 1, 1, 2]) seed39 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h7 : r=l+0
    · apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
    apply useBlock 15 7 2 5 ((l-7)/2) ((r-3)/2) (PathAudit.seq [2, 4, 7, 6, 6, 3, 4, 0, 0, 1, 1, 2, 3, 5, 5]) seed40 <;> omega
theorem row0_8 (l r : Nat) (h : l=8) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h8 : r=l+0
    · apply useBlock 21 8 3 7 ((l-8)/2) ((r-8)/2) (PathAudit.seq [3, 3, 8, 8, 9, 9, 10, 5, 0, 0, 1, 1, 2, 2, 5, 4, 4, 6, 6, 7, 7]) seed41 <;> omega
    apply useBlock 5 0 0 2 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 14 8 3 3 ((l-8)/2) ((r-1)/2) (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) seed42 <;> omega
theorem row0_9 (l r : Nat) (h : l=9) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 16 9 2 5 ((l-9)/2) ((r-2)/2) (PathAudit.seq [2, 3, 3, 4, 5, 7, 7, 6, 4, 0, 0, 1, 1, 2, 6, 5]) seed43 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 15 9 2 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [2, 3, 3, 6, 7, 5, 6, 4, 4, 0, 0, 1, 1, 2, 5]) seed44 <;> omega
theorem row0_10 (l r : Nat) (h : l=10) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 17 10 3 5 ((l-10)/2) ((r-2)/2) (PathAudit.seq [3, 3, 6, 6, 4, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 5]) seed45 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 16 10 4 3 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 2, 5, 5, 3, 6, 6, 7, 7, 4, 0, 0, 1, 1, 2, 3]) seed46 <;> omega
theorem row0_11 (l r : Nat) (h : l=11) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 17 11 2 6 ((l-11)/2) ((r-1)/2) (PathAudit.seq [2, 3, 3, 4, 5, 5, 7, 6, 8, 7, 4, 0, 0, 1, 1, 2, 6]) seed47 <;> omega
theorem row0_12 (l r : Nat) (h : l=12) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 19 12 3 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [3, 3, 4, 6, 7, 4, 5, 7, 8, 8, 9, 5, 0, 0, 1, 1, 2, 2, 6]) seed48 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 18 12 3 5 ((l-12)/2) ((r-1)/2) (PathAudit.seq [3, 2, 4, 6, 5, 3, 6, 7, 7, 8, 8, 4, 0, 0, 1, 1, 2, 5]) seed49 <;> omega
theorem row0_13 (l r : Nat) (h : l=13) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 19 13 3 6 ((l-13)/2) ((r-1)/2) (PathAudit.seq [3, 3, 2, 5, 5, 4, 7, 6, 8, 7, 9, 8, 4, 0, 0, 1, 1, 2, 6]) seed50 <;> omega
theorem row0_14 (l r : Nat) (h : l=14) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 14 3 7 ((l-14)/2) ((r-2)/2) (PathAudit.seq [3, 3, 4, 4, 6, 7, 5, 6, 8, 8, 9, 9, 10, 5, 0, 0, 1, 1, 2, 2, 7]) seed51 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 20 14 3 6 ((l-14)/2) ((r-1)/2) (PathAudit.seq [3, 2, 4, 3, 6, 5, 5, 7, 7, 8, 8, 9, 9, 4, 0, 0, 1, 1, 2, 6]) seed52 <;> omega
theorem row0_15 (l r : Nat) (h : l=15) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 21 15 3 7 ((l-15)/2) ((r-1)/2) (PathAudit.seq [3, 4, 2, 3, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 4, 0, 0, 1, 1, 2, 7]) seed53 <;> omega
theorem row0_16 (l r : Nat) (h : l=16) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 23 16 3 8 ((l-16)/2) ((r-2)/2) (PathAudit.seq [3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 9, 9, 10, 10, 11, 5, 0, 0, 1, 1, 2, 2, 8]) seed54 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 14 8 3 3 ((l-8)/2) ((r-1)/2) (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) seed42 <;> omega
theorem row0_17 (l r : Nat) (h : l=17) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 23 17 3 8 ((l-17)/2) ((r-1)/2) (PathAudit.seq [3, 4, 2, 3, 5, 6, 6, 7, 7, 8, 9, 9, 10, 10, 11, 5, 4, 0, 0, 1, 1, 2, 8]) seed55 <;> omega
theorem row0_18 (l r : Nat) (h : l=18) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h18 : r=l+0
    · apply useBlock 25 2 5 7 ((l-2)/2) ((r-18)/2) (PathAudit.seq [5, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 12, 11, 11, 10, 10, 9, 9, 7, 8, 6, 6, 4, 7]) seed56 <;> omega
    apply useBlock 5 0 0 2 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 14 8 3 3 ((l-8)/2) ((r-1)/2) (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) seed42 <;> omega
theorem row0_19 (l r : Nat) (h : l=19) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 25 19 5 7 ((l-19)/2) ((r-1)/2) (PathAudit.seq [5, 5, 3, 4, 2, 3, 8, 6, 6, 7, 9, 8, 10, 9, 11, 10, 12, 11, 4, 0, 0, 1, 1, 2, 7]) seed57 <;> omega
theorem row0_20 (l r : Nat) (h : l=20) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h20 : r=l+0
    · apply useBlock 27 2 5 8 ((l-2)/2) ((r-20)/2) (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 13, 12, 12, 11, 11, 10, 10, 8, 9, 7, 8]) seed58 <;> omega
    apply useBlock 5 0 0 2 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 14 8 3 3 ((l-8)/2) ((r-1)/2) (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) seed42 <;> omega
theorem row0_21 (l r : Nat) (h : l=21) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 15 9 2 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [2, 3, 3, 6, 7, 5, 6, 4, 4, 0, 0, 1, 1, 2, 5]) seed44 <;> omega
theorem row0_22 (l r : Nat) (h : l=22) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 17 10 3 5 ((l-10)/2) ((r-2)/2) (PathAudit.seq [3, 3, 6, 6, 4, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 5]) seed45 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 14 8 3 3 ((l-8)/2) ((r-1)/2) (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) seed42 <;> omega
theorem row0_23 (l r : Nat) (h : l=23) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 15 9 2 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [2, 3, 3, 6, 7, 5, 6, 4, 4, 0, 0, 1, 1, 2, 5]) seed44 <;> omega
theorem row0_24 (l r : Nat) (h : l=24) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 17 10 3 5 ((l-10)/2) ((r-2)/2) (PathAudit.seq [3, 3, 6, 6, 4, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 5]) seed45 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 14 8 3 3 ((l-8)/2) ((r-1)/2) (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) seed42 <;> omega
theorem row0_25 (l r : Nat) (h : l=25) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 15 9 2 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [2, 3, 3, 6, 7, 5, 6, 4, 4, 0, 0, 1, 1, 2, 5]) seed44 <;> omega
theorem row0_26 (l r : Nat) (h : l=26) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 17 10 3 5 ((l-10)/2) ((r-2)/2) (PathAudit.seq [3, 3, 6, 6, 4, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 5]) seed45 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 14 8 3 3 ((l-8)/2) ((r-1)/2) (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) seed42 <;> omega
theorem row0_27 (l r : Nat) (h : l=27) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 15 9 2 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [2, 3, 3, 6, 7, 5, 6, 4, 4, 0, 0, 1, 1, 2, 5]) seed44 <;> omega
theorem row0_28 (l r : Nat) (h : l=28) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 17 10 3 5 ((l-10)/2) ((r-2)/2) (PathAudit.seq [3, 3, 6, 6, 4, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 5]) seed45 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 14 8 3 3 ((l-8)/2) ((r-1)/2) (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) seed42 <;> omega
theorem row0_29 (l r : Nat) (h : l=29) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 15 9 2 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [2, 3, 3, 6, 7, 5, 6, 4, 4, 0, 0, 1, 1, 2, 5]) seed44 <;> omega
theorem row0_30 (l r : Nat) (h : l=30) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 17 10 3 5 ((l-10)/2) ((r-2)/2) (PathAudit.seq [3, 3, 6, 6, 4, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 5]) seed45 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 14 8 3 3 ((l-8)/2) ((r-1)/2) (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) seed42 <;> omega
theorem row0_31 (l r : Nat) (h : l=31) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 15 9 2 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [2, 3, 3, 6, 7, 5, 6, 4, 4, 0, 0, 1, 1, 2, 5]) seed44 <;> omega
theorem row0_32 (l r : Nat) (h : l=32) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 17 10 3 5 ((l-10)/2) ((r-2)/2) (PathAudit.seq [3, 3, 6, 6, 4, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 5]) seed45 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 14 8 3 3 ((l-8)/2) ((r-1)/2) (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) seed42 <;> omega
theorem row0_33 (l r : Nat) (h : l=33) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 15 9 2 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [2, 3, 3, 6, 7, 5, 6, 4, 4, 0, 0, 1, 1, 2, 5]) seed44 <;> omega
theorem row0_34 (l r : Nat) (h : l=34) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 17 10 3 5 ((l-10)/2) ((r-2)/2) (PathAudit.seq [3, 3, 6, 6, 4, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 5]) seed45 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 14 8 3 3 ((l-8)/2) ((r-1)/2) (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) seed42 <;> omega
theorem row0_35 (l r : Nat) (h : l=35) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 15 9 2 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [2, 3, 3, 6, 7, 5, 6, 4, 4, 0, 0, 1, 1, 2, 5]) seed44 <;> omega
theorem row0_36 (l r : Nat) (h : l=36) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 17 10 3 5 ((l-10)/2) ((r-2)/2) (PathAudit.seq [3, 3, 6, 6, 4, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 5]) seed45 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 14 8 3 3 ((l-8)/2) ((r-1)/2) (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) seed42 <;> omega
theorem row0_37 (l r : Nat) (h : l=37) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 15 9 2 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [2, 3, 3, 6, 7, 5, 6, 4, 4, 0, 0, 1, 1, 2, 5]) seed44 <;> omega
theorem row0_38 (l r : Nat) (h : l=38) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 17 10 3 5 ((l-10)/2) ((r-2)/2) (PathAudit.seq [3, 3, 6, 6, 4, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 5]) seed45 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 14 8 3 3 ((l-8)/2) ((r-1)/2) (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) seed42 <;> omega
theorem row0_39 (l r : Nat) (h : l=39) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 15 9 2 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [2, 3, 3, 6, 7, 5, 6, 4, 4, 0, 0, 1, 1, 2, 5]) seed44 <;> omega
theorem row0_40 (l r : Nat) (h : 40≤l ∧ l%2=0) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 17 10 3 5 ((l-10)/2) ((r-2)/2) (PathAudit.seq [3, 3, 6, 6, 4, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 5]) seed45 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 14 8 3 3 ((l-8)/2) ((r-1)/2) (PathAudit.seq [3, 5, 4, 2, 5, 6, 6, 4, 0, 0, 1, 1, 2, 3]) seed42 <;> omega
theorem row0_41 (l r : Nat) (h : 40≤l ∧ l%2=1) (le : l≤r) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 15 9 2 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [2, 3, 3, 6, 7, 5, 6, 4, 4, 0, 0, 1, 1, 2, 5]) seed44 <;> omega
theorem row1_0 (l r : Nat) (h : r=0) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 5 0 0 2 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 10 5 2 2 ((l-5)/2) ((r-0)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2]) seed34 <;> omega
theorem row1_1 (l r : Nat) (h : r=1) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 6 0 0 2 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h9 : l=r+8
    · apply useBlock 15 9 2 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [2, 3, 3, 6, 7, 5, 6, 4, 4, 0, 0, 1, 1, 2, 5]) seed44 <;> omega
    apply useBlock 11 5 3 2 ((l-5)/2) ((r-1)/2) (PathAudit.seq [3, 3, 4, 4, 5, 0, 0, 1, 1, 2, 2]) seed59 <;> omega
theorem row1_2 (l r : Nat) (h : r=2) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 5 0 0 2 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h9 : l=r+7
    · apply useBlock 16 9 2 5 ((l-9)/2) ((r-2)/2) (PathAudit.seq [2, 3, 3, 4, 5, 7, 7, 6, 4, 0, 0, 1, 1, 2, 6, 5]) seed43 <;> omega
    by_cases h11 : l=r+9
    · apply useBlock 18 11 2 6 ((l-11)/2) ((r-2)/2) (PathAudit.seq [2, 3, 3, 4, 5, 5, 8, 8, 7, 7, 4, 0, 0, 1, 1, 2, 6, 6]) seed60 <;> omega
    apply useBlock 12 5 2 3 ((l-5)/2) ((r-2)/2) (PathAudit.seq [2, 5, 5, 4, 4, 0, 0, 1, 1, 2, 3, 3]) seed61 <;> omega
theorem row1_3 (l r : Nat) (h : r=3) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 6 0 0 2 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h7 : l=r+4
    · apply useBlock 15 7 2 5 ((l-7)/2) ((r-3)/2) (PathAudit.seq [2, 4, 7, 6, 6, 3, 4, 0, 0, 1, 1, 2, 3, 5, 5]) seed40 <;> omega
    by_cases h9 : l=r+6
    · apply useBlock 17 9 2 6 ((l-9)/2) ((r-3)/2) (PathAudit.seq [2, 3, 3, 5, 7, 6, 8, 7, 4, 0, 0, 1, 1, 2, 5, 4, 6]) seed62 <;> omega
    by_cases h11 : l=r+8
    · apply useBlock 19 11 2 7 ((l-11)/2) ((r-3)/2) (PathAudit.seq [2, 3, 3, 4, 5, 5, 9, 8, 8, 7, 4, 0, 0, 1, 1, 2, 6, 6, 7]) seed63 <;> omega
    apply useBlock 15 7 5 2 ((l-7)/2) ((r-3)/2) (PathAudit.seq [5, 3, 6, 5, 7, 6, 4, 0, 0, 1, 1, 2, 3, 4, 2]) seed64 <;> omega
theorem row1_4 (l r : Nat) (h : r=4) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h6 : l=r+2
    · apply useBlock 15 6 3 4 ((l-6)/2) ((r-4)/2) (PathAudit.seq [3, 3, 7, 6, 6, 5, 0, 0, 1, 1, 2, 2, 5, 4, 4]) seed65 <;> omega
    by_cases h8 : l=r+4
    · apply useBlock 17 8 3 5 ((l-8)/2) ((r-4)/2) (PathAudit.seq [3, 6, 6, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 4, 3, 5]) seed66 <;> omega
    apply useBlock 5 0 0 2 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h7 : l=r+3
    · apply useBlock 16 7 2 5 ((l-7)/2) ((r-4)/2) (PathAudit.seq [2, 3, 3, 4, 5, 6, 4, 0, 0, 1, 1, 2, 6, 7, 7, 5]) seed67 <;> omega
    by_cases h9 : l=r+5
    · apply useBlock 18 9 2 6 ((l-9)/2) ((r-4)/2) (PathAudit.seq [2, 3, 3, 5, 8, 8, 7, 7, 4, 0, 0, 1, 1, 2, 5, 4, 6, 6]) seed68 <;> omega
    by_cases h11 : l=r+7
    · apply useBlock 20 11 2 7 ((l-11)/2) ((r-4)/2) (PathAudit.seq [2, 3, 3, 4, 5, 8, 8, 9, 9, 6, 4, 0, 0, 1, 1, 2, 6, 5, 7, 7]) seed69 <;> omega
    apply useBlock 14 5 3 3 ((l-5)/2) ((r-4)/2) (PathAudit.seq [3, 6, 6, 5, 5, 0, 0, 1, 1, 2, 2, 4, 4, 3]) seed70 <;> omega
theorem row1_5 (l r : Nat) (h : r=5) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h6 : l=r+1
    · apply useBlock 16 6 3 4 ((l-6)/2) ((r-5)/2) (PathAudit.seq [3, 3, 6, 7, 7, 5, 0, 0, 1, 1, 2, 2, 5, 6, 4, 4]) seed71 <;> omega
    apply useBlock 12 2 3 2 ((l-2)/2) ((r-5)/2) (PathAudit.seq [3, 4, 0, 0, 1, 1, 2, 3, 5, 5, 4, 2]) seed18 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h5 : l=r+0
    · apply useBlock 15 5 2 5 ((l-5)/2) ((r-5)/2) (PathAudit.seq [2, 3, 3, 4, 4, 0, 0, 1, 1, 2, 7, 6, 6, 5, 5]) seed35 <;> omega
    by_cases h7 : l=r+2
    · apply useBlock 17 7 2 6 ((l-7)/2) ((r-5)/2) (PathAudit.seq [2, 5, 7, 6, 8, 7, 4, 0, 0, 1, 1, 2, 3, 3, 5, 4, 6]) seed72 <;> omega
    by_cases h9 : l=r+4
    · apply useBlock 19 9 2 7 ((l-9)/2) ((r-5)/2) (PathAudit.seq [2, 3, 3, 4, 8, 6, 5, 5, 4, 0, 0, 1, 1, 2, 6, 7, 9, 8, 7]) seed73 <;> omega
    apply useBlock 15 5 5 2 ((l-5)/2) ((r-5)/2) (PathAudit.seq [5, 6, 7, 5, 4, 0, 0, 1, 1, 2, 6, 4, 3, 3, 2]) seed74 <;> omega
theorem row1_6 (l r : Nat) (h : r=6) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h6 : l=r+0
    · apply useBlock 17 6 3 5 ((l-6)/2) ((r-6)/2) (PathAudit.seq [3, 4, 7, 7, 8, 5, 0, 0, 1, 1, 2, 2, 4, 6, 6, 3, 5]) seed37 <;> omega
    by_cases h8 : l=r+2
    · apply useBlock 19 8 3 6 ((l-8)/2) ((r-6)/2) (PathAudit.seq [3, 3, 4, 4, 5, 6, 7, 5, 0, 0, 1, 1, 2, 2, 8, 7, 9, 8, 6]) seed75 <;> omega
    by_cases h10 : l=r+4
    · apply useBlock 21 10 3 7 ((l-10)/2) ((r-6)/2) (PathAudit.seq [3, 3, 4, 6, 8, 8, 9, 9, 10, 5, 0, 0, 1, 1, 2, 2, 6, 7, 5, 4, 7]) seed76 <;> omega
    apply useBlock 5 0 0 2 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h7 : l=r+1
    · apply useBlock 18 7 2 6 ((l-7)/2) ((r-6)/2) (PathAudit.seq [2, 5, 8, 8, 7, 7, 4, 0, 0, 1, 1, 2, 3, 3, 5, 4, 6, 6]) seed77 <;> omega
    by_cases h9 : l=r+3
    · apply useBlock 20 9 2 7 ((l-9)/2) ((r-6)/2) (PathAudit.seq [2, 3, 3, 5, 6, 8, 7, 6, 4, 0, 0, 1, 1, 2, 5, 4, 8, 9, 9, 7]) seed78 <;> omega
    apply useBlock 14 3 3 3 ((l-3)/2) ((r-6)/2) (PathAudit.seq [3, 5, 4, 0, 0, 1, 1, 2, 5, 6, 6, 4, 2, 3]) seed79 <;> omega
theorem row1_7 (l r : Nat) (h : r=7) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-7)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) seed80 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem row1_8 (l r : Nat) (h : r=8) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h8 : l=r+0
    · apply useBlock 21 8 3 7 ((l-8)/2) ((r-8)/2) (PathAudit.seq [3, 3, 8, 8, 9, 9, 10, 5, 0, 0, 1, 1, 2, 2, 5, 4, 4, 6, 6, 7, 7]) seed41 <;> omega
    by_cases h10 : l=r+2
    · apply useBlock 23 10 3 8 ((l-10)/2) ((r-8)/2) (PathAudit.seq [3, 3, 4, 8, 9, 9, 10, 10, 11, 5, 0, 0, 1, 1, 2, 2, 6, 4, 5, 6, 7, 7, 8]) seed81 <;> omega
    apply useBlock 15 2 3 4 ((l-2)/2) ((r-8)/2) (PathAudit.seq [3, 4, 0, 0, 1, 1, 2, 3, 5, 5, 6, 6, 7, 2, 4]) seed12 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h9 : l=r+1
    · apply useBlock 16 9 2 5 ((l-9)/2) ((r-2)/2) (PathAudit.seq [2, 3, 3, 4, 5, 7, 7, 6, 4, 0, 0, 1, 1, 2, 6, 5]) seed43 <;> omega
    apply useBlock 16 3 4 3 ((l-3)/2) ((r-8)/2) (PathAudit.seq [4, 6, 5, 0, 0, 1, 1, 2, 2, 4, 3, 5, 7, 7, 6, 3]) seed82 <;> omega
theorem row1_9 (l r : Nat) (h : r=9) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 16 2 4 3 ((l-2)/2) ((r-9)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 2, 3, 3]) seed83 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 15 1 4 3 ((l-1)/2) ((r-9)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 6, 6, 5, 5, 3, 2, 4, 3]) seed7 <;> omega
theorem row1_10 (l r : Nat) (h : r=10) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 17 2 5 3 ((l-2)/2) ((r-10)/2) (PathAudit.seq [5, 4, 0, 0, 1, 1, 2, 6, 8, 7, 6, 5, 7, 3, 4, 2, 3]) seed84 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 16 1 4 3 ((l-1)/2) ((r-10)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) seed2 <;> omega
theorem row1_11 (l r : Nat) (h : r=11) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 18 2 4 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [4, 5, 0, 0, 1, 1, 2, 2, 8, 8, 7, 7, 6, 6, 5, 3, 3, 4]) seed85 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 17 1 5 3 ((l-1)/2) ((r-11)/2) (PathAudit.seq [5, 0, 0, 1, 1, 2, 2, 7, 8, 6, 7, 5, 6, 4, 4, 3, 3]) seed8 <;> omega
theorem row1_12 (l r : Nat) (h : r=12) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 19 2 5 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [5, 6, 0, 0, 1, 1, 2, 2, 3, 5, 7, 7, 8, 8, 9, 4, 6, 3, 4]) seed86 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 18 1 4 4 ((l-1)/2) ((r-12)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 8, 8, 5, 5, 6, 6, 2, 3, 3, 4]) seed3 <;> omega
theorem row1_13 (l r : Nat) (h : r=13) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 20 2 4 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 9, 9, 8, 8, 6, 7, 5]) seed87 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 19 1 4 5 ((l-1)/2) ((r-13)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 9, 8, 8, 7, 7, 6, 6, 3, 2, 4, 3, 5, 5]) seed9 <;> omega
theorem row1_14 (l r : Nat) (h : r=14) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-14)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed88 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 20 1 4 5 ((l-1)/2) ((r-14)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 9, 9, 8, 8, 7, 7, 6, 6, 3, 4, 2, 3, 5, 5]) seed4 <;> omega
theorem row1_15 (l r : Nat) (h : r=15) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 22 2 4 6 ((l-2)/2) ((r-15)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 10, 10, 9, 9, 8, 7, 5, 8, 6]) seed89 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 21 1 4 6 ((l-1)/2) ((r-15)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 10, 9, 9, 8, 8, 7, 7, 6, 5, 5, 3, 4, 2, 3, 6]) seed10 <;> omega
theorem row1_16 (l r : Nat) (h : r=16) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 23 2 5 6 ((l-2)/2) ((r-16)/2) (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 10, 11, 9, 10, 6, 7, 8, 9, 5, 4, 4, 6]) seed90 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 22 1 4 6 ((l-1)/2) ((r-16)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 10, 10, 9, 9, 8, 8, 7, 7, 6, 5, 5, 4, 3, 3, 2, 6]) seed5 <;> omega
theorem row1_17 (l r : Nat) (h : r=17) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-7)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) seed80 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem row1_18 (l r : Nat) (h : r=18) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 25 2 5 7 ((l-2)/2) ((r-18)/2) (PathAudit.seq [5, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 12, 11, 11, 10, 10, 9, 9, 7, 8, 6, 6, 4, 7]) seed56 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 24 1 4 7 ((l-1)/2) ((r-18)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 10, 11, 11, 9, 9, 10, 7, 8, 8, 6, 5, 5, 3, 4, 2, 3, 6, 7]) seed6 <;> omega
theorem row1_19 (l r : Nat) (h : r=19) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-7)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) seed80 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem row1_20 (l r : Nat) (h : r=20) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 27 2 5 8 ((l-2)/2) ((r-20)/2) (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 13, 12, 12, 11, 11, 10, 10, 8, 9, 7, 8]) seed58 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 16 1 4 3 ((l-1)/2) ((r-10)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) seed2 <;> omega
theorem row1_21 (l r : Nat) (h : r=21) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-7)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) seed80 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem row1_22 (l r : Nat) (h : r=22) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 17 2 5 3 ((l-2)/2) ((r-10)/2) (PathAudit.seq [5, 4, 0, 0, 1, 1, 2, 6, 8, 7, 6, 5, 7, 3, 4, 2, 3]) seed84 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 16 1 4 3 ((l-1)/2) ((r-10)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) seed2 <;> omega
theorem row1_23 (l r : Nat) (h : r=23) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-7)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) seed80 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem row1_24 (l r : Nat) (h : r=24) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 17 2 5 3 ((l-2)/2) ((r-10)/2) (PathAudit.seq [5, 4, 0, 0, 1, 1, 2, 6, 8, 7, 6, 5, 7, 3, 4, 2, 3]) seed84 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 16 1 4 3 ((l-1)/2) ((r-10)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) seed2 <;> omega
theorem row1_25 (l r : Nat) (h : r=25) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-7)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) seed80 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem row1_26 (l r : Nat) (h : r=26) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 17 2 5 3 ((l-2)/2) ((r-10)/2) (PathAudit.seq [5, 4, 0, 0, 1, 1, 2, 6, 8, 7, 6, 5, 7, 3, 4, 2, 3]) seed84 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 16 1 4 3 ((l-1)/2) ((r-10)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) seed2 <;> omega
theorem row1_27 (l r : Nat) (h : r=27) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-7)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) seed80 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem row1_28 (l r : Nat) (h : r=28) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 17 2 5 3 ((l-2)/2) ((r-10)/2) (PathAudit.seq [5, 4, 0, 0, 1, 1, 2, 6, 8, 7, 6, 5, 7, 3, 4, 2, 3]) seed84 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 16 1 4 3 ((l-1)/2) ((r-10)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) seed2 <;> omega
theorem row1_29 (l r : Nat) (h : r=29) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-7)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) seed80 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem row1_30 (l r : Nat) (h : r=30) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 17 2 5 3 ((l-2)/2) ((r-10)/2) (PathAudit.seq [5, 4, 0, 0, 1, 1, 2, 6, 8, 7, 6, 5, 7, 3, 4, 2, 3]) seed84 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 16 1 4 3 ((l-1)/2) ((r-10)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) seed2 <;> omega
theorem row1_31 (l r : Nat) (h : r=31) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-7)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) seed80 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem row1_32 (l r : Nat) (h : r=32) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 17 2 5 3 ((l-2)/2) ((r-10)/2) (PathAudit.seq [5, 4, 0, 0, 1, 1, 2, 6, 8, 7, 6, 5, 7, 3, 4, 2, 3]) seed84 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 16 1 4 3 ((l-1)/2) ((r-10)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) seed2 <;> omega
theorem row1_33 (l r : Nat) (h : r=33) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-7)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) seed80 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem row1_34 (l r : Nat) (h : r=34) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 17 2 5 3 ((l-2)/2) ((r-10)/2) (PathAudit.seq [5, 4, 0, 0, 1, 1, 2, 6, 8, 7, 6, 5, 7, 3, 4, 2, 3]) seed84 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 16 1 4 3 ((l-1)/2) ((r-10)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) seed2 <;> omega
theorem row1_35 (l r : Nat) (h : r=35) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-7)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) seed80 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem row1_36 (l r : Nat) (h : r=36) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 17 2 5 3 ((l-2)/2) ((r-10)/2) (PathAudit.seq [5, 4, 0, 0, 1, 1, 2, 6, 8, 7, 6, 5, 7, 3, 4, 2, 3]) seed84 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 16 1 4 3 ((l-1)/2) ((r-10)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) seed2 <;> omega
theorem row1_37 (l r : Nat) (h : r=37) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-7)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) seed80 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem row1_38 (l r : Nat) (h : r=38) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 17 2 5 3 ((l-2)/2) ((r-10)/2) (PathAudit.seq [5, 4, 0, 0, 1, 1, 2, 6, 8, 7, 6, 5, 7, 3, 4, 2, 3]) seed84 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 16 1 4 3 ((l-1)/2) ((r-10)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) seed2 <;> omega
theorem row1_39 (l r : Nat) (h : r=39) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-7)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) seed80 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem row1_40 (l r : Nat) (h : 40≤r ∧ r%2=0) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 17 2 5 3 ((l-2)/2) ((r-10)/2) (PathAudit.seq [5, 4, 0, 0, 1, 1, 2, 6, 8, 7, 6, 5, 7, 3, 4, 2, 3]) seed84 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 16 1 4 3 ((l-1)/2) ((r-10)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 7, 7, 6, 6, 5, 5, 3, 4, 2, 3]) seed2 <;> omega
theorem row1_41 (l r : Nat) (h : 40≤r ∧ r%2=1) (le : r≤l) (lo : 10≤l+r) : Fits (l+r+5) 4 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 14 2 4 2 ((l-2)/2) ((r-7)/2) (PathAudit.seq [4, 4, 0, 0, 1, 1, 2, 5, 5, 6, 6, 3, 3, 2]) seed80 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 13 1 4 2 ((l-1)/2) ((r-7)/2) (PathAudit.seq [4, 0, 0, 1, 1, 2, 6, 5, 5, 4, 3, 3, 2]) seed11 <;> omega
theorem large (n : Nat) (hn : 15≤n) : AllAt n 4 true := by
  intro l hl
  let r := n-l-5
  have e : n=l+r+5 := by unfold r; omega
  rw [e]
  by_cases le : l≤r
  · have low : 10≤l+r := by omega
    by_cases h0 : l=0
    · exact row0_0 l r h0 (by omega) low
    by_cases h1 : l=1
    · exact row0_1 l r h1 (by omega) low
    by_cases h2 : l=2
    · exact row0_2 l r h2 (by omega) low
    by_cases h3 : l=3
    · exact row0_3 l r h3 (by omega) low
    by_cases h4 : l=4
    · exact row0_4 l r h4 (by omega) low
    by_cases h5 : l=5
    · exact row0_5 l r h5 (by omega) low
    by_cases h6 : l=6
    · exact row0_6 l r h6 (by omega) low
    by_cases h7 : l=7
    · exact row0_7 l r h7 (by omega) low
    by_cases h8 : l=8
    · exact row0_8 l r h8 (by omega) low
    by_cases h9 : l=9
    · exact row0_9 l r h9 (by omega) low
    by_cases h10 : l=10
    · exact row0_10 l r h10 (by omega) low
    by_cases h11 : l=11
    · exact row0_11 l r h11 (by omega) low
    by_cases h12 : l=12
    · exact row0_12 l r h12 (by omega) low
    by_cases h13 : l=13
    · exact row0_13 l r h13 (by omega) low
    by_cases h14 : l=14
    · exact row0_14 l r h14 (by omega) low
    by_cases h15 : l=15
    · exact row0_15 l r h15 (by omega) low
    by_cases h16 : l=16
    · exact row0_16 l r h16 (by omega) low
    by_cases h17 : l=17
    · exact row0_17 l r h17 (by omega) low
    by_cases h18 : l=18
    · exact row0_18 l r h18 (by omega) low
    by_cases h19 : l=19
    · exact row0_19 l r h19 (by omega) low
    by_cases h20 : l=20
    · exact row0_20 l r h20 (by omega) low
    by_cases h21 : l=21
    · exact row0_21 l r h21 (by omega) low
    by_cases h22 : l=22
    · exact row0_22 l r h22 (by omega) low
    by_cases h23 : l=23
    · exact row0_23 l r h23 (by omega) low
    by_cases h24 : l=24
    · exact row0_24 l r h24 (by omega) low
    by_cases h25 : l=25
    · exact row0_25 l r h25 (by omega) low
    by_cases h26 : l=26
    · exact row0_26 l r h26 (by omega) low
    by_cases h27 : l=27
    · exact row0_27 l r h27 (by omega) low
    by_cases h28 : l=28
    · exact row0_28 l r h28 (by omega) low
    by_cases h29 : l=29
    · exact row0_29 l r h29 (by omega) low
    by_cases h30 : l=30
    · exact row0_30 l r h30 (by omega) low
    by_cases h31 : l=31
    · exact row0_31 l r h31 (by omega) low
    by_cases h32 : l=32
    · exact row0_32 l r h32 (by omega) low
    by_cases h33 : l=33
    · exact row0_33 l r h33 (by omega) low
    by_cases h34 : l=34
    · exact row0_34 l r h34 (by omega) low
    by_cases h35 : l=35
    · exact row0_35 l r h35 (by omega) low
    by_cases h36 : l=36
    · exact row0_36 l r h36 (by omega) low
    by_cases h37 : l=37
    · exact row0_37 l r h37 (by omega) low
    by_cases h38 : l=38
    · exact row0_38 l r h38 (by omega) low
    by_cases h39 : l=39
    · exact row0_39 l r h39 (by omega) low
    by_cases hp : l%2=0
    · exact row0_40 l r (by omega) (by omega) low
    exact row0_41 l r (by omega) (by omega) low
  · have low : 10≤l+r := by omega
    by_cases h0 : r=0
    · exact row1_0 l r h0 (by omega) low
    by_cases h1 : r=1
    · exact row1_1 l r h1 (by omega) low
    by_cases h2 : r=2
    · exact row1_2 l r h2 (by omega) low
    by_cases h3 : r=3
    · exact row1_3 l r h3 (by omega) low
    by_cases h4 : r=4
    · exact row1_4 l r h4 (by omega) low
    by_cases h5 : r=5
    · exact row1_5 l r h5 (by omega) low
    by_cases h6 : r=6
    · exact row1_6 l r h6 (by omega) low
    by_cases h7 : r=7
    · exact row1_7 l r h7 (by omega) low
    by_cases h8 : r=8
    · exact row1_8 l r h8 (by omega) low
    by_cases h9 : r=9
    · exact row1_9 l r h9 (by omega) low
    by_cases h10 : r=10
    · exact row1_10 l r h10 (by omega) low
    by_cases h11 : r=11
    · exact row1_11 l r h11 (by omega) low
    by_cases h12 : r=12
    · exact row1_12 l r h12 (by omega) low
    by_cases h13 : r=13
    · exact row1_13 l r h13 (by omega) low
    by_cases h14 : r=14
    · exact row1_14 l r h14 (by omega) low
    by_cases h15 : r=15
    · exact row1_15 l r h15 (by omega) low
    by_cases h16 : r=16
    · exact row1_16 l r h16 (by omega) low
    by_cases h17 : r=17
    · exact row1_17 l r h17 (by omega) low
    by_cases h18 : r=18
    · exact row1_18 l r h18 (by omega) low
    by_cases h19 : r=19
    · exact row1_19 l r h19 (by omega) low
    by_cases h20 : r=20
    · exact row1_20 l r h20 (by omega) low
    by_cases h21 : r=21
    · exact row1_21 l r h21 (by omega) low
    by_cases h22 : r=22
    · exact row1_22 l r h22 (by omega) low
    by_cases h23 : r=23
    · exact row1_23 l r h23 (by omega) low
    by_cases h24 : r=24
    · exact row1_24 l r h24 (by omega) low
    by_cases h25 : r=25
    · exact row1_25 l r h25 (by omega) low
    by_cases h26 : r=26
    · exact row1_26 l r h26 (by omega) low
    by_cases h27 : r=27
    · exact row1_27 l r h27 (by omega) low
    by_cases h28 : r=28
    · exact row1_28 l r h28 (by omega) low
    by_cases h29 : r=29
    · exact row1_29 l r h29 (by omega) low
    by_cases h30 : r=30
    · exact row1_30 l r h30 (by omega) low
    by_cases h31 : r=31
    · exact row1_31 l r h31 (by omega) low
    by_cases h32 : r=32
    · exact row1_32 l r h32 (by omega) low
    by_cases h33 : r=33
    · exact row1_33 l r h33 (by omega) low
    by_cases h34 : r=34
    · exact row1_34 l r h34 (by omega) low
    by_cases h35 : r=35
    · exact row1_35 l r h35 (by omega) low
    by_cases h36 : r=36
    · exact row1_36 l r h36 (by omega) low
    by_cases h37 : r=37
    · exact row1_37 l r h37 (by omega) low
    by_cases h38 : r=38
    · exact row1_38 l r h38 (by omega) low
    by_cases h39 : r=39
    · exact row1_39 l r h39 (by omega) low
    by_cases hp : r%2=0
    · exact row1_40 l r (by omega) (by omega) low
    exact row1_41 l r (by omega) (by omega) low
theorem alphaYes5 : AllAt 5 4 true := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply useBlock 5 0 0 2 0 0 (PathAudit.seq [0, 0, 1, 1, 2])
    · decide +kernel
    all_goals omega
  omega
theorem aNo13 : ¬AllAt 13 4 true := by
  apply obstruct 6 [(7, 6), (8, 7), (9, 8), (10, 9), (5, 6), (4, 5), (3, 4), (2, 3), (1, 2), (0, 1), (11, 10), (12, 11)] <;> decide +kernel
theorem alpha (n : Nat) (hn : 5≤n) : AllAt n 4 true ↔ n=5 ∨ 15≤n := by
  constructor
  · intro H
    by_cases h : n=5
    · exact Or.inl h
    have e := secondEdge (s:=4) (by decide) (by omega : 1+4<n) (H 1 (by omega))
    have lower := e.1
    have evenBound := e.2
    have ne : n≠13 := by intro he; subst n; exact aNo13 H
    omega
  · intro h
    by_cases e5 : n=5
    · subst n; exact alphaYes5
    exact large n (by omega)
theorem ordinaryYes5 : AllAt 5 4 false := by
  intro p hp
  exact weaken (alphaYes5 p hp)
theorem oNo6 : ¬AllAt 6 4 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (0, 1)] <;> decide +kernel
theorem oNo7 : ¬AllAt 7 4 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (0, 1), (6, 5)] <;> decide +kernel
theorem oNo8 : ¬AllAt 8 4 false := by
  apply obstruct 2 [(3, 2), (4, 3), (5, 4), (6, 5), (1, 2), (0, 1), (7, 6)] <;> decide +kernel
theorem oNo9 : ¬AllAt 9 4 false := by
  apply obstruct 2 [(3, 2), (4, 3), (5, 4), (6, 5), (1, 2), (0, 1), (7, 6), (8, 7)] <;> decide +kernel
theorem ordinaryYes10 : AllAt 10 4 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 9, 1, 8, 2, 7, 3, 6, 4, 5])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [4, 0, 9, 1, 8, 2, 7, 5, 6, 3])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [3, 5, 0, 9, 1, 8, 2, 6, 7, 4])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [6, 3, 4, 0, 9, 1, 8, 2, 7, 5])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [7, 3, 6, 5, 0, 9, 1, 8, 2, 4])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [7, 3, 6, 4, 5, 0, 9, 1, 8, 2])
    decide +kernel
  omega
theorem ordinaryYes11 : AllAt 11 4 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 10, 1, 9, 2, 8, 3, 7, 4, 6, 5])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [4, 0, 10, 1, 9, 2, 8, 3, 6, 5, 7])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [7, 4, 0, 10, 1, 9, 2, 8, 3, 5, 6])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [7, 5, 4, 0, 10, 1, 9, 2, 8, 3, 6])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [7, 3, 8, 6, 0, 10, 1, 9, 2, 5, 4])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [7, 3, 8, 5, 6, 0, 10, 1, 9, 2, 4])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [7, 5, 4, 8, 3, 6, 0, 10, 1, 9, 2])
    decide +kernel
  omega
theorem ordinaryYes12 : AllAt 12 4 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 11, 1, 10, 2, 9, 3, 8, 4, 7, 5, 6])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [4, 0, 11, 1, 10, 2, 9, 3, 8, 5, 7, 6])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [7, 4, 0, 11, 1, 10, 2, 9, 3, 8, 6, 5])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [7, 6, 4, 0, 11, 1, 10, 2, 9, 3, 8, 5])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [4, 9, 3, 7, 0, 11, 1, 10, 2, 5, 6, 8])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [4, 8, 3, 9, 7, 0, 11, 1, 10, 2, 5, 6])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [9, 3, 8, 4, 6, 7, 0, 11, 1, 10, 2, 5])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [6, 8, 5, 4, 9, 3, 7, 0, 11, 1, 10, 2])
    decide +kernel
  omega
theorem ordinaryYes13 : AllAt 13 4 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 12, 1, 11, 2, 10, 3, 9, 4, 8, 5, 7, 6])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [5, 0, 12, 1, 11, 2, 10, 3, 9, 6, 4, 8, 7])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [6, 5, 0, 12, 1, 11, 2, 10, 3, 9, 7, 4, 8])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [4, 8, 5, 0, 12, 1, 11, 2, 10, 3, 9, 7, 6])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [4, 8, 7, 5, 0, 12, 1, 11, 2, 10, 3, 9, 6])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [10, 3, 9, 4, 8, 0, 12, 1, 11, 2, 5, 7, 6])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [7, 6, 4, 10, 3, 8, 0, 12, 1, 11, 2, 5, 9])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [9, 4, 10, 3, 7, 6, 8, 0, 12, 1, 11, 2, 5])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [6, 5, 9, 7, 4, 10, 3, 8, 0, 12, 1, 11, 2])
    decide +kernel
  omega
theorem ordinaryYes14 : AllAt 14 4 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 13, 1, 12, 2, 11, 3, 10, 4, 9, 5, 8, 6, 7])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [5, 0, 13, 1, 12, 2, 11, 3, 10, 4, 8, 7, 9, 6])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [7, 5, 0, 13, 1, 12, 2, 11, 3, 10, 4, 8, 9, 6])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [7, 4, 6, 0, 13, 1, 12, 2, 11, 3, 10, 5, 9, 8])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [7, 9, 6, 5, 0, 13, 1, 12, 2, 11, 3, 10, 4, 8])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [7, 6, 8, 4, 9, 0, 13, 1, 12, 2, 5, 11, 3, 10])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [7, 11, 3, 10, 4, 9, 0, 13, 1, 12, 2, 5, 6, 8])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [6, 10, 4, 11, 3, 8, 9, 0, 13, 1, 12, 2, 5, 7])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [8, 6, 7, 11, 3, 10, 4, 9, 0, 13, 1, 12, 2, 5])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [7, 8, 5, 10, 6, 4, 11, 3, 9, 0, 13, 1, 12, 2])
    decide +kernel
  omega
theorem ordinary (n : Nat) (hn : 5≤n) : AllAt n 4 false ↔ n=5 ∨ 10≤n := by
  constructor
  · intro H
    have ne6 : n≠6 := by intro he; subst n; exact oNo6 H
    have ne7 : n≠7 := by intro he; subst n; exact oNo7 H
    have ne8 : n≠8 := by intro he; subst n; exact oNo8 H
    have ne9 : n≠9 := by intro he; subst n; exact oNo9 H
    omega
  · intro h
    by_cases e5 : n=5
    · subst n; exact ordinaryYes5
    by_cases e10 : n=10
    · subst n; exact ordinaryYes10
    by_cases e11 : n=11
    · subst n; exact ordinaryYes11
    by_cases e12 : n=12
    · subst n; exact ordinaryYes12
    by_cases e13 : n=13
    · subst n; exact ordinaryYes13
    by_cases e14 : n=14
    · subst n; exact ordinaryYes14
    exact fun p hp => weaken (large n (by omega) p hp)
#check alpha
#print axioms alpha
#check ordinary
#print axioms ordinary
end Runs4
