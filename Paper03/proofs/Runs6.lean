import Endpoint
open PathAudit
namespace Runs6
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000
theorem seed0 : SeedOK 7 6 0 0 3 (PathAudit.seq [0, 0, 1, 1, 2, 2, 3]) = true := by decide +kernel
theorem seed1 : SeedOK 8 6 0 0 3 (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3]) = true := by decide +kernel
theorem seed2 : SeedOK 22 6 1 6 4 (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 10, 10, 9, 9, 8, 8, 7, 7, 5, 6, 4, 5, 3, 4]) = true := by decide +kernel
theorem seed3 : SeedOK 24 6 1 6 5 (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7, 6, 5, 7, 3, 4, 4, 5]) = true := by decide +kernel
theorem seed4 : SeedOK 26 6 1 6 6 (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 12, 12, 11, 11, 10, 10, 9, 9, 8, 8, 5, 7, 7, 4, 3, 5, 4, 6]) = true := by decide +kernel
theorem seed5 : SeedOK 28 6 1 6 7 (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 8, 6, 7, 8, 3, 4, 4, 5, 5, 7]) = true := by decide +kernel
theorem seed6 : SeedOK 30 6 1 6 8 (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 7, 7, 8, 5, 5, 6, 3, 4, 4, 8]) = true := by decide +kernel
theorem seed7 : SeedOK 32 6 1 6 9 (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3, 9]) = true := by decide +kernel
theorem seed8 : SeedOK 34 6 1 6 10 (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 15, 16, 16, 14, 14, 15, 12, 13, 13, 11, 11, 12, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3, 9, 10, 10]) = true := by decide +kernel
theorem seed9 : SeedOK 21 6 1 6 4 (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 10, 9, 9, 8, 8, 7, 7, 5, 5, 6, 3, 4, 4]) = true := by decide +kernel
theorem seed10 : SeedOK 23 6 1 6 5 (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 11, 10, 10, 9, 9, 8, 8, 7, 4, 6, 7, 5, 3, 4, 5]) = true := by decide +kernel
theorem seed11 : SeedOK 25 6 1 7 5 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 12, 10, 11, 9, 10, 8, 9, 7, 8, 5, 6, 6, 4, 4, 5]) = true := by decide +kernel
theorem seed12 : SeedOK 27 6 1 6 7 (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 13, 12, 12, 11, 11, 10, 10, 9, 9, 8, 5, 7, 8, 6, 4, 5, 3, 4, 7]) = true := by decide +kernel
theorem seed13 : SeedOK 29 6 1 6 8 (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 7, 7, 8, 5, 6, 4, 5, 3, 4, 8]) = true := by decide +kernel
theorem seed14 : SeedOK 31 6 1 6 9 (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 5, 6, 4, 5, 3, 4, 9]) = true := by decide +kernel
theorem seed15 : SeedOK 19 6 1 6 3 (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3]) = true := by decide +kernel
theorem seed16 : SeedOK 21 6 2 4 6 (PathAudit.seq [4, 6, 0, 0, 1, 1, 2, 2, 3, 4, 7, 9, 10, 8, 9, 5, 8, 7, 5, 3, 6]) = true := by decide +kernel
theorem seed17 : SeedOK 23 6 2 4 7 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 10, 11, 9, 10, 8, 9, 6, 8, 5, 7]) = true := by decide +kernel
theorem seed18 : SeedOK 25 6 2 4 8 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 10, 11, 11, 12, 8, 9, 9, 10, 5, 7, 6, 8]) = true := by decide +kernel
theorem seed19 : SeedOK 27 6 2 4 9 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 12, 13, 11, 12, 10, 11, 9, 10, 6, 8, 5, 7, 8, 9]) = true := by decide +kernel
theorem seed20 : SeedOK 19 6 2 4 5 (PathAudit.seq [4, 6, 0, 0, 1, 1, 2, 2, 3, 4, 9, 8, 8, 7, 7, 5, 6, 3, 5]) = true := by decide +kernel
theorem seed21 : SeedOK 22 6 2 4 6 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 10, 10, 9, 9, 8, 7, 5, 8, 6]) = true := by decide +kernel
theorem seed22 : SeedOK 24 6 2 4 7 (PathAudit.seq [4, 6, 0, 0, 1, 1, 2, 2, 3, 4, 11, 11, 10, 10, 9, 9, 8, 8, 5, 3, 6, 5, 7, 7]) = true := by decide +kernel
theorem seed23 : SeedOK 26 6 2 4 8 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 12, 12, 11, 11, 10, 10, 9, 7, 5, 8, 6, 9, 8]) = true := by decide +kernel
theorem seed24 : SeedOK 28 6 2 4 9 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 13, 13, 12, 12, 11, 11, 10, 10, 8, 9, 6, 8, 5, 7, 9]) = true := by decide +kernel
theorem seed25 : SeedOK 20 6 2 4 5 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 9, 9, 8, 8, 6, 7, 5]) = true := by decide +kernel
theorem seed26 : SeedOK 22 6 3 3 7 (PathAudit.seq [3, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4, 4, 5, 5, 7, 6, 10, 10, 9, 9, 8, 7]) = true := by decide +kernel
theorem seed27 : SeedOK 16 6 3 3 4 (PathAudit.seq [3, 5, 6, 0, 0, 1, 1, 2, 2, 3, 4, 6, 7, 7, 5, 4]) = true := by decide +kernel
theorem seed28 : SeedOK 21 6 3 3 7 (PathAudit.seq [3, 4, 6, 0, 0, 1, 1, 2, 2, 3, 5, 8, 10, 9, 8, 6, 9, 7, 4, 5, 7]) = true := by decide +kernel
theorem seed29 : SeedOK 15 6 3 3 4 (PathAudit.seq [3, 4, 6, 0, 0, 1, 1, 2, 2, 3, 5, 6, 7, 5, 4]) = true := by decide +kernel
theorem seed30 : SeedOK 21 6 4 4 6 (PathAudit.seq [4, 6, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 7, 5, 8, 9, 10, 8, 6]) = true := by decide +kernel
theorem seed31 : SeedOK 23 6 4 4 7 (PathAudit.seq [4, 8, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 8, 6, 9, 10, 11, 9, 7]) = true := by decide +kernel
theorem seed32 : SeedOK 25 6 4 4 8 (PathAudit.seq [4, 9, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 8, 9, 10, 12, 11, 10, 6, 8]) = true := by decide +kernel
theorem seed33 : SeedOK 27 6 4 4 9 (PathAudit.seq [4, 6, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 8, 5, 6, 8, 7, 9, 13, 12, 12, 11, 10, 10, 9]) = true := by decide +kernel
theorem seed34 : SeedOK 19 6 4 4 5 (PathAudit.seq [4, 4, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 6, 9, 8, 8, 5, 5]) = true := by decide +kernel
theorem seed35 : SeedOK 22 6 4 4 6 (PathAudit.seq [4, 8, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 9, 9, 10, 10, 7, 6]) = true := by decide +kernel
theorem seed36 : SeedOK 24 6 4 4 7 (PathAudit.seq [4, 3, 9, 6, 0, 0, 1, 1, 2, 2, 3, 5, 6, 4, 5, 8, 11, 11, 10, 10, 8, 9, 7, 7]) = true := by decide +kernel
theorem seed37 : SeedOK 26 6 4 4 8 (PathAudit.seq [4, 10, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 6, 9, 11, 12, 12, 10, 9, 8, 8]) = true := by decide +kernel
theorem seed38 : SeedOK 18 6 4 4 4 (PathAudit.seq [4, 3, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5, 6, 8, 8, 7, 5, 4]) = true := by decide +kernel
theorem seed39 : SeedOK 22 6 5 3 7 (PathAudit.seq [3, 6, 8, 9, 6, 0, 0, 1, 1, 2, 2, 3, 4, 4, 7, 5, 5, 8, 10, 10, 9, 7]) = true := by decide +kernel
theorem seed40 : SeedOK 16 6 5 3 4 (PathAudit.seq [3, 5, 7, 7, 6, 0, 0, 1, 1, 2, 2, 3, 4, 6, 5, 4]) = true := by decide +kernel
theorem seed41 : SeedOK 21 6 5 3 7 (PathAudit.seq [3, 4, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 5, 5, 4, 7, 10, 9, 9, 6, 7]) = true := by decide +kernel
theorem seed42 : SeedOK 15 6 5 3 4 (PathAudit.seq [3, 4, 7, 6, 6, 0, 0, 1, 1, 2, 2, 3, 5, 5, 4]) = true := by decide +kernel
theorem seed43 : SeedOK 21 6 6 4 6 (PathAudit.seq [4, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 7, 5, 8, 8, 6]) = true := by decide +kernel
theorem seed44 : SeedOK 23 6 6 4 7 (PathAudit.seq [4, 4, 8, 8, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 9, 11, 10, 9, 5, 5, 6, 7]) = true := by decide +kernel
theorem seed45 : SeedOK 25 6 6 4 8 (PathAudit.seq [4, 4, 5, 9, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 8, 9, 10, 12, 11, 10, 6, 6, 5, 8]) = true := by decide +kernel
theorem seed46 : SeedOK 27 6 6 5 8 (PathAudit.seq [5, 5, 10, 10, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 11, 13, 12, 11, 8, 9, 7, 6, 6, 8]) = true := by decide +kernel
theorem seed47 : SeedOK 19 6 6 4 5 (PathAudit.seq [4, 4, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 6, 8, 5, 5]) = true := by decide +kernel
theorem seed48 : SeedOK 22 6 6 4 6 (PathAudit.seq [4, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 8, 8, 6]) = true := by decide +kernel
theorem seed49 : SeedOK 24 6 6 4 7 (PathAudit.seq [4, 3, 5, 4, 6, 6, 0, 0, 1, 1, 2, 2, 3, 8, 11, 11, 10, 10, 7, 9, 9, 5, 8, 7]) = true := by decide +kernel
theorem seed50 : SeedOK 26 6 6 4 8 (PathAudit.seq [4, 10, 12, 12, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 6, 9, 11, 10, 9, 8, 8]) = true := by decide +kernel
theorem seed51 : SeedOK 18 6 6 4 4 (PathAudit.seq [4, 5, 8, 8, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6, 6, 4]) = true := by decide +kernel
theorem seed52 : SeedOK 14 6 7 3 3 (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) = true := by decide +kernel
theorem seed53 : SeedOK 21 6 7 3 7 (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3, 10, 9, 9, 8, 8, 7, 7]) = true := by decide +kernel
theorem seed54 : SeedOK 15 6 7 3 4 (PathAudit.seq [3, 5, 5, 4, 7, 6, 6, 0, 0, 1, 1, 2, 2, 3, 4]) = true := by decide +kernel
theorem seed55 : SeedOK 23 6 8 4 7 (PathAudit.seq [4, 8, 8, 9, 10, 10, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 9, 6, 7]) = true := by decide +kernel
theorem seed56 : SeedOK 24 6 8 4 7 (PathAudit.seq [4, 3, 5, 4, 6, 5, 7, 6, 0, 0, 1, 1, 2, 2, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7]) = true := by decide +kernel
theorem seed57 : SeedOK 16 6 9 4 3 (PathAudit.seq [4, 4, 3, 6, 5, 5, 7, 7, 6, 0, 0, 1, 1, 2, 2, 3]) = true := by decide +kernel
theorem seed58 : SeedOK 17 6 9 3 5 (PathAudit.seq [3, 4, 7, 5, 4, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5]) = true := by decide +kernel
theorem seed59 : SeedOK 27 6 10 6 7 (PathAudit.seq [6, 6, 9, 10, 12, 9, 11, 12, 13, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 8, 10, 7, 7]) = true := by decide +kernel
theorem seed60 : SeedOK 18 6 10 4 4 (PathAudit.seq [4, 7, 6, 3, 5, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4]) = true := by decide +kernel
theorem seed61 : SeedOK 18 6 11 5 3 (PathAudit.seq [5, 4, 3, 5, 7, 6, 4, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3]) = true := by decide +kernel
theorem seed62 : SeedOK 19 6 11 4 5 (PathAudit.seq [4, 6, 3, 4, 7, 5, 8, 7, 9, 8, 6, 0, 0, 1, 1, 2, 2, 3, 5]) = true := by decide +kernel
theorem seed63 : SeedOK 21 6 12 4 6 (PathAudit.seq [4, 4, 7, 5, 5, 8, 8, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) = true := by decide +kernel
theorem seed64 : SeedOK 20 6 12 4 5 (PathAudit.seq [4, 3, 7, 4, 5, 7, 6, 8, 8, 9, 9, 6, 0, 0, 1, 1, 2, 2, 3, 5]) = true := by decide +kernel
theorem seed65 : SeedOK 22 6 13 3 7 (PathAudit.seq [3, 5, 5, 4, 8, 6, 7, 8, 9, 9, 10, 10, 6, 0, 0, 1, 1, 2, 2, 3, 4, 7]) = true := by decide +kernel
theorem seed66 : SeedOK 21 6 13 3 7 (PathAudit.seq [3, 4, 4, 5, 8, 6, 5, 7, 9, 8, 10, 9, 6, 0, 0, 1, 1, 2, 2, 3, 7]) = true := by decide +kernel
theorem seed67 : SeedOK 23 6 14 4 7 (PathAudit.seq [4, 4, 5, 6, 6, 9, 9, 5, 8, 8, 11, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7]) = true := by decide +kernel
theorem seed68 : SeedOK 22 6 14 5 5 (PathAudit.seq [5, 8, 4, 3, 6, 4, 7, 7, 8, 9, 9, 10, 10, 6, 0, 0, 1, 1, 2, 2, 3, 5]) = true := by decide +kernel
theorem seed69 : SeedOK 23 6 15 3 8 (PathAudit.seq [3, 4, 4, 5, 5, 7, 7, 6, 9, 8, 10, 9, 11, 10, 6, 0, 0, 1, 1, 2, 2, 3, 8]) = true := by decide +kernel
theorem seed70 : SeedOK 25 6 16 4 8 (PathAudit.seq [4, 4, 5, 5, 7, 6, 9, 8, 6, 10, 10, 9, 12, 11, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8]) = true := by decide +kernel
theorem seed71 : SeedOK 24 6 16 4 7 (PathAudit.seq [4, 3, 5, 4, 8, 5, 6, 8, 7, 9, 9, 10, 10, 11, 11, 6, 0, 0, 1, 1, 2, 2, 3, 7]) = true := by decide +kernel
theorem seed72 : SeedOK 25 6 17 3 9 (PathAudit.seq [3, 4, 4, 5, 5, 6, 7, 7, 8, 8, 10, 9, 11, 10, 12, 11, 6, 0, 0, 1, 1, 2, 2, 3, 9]) = true := by decide +kernel
theorem seed73 : SeedOK 27 6 18 6 7 (PathAudit.seq [6, 8, 4, 4, 5, 6, 10, 5, 8, 9, 9, 10, 11, 11, 12, 12, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7]) = true := by decide +kernel
theorem seed74 : SeedOK 26 6 18 4 8 (PathAudit.seq [4, 3, 5, 4, 6, 9, 8, 5, 7, 7, 9, 10, 10, 11, 11, 12, 12, 6, 0, 0, 1, 1, 2, 2, 3, 8]) = true := by decide +kernel
theorem seed75 : SeedOK 27 6 19 4 9 (PathAudit.seq [4, 4, 3, 6, 5, 5, 8, 8, 7, 7, 10, 9, 11, 10, 12, 11, 13, 12, 6, 0, 0, 1, 1, 2, 2, 3, 9]) = true := by decide +kernel
theorem seed76 : SeedOK 29 6 2 6 8 (PathAudit.seq [6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 9, 13, 14, 12, 13, 11, 12, 9, 11, 8, 10, 7, 7, 5, 8]) = true := by decide +kernel
theorem seed77 : SeedOK 31 6 2 7 8 (PathAudit.seq [7, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 9, 7, 6, 6, 8]) = true := by decide +kernel
theorem seed78 : SeedOK 33 6 2 6 10 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 15, 16, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 10]) = true := by decide +kernel
theorem seed79 : SeedOK 15 6 7 4 3 (PathAudit.seq [4, 4, 5, 5, 6, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3]) = true := by decide +kernel
theorem seed80 : SeedOK 24 6 15 3 8 (PathAudit.seq [3, 5, 5, 4, 7, 6, 8, 7, 9, 9, 10, 10, 11, 11, 6, 0, 0, 1, 1, 2, 2, 3, 4, 8]) = true := by decide +kernel
theorem seed81 : SeedOK 16 6 7 3 4 (PathAudit.seq [3, 6, 5, 5, 7, 7, 6, 0, 0, 1, 1, 2, 2, 3, 4, 4]) = true := by decide +kernel
theorem seed82 : SeedOK 21 6 11 3 7 (PathAudit.seq [3, 4, 4, 5, 5, 7, 9, 8, 10, 9, 6, 0, 0, 1, 1, 2, 2, 3, 8, 6, 7]) = true := by decide +kernel
theorem seed83 : SeedOK 15 6 5 4 3 (PathAudit.seq [4, 6, 7, 5, 6, 0, 0, 1, 1, 2, 2, 3, 5, 4, 3]) = true := by decide +kernel
theorem seed84 : SeedOK 21 6 10 4 6 (PathAudit.seq [4, 4, 5, 5, 7, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 8, 6]) = true := by decide +kernel
theorem seed85 : SeedOK 22 6 11 3 7 (PathAudit.seq [3, 4, 8, 6, 7, 8, 9, 9, 10, 10, 6, 0, 0, 1, 1, 2, 2, 3, 5, 5, 4, 7]) = true := by decide +kernel
theorem seed86 : SeedOK 24 6 13 3 8 (PathAudit.seq [3, 4, 7, 6, 8, 7, 9, 9, 10, 10, 11, 11, 6, 0, 0, 1, 1, 2, 2, 3, 5, 5, 4, 8]) = true := by decide +kernel
theorem seed87 : SeedOK 22 6 10 4 6 (PathAudit.seq [4, 5, 7, 4, 6, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 8, 8, 6]) = true := by decide +kernel
theorem seed88 : SeedOK 21 6 9 3 7 (PathAudit.seq [3, 4, 4, 5, 5, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 10, 9, 7]) = true := by decide +kernel
theorem seed89 : SeedOK 23 6 11 3 8 (PathAudit.seq [3, 4, 4, 5, 5, 6, 10, 8, 7, 7, 6, 0, 0, 1, 1, 2, 2, 3, 9, 10, 11, 9, 8]) = true := by decide +kernel
theorem seed90 : SeedOK 21 6 8 4 6 (PathAudit.seq [4, 4, 5, 5, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 8, 7, 6, 6]) = true := by decide +kernel
theorem seed91 : SeedOK 23 6 10 4 7 (PathAudit.seq [4, 4, 5, 5, 6, 9, 10, 10, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 8, 8, 6, 7]) = true := by decide +kernel
theorem seed92 : SeedOK 25 6 12 4 8 (PathAudit.seq [4, 4, 5, 5, 6, 8, 10, 10, 11, 11, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 6, 7, 9, 8]) = true := by decide +kernel
theorem seed93 : SeedOK 22 6 9 3 7 (PathAudit.seq [3, 5, 9, 8, 8, 10, 10, 9, 6, 0, 0, 1, 1, 2, 2, 3, 4, 6, 7, 4, 5, 7]) = true := by decide +kernel
theorem seed94 : SeedOK 24 6 11 3 8 (PathAudit.seq [3, 6, 8, 7, 9, 9, 10, 10, 11, 11, 6, 0, 0, 1, 1, 2, 2, 3, 4, 4, 7, 5, 5, 8]) = true := by decide +kernel
theorem seed95 : SeedOK 22 6 8 4 6 (PathAudit.seq [4, 8, 7, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 8, 6]) = true := by decide +kernel
theorem seed96 : SeedOK 24 6 10 4 7 (PathAudit.seq [4, 3, 5, 4, 6, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 10, 11, 11, 9, 9, 10, 7]) = true := by decide +kernel
theorem seed97 : SeedOK 18 6 4 5 3 (PathAudit.seq [5, 5, 7, 6, 0, 0, 1, 1, 2, 2, 3, 4, 4, 7, 8, 8, 6, 3]) = true := by decide +kernel
theorem seed98 : SeedOK 23 6 9 3 8 (PathAudit.seq [3, 4, 4, 5, 5, 6, 7, 8, 6, 0, 0, 1, 1, 2, 2, 3, 9, 7, 11, 10, 10, 9, 8]) = true := by decide +kernel
theorem seed99 : SeedOK 17 6 3 5 3 (PathAudit.seq [5, 6, 6, 0, 0, 1, 1, 2, 2, 3, 7, 7, 8, 5, 4, 4, 3]) = true := by decide +kernel
theorem seed100 : SeedOK 25 6 10 4 8 (PathAudit.seq [4, 4, 9, 8, 10, 10, 11, 11, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 9, 7, 5, 5, 6, 8]) = true := by decide +kernel
theorem seed101 : SeedOK 27 6 12 6 7 (PathAudit.seq [6, 6, 10, 9, 9, 8, 12, 10, 11, 12, 13, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 7, 7]) = true := by decide +kernel
theorem seed102 : SeedOK 19 6 4 5 4 (PathAudit.seq [5, 4, 8, 6, 0, 0, 1, 1, 2, 2, 3, 5, 6, 7, 9, 8, 7, 3, 4]) = true := by decide +kernel
theorem seed103 : SeedOK 24 6 9 3 8 (PathAudit.seq [3, 7, 9, 9, 10, 10, 11, 11, 6, 0, 0, 1, 1, 2, 2, 3, 4, 4, 5, 6, 8, 5, 7, 8]) = true := by decide +kernel
theorem seed104 : SeedOK 26 6 11 3 9 (PathAudit.seq [3, 7, 8, 8, 11, 10, 10, 12, 12, 11, 6, 0, 0, 1, 1, 2, 2, 3, 4, 4, 5, 6, 7, 5, 9, 9]) = true := by decide +kernel
theorem seed105 : SeedOK 18 6 3 4 4 (PathAudit.seq [4, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6, 8, 8, 7, 5, 4]) = true := by decide +kernel
theorem seed106 : SeedOK 26 6 10 6 6 (PathAudit.seq [6, 7, 10, 10, 9, 9, 12, 12, 11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 8, 8, 6]) = true := by decide +kernel
theorem seed107 : SeedOK 20 6 4 6 3 (PathAudit.seq [6, 7, 8, 6, 0, 0, 1, 1, 2, 2, 3, 8, 9, 9, 7, 5, 5, 4, 4, 3]) = true := by decide +kernel
theorem seed108 : SeedOK 27 6 11 4 9 (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 12, 12, 13, 10, 11, 11, 9]) = true := by decide +kernel
theorem seed109 : SeedOK 19 6 3 5 4 (PathAudit.seq [5, 6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 7, 9, 8, 7, 5, 4]) = true := by decide +kernel
theorem seed110 : SeedOK 19 6 2 5 4 (PathAudit.seq [5, 6, 0, 0, 1, 1, 2, 2, 3, 5, 7, 7, 8, 8, 9, 4, 6, 3, 4]) = true := by decide +kernel
theorem seed111 : SeedOK 20 6 11 3 6 (PathAudit.seq [3, 5, 8, 7, 5, 4, 7, 9, 9, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4, 6]) = true := by decide +kernel
theorem seed112 : SeedOK 20 6 3 5 4 (PathAudit.seq [5, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 9, 9, 8, 6, 6, 5, 4, 4]) = true := by decide +kernel
theorem seed113 : SeedOK 20 6 2 5 4 (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 6, 9, 9, 8, 8, 6, 5, 4, 4]) = true := by decide +kernel
theorem seed114 : SeedOK 21 6 2 6 4 (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) = true := by decide +kernel
theorem seed115 : SeedOK 22 6 3 6 4 (PathAudit.seq [6, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 5, 6, 10, 10, 9, 9, 8, 5, 4, 4]) = true := by decide +kernel
theorem seed116 : SeedOK 22 6 2 5 5 (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 10, 10, 9, 7, 6, 9, 8, 6, 4, 4, 5]) = true := by decide +kernel
theorem seed117 : SeedOK 23 6 2 6 5 (PathAudit.seq [6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 11, 10, 10, 9, 9, 7, 8, 5, 7, 4, 5]) = true := by decide +kernel
theorem seed118 : SeedOK 24 6 2 5 6 (PathAudit.seq [5, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 11, 11, 10, 10, 9, 9, 8, 7, 7, 4, 6, 6]) = true := by decide +kernel
theorem seed119 : SeedOK 25 6 2 7 5 (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 11, 12, 10, 11, 8, 10, 7, 8, 6, 6, 5, 5]) = true := by decide +kernel
theorem seed120 : SeedOK 26 6 2 5 7 (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7]) = true := by decide +kernel
theorem seed121 : SeedOK 27 6 2 6 7 (PathAudit.seq [6, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 12, 13, 11, 12, 10, 10, 7, 11, 8, 8, 6, 5, 5, 7]) = true := by decide +kernel
theorem seed122 : SeedOK 28 6 2 5 8 (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 13, 13, 12, 12, 11, 11, 10, 10, 8, 7, 9, 8]) = true := by decide +kernel
theorem seed123 : SeedOK 30 6 2 5 9 (PathAudit.seq [5, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 7, 4, 6, 6, 8, 7, 9, 9]) = true := by decide +kernel
theorem row0_0 (l r : Nat) (h : l=0) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 7 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 8 0 0 3 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3]) seed1 <;> omega
theorem row0_1 (l r : Nat) (h : l=1) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h14 : r=l+13
    · apply useBlock 22 1 6 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 10, 10, 9, 9, 8, 8, 7, 7, 5, 6, 4, 5, 3, 4]) seed2 <;> omega
    by_cases h16 : r=l+15
    · apply useBlock 24 1 6 5 ((l-1)/2) ((r-16)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7, 6, 5, 7, 3, 4, 4, 5]) seed3 <;> omega
    by_cases h18 : r=l+17
    · apply useBlock 26 1 6 6 ((l-1)/2) ((r-18)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 12, 12, 11, 11, 10, 10, 9, 9, 8, 8, 5, 7, 7, 4, 3, 5, 4, 6]) seed4 <;> omega
    by_cases h20 : r=l+19
    · apply useBlock 28 1 6 7 ((l-1)/2) ((r-20)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 8, 6, 7, 8, 3, 4, 4, 5, 5, 7]) seed5 <;> omega
    by_cases h22 : r=l+21
    · apply useBlock 30 1 6 8 ((l-1)/2) ((r-22)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 7, 7, 8, 5, 5, 6, 3, 4, 4, 8]) seed6 <;> omega
    by_cases h24 : r=l+23
    · apply useBlock 32 1 6 9 ((l-1)/2) ((r-24)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3, 9]) seed7 <;> omega
    by_cases h26 : r=l+25
    · apply useBlock 34 1 6 10 ((l-1)/2) ((r-26)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 15, 16, 16, 14, 14, 15, 12, 13, 13, 11, 11, 12, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3, 9, 10, 10]) seed8 <;> omega
    apply useBlock 22 1 6 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 10, 10, 9, 9, 8, 8, 7, 7, 5, 6, 4, 5, 3, 4]) seed2 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h13 : r=l+12
    · apply useBlock 21 1 6 4 ((l-1)/2) ((r-13)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 10, 9, 9, 8, 8, 7, 7, 5, 5, 6, 3, 4, 4]) seed9 <;> omega
    by_cases h15 : r=l+14
    · apply useBlock 23 1 6 5 ((l-1)/2) ((r-15)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 11, 10, 10, 9, 9, 8, 8, 7, 4, 6, 7, 5, 3, 4, 5]) seed10 <;> omega
    by_cases h17 : r=l+16
    · apply useBlock 25 1 7 5 ((l-1)/2) ((r-17)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 12, 10, 11, 9, 10, 8, 9, 7, 8, 5, 6, 6, 4, 4, 5]) seed11 <;> omega
    by_cases h19 : r=l+18
    · apply useBlock 27 1 6 7 ((l-1)/2) ((r-19)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 13, 12, 12, 11, 11, 10, 10, 9, 9, 8, 5, 7, 8, 6, 4, 5, 3, 4, 7]) seed12 <;> omega
    by_cases h21 : r=l+20
    · apply useBlock 29 1 6 8 ((l-1)/2) ((r-21)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 7, 7, 8, 5, 6, 4, 5, 3, 4, 8]) seed13 <;> omega
    by_cases h23 : r=l+22
    · apply useBlock 31 1 6 9 ((l-1)/2) ((r-23)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 5, 6, 4, 5, 3, 4, 9]) seed14 <;> omega
    apply useBlock 19 1 6 3 ((l-1)/2) ((r-11)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3]) seed15 <;> omega
theorem row0_2 (l r : Nat) (h : l=2) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h12 : r=l+10
    · apply useBlock 21 2 4 6 ((l-2)/2) ((r-12)/2) (PathAudit.seq [4, 6, 0, 0, 1, 1, 2, 2, 3, 4, 7, 9, 10, 8, 9, 5, 8, 7, 5, 3, 6]) seed16 <;> omega
    by_cases h14 : r=l+12
    · apply useBlock 23 2 4 7 ((l-2)/2) ((r-14)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 10, 11, 9, 10, 8, 9, 6, 8, 5, 7]) seed17 <;> omega
    by_cases h16 : r=l+14
    · apply useBlock 25 2 4 8 ((l-2)/2) ((r-16)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 10, 11, 11, 12, 8, 9, 9, 10, 5, 7, 6, 8]) seed18 <;> omega
    by_cases h18 : r=l+16
    · apply useBlock 27 2 4 9 ((l-2)/2) ((r-18)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 12, 13, 11, 12, 10, 11, 9, 10, 6, 8, 5, 7, 8, 9]) seed19 <;> omega
    apply useBlock 19 2 4 5 ((l-2)/2) ((r-10)/2) (PathAudit.seq [4, 6, 0, 0, 1, 1, 2, 2, 3, 4, 9, 8, 8, 7, 7, 5, 6, 3, 5]) seed20 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h13 : r=l+11
    · apply useBlock 22 2 4 6 ((l-2)/2) ((r-13)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 10, 10, 9, 9, 8, 7, 5, 8, 6]) seed21 <;> omega
    by_cases h15 : r=l+13
    · apply useBlock 24 2 4 7 ((l-2)/2) ((r-15)/2) (PathAudit.seq [4, 6, 0, 0, 1, 1, 2, 2, 3, 4, 11, 11, 10, 10, 9, 9, 8, 8, 5, 3, 6, 5, 7, 7]) seed22 <;> omega
    by_cases h17 : r=l+15
    · apply useBlock 26 2 4 8 ((l-2)/2) ((r-17)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 12, 12, 11, 11, 10, 10, 9, 7, 5, 8, 6, 9, 8]) seed23 <;> omega
    by_cases h19 : r=l+17
    · apply useBlock 28 2 4 9 ((l-2)/2) ((r-19)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 13, 13, 12, 12, 11, 11, 10, 10, 8, 9, 6, 8, 5, 7, 9]) seed24 <;> omega
    apply useBlock 20 2 4 5 ((l-2)/2) ((r-11)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 9, 9, 8, 8, 6, 7, 5]) seed25 <;> omega
theorem row0_3 (l r : Nat) (h : l=3) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h12 : r=l+9
    · apply useBlock 22 3 3 7 ((l-3)/2) ((r-12)/2) (PathAudit.seq [3, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4, 4, 5, 5, 7, 6, 10, 10, 9, 9, 8, 7]) seed26 <;> omega
    apply useBlock 16 3 3 4 ((l-3)/2) ((r-6)/2) (PathAudit.seq [3, 5, 6, 0, 0, 1, 1, 2, 2, 3, 4, 6, 7, 7, 5, 4]) seed27 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h11 : r=l+8
    · apply useBlock 21 3 3 7 ((l-3)/2) ((r-11)/2) (PathAudit.seq [3, 4, 6, 0, 0, 1, 1, 2, 2, 3, 5, 8, 10, 9, 8, 6, 9, 7, 4, 5, 7]) seed28 <;> omega
    apply useBlock 15 3 3 4 ((l-3)/2) ((r-5)/2) (PathAudit.seq [3, 4, 6, 0, 0, 1, 1, 2, 2, 3, 5, 6, 7, 5, 4]) seed29 <;> omega
theorem row0_4 (l r : Nat) (h : l=4) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h10 : r=l+6
    · apply useBlock 21 4 4 6 ((l-4)/2) ((r-10)/2) (PathAudit.seq [4, 6, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 7, 5, 8, 9, 10, 8, 6]) seed30 <;> omega
    by_cases h12 : r=l+8
    · apply useBlock 23 4 4 7 ((l-4)/2) ((r-12)/2) (PathAudit.seq [4, 8, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 8, 6, 9, 10, 11, 9, 7]) seed31 <;> omega
    by_cases h14 : r=l+10
    · apply useBlock 25 4 4 8 ((l-4)/2) ((r-14)/2) (PathAudit.seq [4, 9, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 8, 9, 10, 12, 11, 10, 6, 8]) seed32 <;> omega
    by_cases h16 : r=l+12
    · apply useBlock 27 4 4 9 ((l-4)/2) ((r-16)/2) (PathAudit.seq [4, 6, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 8, 5, 6, 8, 7, 9, 13, 12, 12, 11, 10, 10, 9]) seed33 <;> omega
    apply useBlock 19 4 4 5 ((l-4)/2) ((r-8)/2) (PathAudit.seq [4, 4, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 6, 9, 8, 8, 5, 5]) seed34 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h11 : r=l+7
    · apply useBlock 22 4 4 6 ((l-4)/2) ((r-11)/2) (PathAudit.seq [4, 8, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 9, 9, 10, 10, 7, 6]) seed35 <;> omega
    by_cases h13 : r=l+9
    · apply useBlock 24 4 4 7 ((l-4)/2) ((r-13)/2) (PathAudit.seq [4, 3, 9, 6, 0, 0, 1, 1, 2, 2, 3, 5, 6, 4, 5, 8, 11, 11, 10, 10, 8, 9, 7, 7]) seed36 <;> omega
    by_cases h15 : r=l+11
    · apply useBlock 26 4 4 8 ((l-4)/2) ((r-15)/2) (PathAudit.seq [4, 10, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 6, 9, 11, 12, 12, 10, 9, 8, 8]) seed37 <;> omega
    apply useBlock 18 4 4 4 ((l-4)/2) ((r-7)/2) (PathAudit.seq [4, 3, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5, 6, 8, 8, 7, 5, 4]) seed38 <;> omega
theorem row0_5 (l r : Nat) (h : l=5) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h10 : r=l+5
    · apply useBlock 22 5 3 7 ((l-5)/2) ((r-10)/2) (PathAudit.seq [3, 6, 8, 9, 6, 0, 0, 1, 1, 2, 2, 3, 4, 4, 7, 5, 5, 8, 10, 10, 9, 7]) seed39 <;> omega
    apply useBlock 16 5 3 4 ((l-5)/2) ((r-4)/2) (PathAudit.seq [3, 5, 7, 7, 6, 0, 0, 1, 1, 2, 2, 3, 4, 6, 5, 4]) seed40 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h9 : r=l+4
    · apply useBlock 21 5 3 7 ((l-5)/2) ((r-9)/2) (PathAudit.seq [3, 4, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 5, 5, 4, 7, 10, 9, 9, 6, 7]) seed41 <;> omega
    apply useBlock 15 5 3 4 ((l-5)/2) ((r-3)/2) (PathAudit.seq [3, 4, 7, 6, 6, 0, 0, 1, 1, 2, 2, 3, 5, 5, 4]) seed42 <;> omega
theorem row0_6 (l r : Nat) (h : l=6) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h8 : r=l+2
    · apply useBlock 21 6 4 6 ((l-6)/2) ((r-8)/2) (PathAudit.seq [4, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 7, 5, 8, 8, 6]) seed43 <;> omega
    by_cases h10 : r=l+4
    · apply useBlock 23 6 4 7 ((l-6)/2) ((r-10)/2) (PathAudit.seq [4, 4, 8, 8, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 9, 11, 10, 9, 5, 5, 6, 7]) seed44 <;> omega
    by_cases h12 : r=l+6
    · apply useBlock 25 6 4 8 ((l-6)/2) ((r-12)/2) (PathAudit.seq [4, 4, 5, 9, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 8, 9, 10, 12, 11, 10, 6, 6, 5, 8]) seed45 <;> omega
    by_cases h14 : r=l+8
    · apply useBlock 27 6 5 8 ((l-6)/2) ((r-14)/2) (PathAudit.seq [5, 5, 10, 10, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 11, 13, 12, 11, 8, 9, 7, 6, 6, 8]) seed46 <;> omega
    apply useBlock 19 6 4 5 ((l-6)/2) ((r-6)/2) (PathAudit.seq [4, 4, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 6, 8, 5, 5]) seed47 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h9 : r=l+3
    · apply useBlock 22 6 4 6 ((l-6)/2) ((r-9)/2) (PathAudit.seq [4, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 8, 8, 6]) seed48 <;> omega
    by_cases h11 : r=l+5
    · apply useBlock 24 6 4 7 ((l-6)/2) ((r-11)/2) (PathAudit.seq [4, 3, 5, 4, 6, 6, 0, 0, 1, 1, 2, 2, 3, 8, 11, 11, 10, 10, 7, 9, 9, 5, 8, 7]) seed49 <;> omega
    by_cases h13 : r=l+7
    · apply useBlock 26 6 4 8 ((l-6)/2) ((r-13)/2) (PathAudit.seq [4, 10, 12, 12, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 6, 9, 11, 10, 9, 8, 8]) seed50 <;> omega
    apply useBlock 18 6 4 4 ((l-6)/2) ((r-5)/2) (PathAudit.seq [4, 5, 8, 8, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6, 6, 4]) seed51 <;> omega
theorem row0_7 (l r : Nat) (h : l=7) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h7 : r=l+0
    · apply useBlock 21 7 3 7 ((l-7)/2) ((r-7)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3, 10, 9, 9, 8, 8, 7, 7]) seed53 <;> omega
    apply useBlock 15 7 3 4 ((l-7)/2) ((r-1)/2) (PathAudit.seq [3, 5, 5, 4, 7, 6, 6, 0, 0, 1, 1, 2, 2, 3, 4]) seed54 <;> omega
theorem row0_8 (l r : Nat) (h : l=8) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h8 : r=l+0
    · apply useBlock 23 8 4 7 ((l-8)/2) ((r-8)/2) (PathAudit.seq [4, 8, 8, 9, 10, 10, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 9, 6, 7]) seed55 <;> omega
    apply useBlock 7 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h9 : r=l+1
    · apply useBlock 24 8 4 7 ((l-8)/2) ((r-9)/2) (PathAudit.seq [4, 3, 5, 4, 6, 5, 7, 6, 0, 0, 1, 1, 2, 2, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7]) seed56 <;> omega
    apply useBlock 8 0 0 3 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3]) seed1 <;> omega
theorem row0_9 (l r : Nat) (h : l=9) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 16 9 4 3 ((l-9)/2) ((r-0)/2) (PathAudit.seq [4, 4, 3, 6, 5, 5, 7, 7, 6, 0, 0, 1, 1, 2, 2, 3]) seed57 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 17 9 3 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [3, 4, 7, 5, 4, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed58 <;> omega
theorem row0_10 (l r : Nat) (h : l=10) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h10 : r=l+0
    · apply useBlock 27 10 6 7 ((l-10)/2) ((r-10)/2) (PathAudit.seq [6, 6, 9, 10, 12, 9, 11, 12, 13, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 8, 10, 7, 7]) seed59 <;> omega
    apply useBlock 7 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 18 10 4 4 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 7, 6, 3, 5, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4]) seed60 <;> omega
theorem row0_11 (l r : Nat) (h : l=11) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 18 11 5 3 ((l-11)/2) ((r-0)/2) (PathAudit.seq [5, 4, 3, 5, 7, 6, 4, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3]) seed61 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 19 11 4 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [4, 6, 3, 4, 7, 5, 8, 7, 9, 8, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed62 <;> omega
theorem row0_12 (l r : Nat) (h : l=12) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 4, 7, 5, 5, 8, 8, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) seed63 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 20 12 4 5 ((l-12)/2) ((r-1)/2) (PathAudit.seq [4, 3, 7, 4, 5, 7, 6, 8, 8, 9, 9, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed64 <;> omega
theorem row0_13 (l r : Nat) (h : l=13) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 13 3 7 ((l-13)/2) ((r-2)/2) (PathAudit.seq [3, 5, 5, 4, 8, 6, 7, 8, 9, 9, 10, 10, 6, 0, 0, 1, 1, 2, 2, 3, 4, 7]) seed65 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 21 13 3 7 ((l-13)/2) ((r-1)/2) (PathAudit.seq [3, 4, 4, 5, 8, 6, 5, 7, 9, 8, 10, 9, 6, 0, 0, 1, 1, 2, 2, 3, 7]) seed66 <;> omega
theorem row0_14 (l r : Nat) (h : l=14) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 23 14 4 7 ((l-14)/2) ((r-2)/2) (PathAudit.seq [4, 4, 5, 6, 6, 9, 9, 5, 8, 8, 11, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7]) seed67 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 22 14 5 5 ((l-14)/2) ((r-1)/2) (PathAudit.seq [5, 8, 4, 3, 6, 4, 7, 7, 8, 9, 9, 10, 10, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed68 <;> omega
theorem row0_15 (l r : Nat) (h : l=15) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 23 15 3 8 ((l-15)/2) ((r-1)/2) (PathAudit.seq [3, 4, 4, 5, 5, 7, 7, 6, 9, 8, 10, 9, 11, 10, 6, 0, 0, 1, 1, 2, 2, 3, 8]) seed69 <;> omega
theorem row0_16 (l r : Nat) (h : l=16) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 25 16 4 8 ((l-16)/2) ((r-2)/2) (PathAudit.seq [4, 4, 5, 5, 7, 6, 9, 8, 6, 10, 10, 9, 12, 11, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8]) seed70 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 24 16 4 7 ((l-16)/2) ((r-1)/2) (PathAudit.seq [4, 3, 5, 4, 8, 5, 6, 8, 7, 9, 9, 10, 10, 11, 11, 6, 0, 0, 1, 1, 2, 2, 3, 7]) seed71 <;> omega
theorem row0_17 (l r : Nat) (h : l=17) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 25 17 3 9 ((l-17)/2) ((r-1)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 7, 7, 8, 8, 10, 9, 11, 10, 12, 11, 6, 0, 0, 1, 1, 2, 2, 3, 9]) seed72 <;> omega
theorem row0_18 (l r : Nat) (h : l=18) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 27 18 6 7 ((l-18)/2) ((r-2)/2) (PathAudit.seq [6, 8, 4, 4, 5, 6, 10, 5, 8, 9, 9, 10, 11, 11, 12, 12, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7]) seed73 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 26 18 4 8 ((l-18)/2) ((r-1)/2) (PathAudit.seq [4, 3, 5, 4, 6, 9, 8, 5, 7, 7, 9, 10, 10, 11, 11, 12, 12, 6, 0, 0, 1, 1, 2, 2, 3, 8]) seed74 <;> omega
theorem row0_19 (l r : Nat) (h : l=19) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 27 19 4 9 ((l-19)/2) ((r-1)/2) (PathAudit.seq [4, 4, 3, 6, 5, 5, 8, 8, 7, 7, 10, 9, 11, 10, 12, 11, 13, 12, 6, 0, 0, 1, 1, 2, 2, 3, 9]) seed75 <;> omega
theorem row0_20 (l r : Nat) (h : l=20) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h20 : r=l+0
    · apply useBlock 29 2 6 8 ((l-2)/2) ((r-20)/2) (PathAudit.seq [6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 9, 13, 14, 12, 13, 11, 12, 9, 11, 8, 10, 7, 7, 5, 8]) seed76 <;> omega
    apply useBlock 7 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 18 10 4 4 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 7, 6, 3, 5, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4]) seed60 <;> omega
theorem row0_21 (l r : Nat) (h : l=21) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 17 9 3 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [3, 4, 7, 5, 4, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed58 <;> omega
theorem row0_22 (l r : Nat) (h : l=22) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h22 : r=l+0
    · apply useBlock 31 2 7 8 ((l-2)/2) ((r-22)/2) (PathAudit.seq [7, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 9, 7, 6, 6, 8]) seed77 <;> omega
    apply useBlock 7 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 18 10 4 4 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 7, 6, 3, 5, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4]) seed60 <;> omega
theorem row0_23 (l r : Nat) (h : l=23) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 17 9 3 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [3, 4, 7, 5, 4, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed58 <;> omega
theorem row0_24 (l r : Nat) (h : l=24) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h24 : r=l+0
    · apply useBlock 33 2 6 10 ((l-2)/2) ((r-24)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 15, 16, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 10]) seed78 <;> omega
    apply useBlock 7 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 18 10 4 4 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 7, 6, 3, 5, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4]) seed60 <;> omega
theorem row0_25 (l r : Nat) (h : l=25) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 17 9 3 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [3, 4, 7, 5, 4, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed58 <;> omega
theorem row0_26 (l r : Nat) (h : l=26) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 4, 7, 5, 5, 8, 8, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) seed63 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 18 10 4 4 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 7, 6, 3, 5, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4]) seed60 <;> omega
theorem row0_27 (l r : Nat) (h : l=27) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 17 9 3 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [3, 4, 7, 5, 4, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed58 <;> omega
theorem row0_28 (l r : Nat) (h : l=28) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 4, 7, 5, 5, 8, 8, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) seed63 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 18 10 4 4 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 7, 6, 3, 5, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4]) seed60 <;> omega
theorem row0_29 (l r : Nat) (h : l=29) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 17 9 3 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [3, 4, 7, 5, 4, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed58 <;> omega
theorem row0_30 (l r : Nat) (h : l=30) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 4, 7, 5, 5, 8, 8, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) seed63 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 18 10 4 4 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 7, 6, 3, 5, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4]) seed60 <;> omega
theorem row0_31 (l r : Nat) (h : l=31) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 17 9 3 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [3, 4, 7, 5, 4, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed58 <;> omega
theorem row0_32 (l r : Nat) (h : l=32) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 4, 7, 5, 5, 8, 8, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) seed63 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 18 10 4 4 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 7, 6, 3, 5, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4]) seed60 <;> omega
theorem row0_33 (l r : Nat) (h : l=33) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 17 9 3 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [3, 4, 7, 5, 4, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed58 <;> omega
theorem row0_34 (l r : Nat) (h : l=34) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 4, 7, 5, 5, 8, 8, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) seed63 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 18 10 4 4 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 7, 6, 3, 5, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4]) seed60 <;> omega
theorem row0_35 (l r : Nat) (h : l=35) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 17 9 3 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [3, 4, 7, 5, 4, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed58 <;> omega
theorem row0_36 (l r : Nat) (h : l=36) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 4, 7, 5, 5, 8, 8, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) seed63 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 18 10 4 4 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 7, 6, 3, 5, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4]) seed60 <;> omega
theorem row0_37 (l r : Nat) (h : l=37) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 17 9 3 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [3, 4, 7, 5, 4, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed58 <;> omega
theorem row0_38 (l r : Nat) (h : l=38) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 4, 7, 5, 5, 8, 8, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) seed63 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 18 10 4 4 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 7, 6, 3, 5, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4]) seed60 <;> omega
theorem row0_39 (l r : Nat) (h : l=39) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 17 9 3 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [3, 4, 7, 5, 4, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed58 <;> omega
theorem row0_40 (l r : Nat) (h : 40≤l ∧ l%2=0) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 4, 7, 5, 5, 8, 8, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) seed63 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 18 10 4 4 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 7, 6, 3, 5, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4]) seed60 <;> omega
theorem row0_41 (l r : Nat) (h : 40≤l ∧ l%2=1) (le : l≤r) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 17 9 3 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [3, 4, 7, 5, 4, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed58 <;> omega
theorem row1_0 (l r : Nat) (h : r=0) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 7 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 14 7 3 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3]) seed52 <;> omega
theorem row1_1 (l r : Nat) (h : r=1) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 8 0 0 3 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h13 : l=r+12
    · apply useBlock 21 13 3 7 ((l-13)/2) ((r-1)/2) (PathAudit.seq [3, 4, 4, 5, 8, 6, 5, 7, 9, 8, 10, 9, 6, 0, 0, 1, 1, 2, 2, 3, 7]) seed66 <;> omega
    apply useBlock 15 7 4 3 ((l-7)/2) ((r-1)/2) (PathAudit.seq [4, 4, 5, 5, 6, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3]) seed79 <;> omega
theorem row1_2 (l r : Nat) (h : r=2) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 7 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h13 : l=r+11
    · apply useBlock 22 13 3 7 ((l-13)/2) ((r-2)/2) (PathAudit.seq [3, 5, 5, 4, 8, 6, 7, 8, 9, 9, 10, 10, 6, 0, 0, 1, 1, 2, 2, 3, 4, 7]) seed65 <;> omega
    by_cases h15 : l=r+13
    · apply useBlock 24 15 3 8 ((l-15)/2) ((r-2)/2) (PathAudit.seq [3, 5, 5, 4, 7, 6, 8, 7, 9, 9, 10, 10, 11, 11, 6, 0, 0, 1, 1, 2, 2, 3, 4, 8]) seed80 <;> omega
    apply useBlock 16 7 3 4 ((l-7)/2) ((r-2)/2) (PathAudit.seq [3, 6, 5, 5, 7, 7, 6, 0, 0, 1, 1, 2, 2, 3, 4, 4]) seed81 <;> omega
theorem row1_3 (l r : Nat) (h : r=3) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 8 0 0 3 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h11 : l=r+8
    · apply useBlock 21 11 3 7 ((l-11)/2) ((r-3)/2) (PathAudit.seq [3, 4, 4, 5, 5, 7, 9, 8, 10, 9, 6, 0, 0, 1, 1, 2, 2, 3, 8, 6, 7]) seed82 <;> omega
    apply useBlock 15 5 4 3 ((l-5)/2) ((r-3)/2) (PathAudit.seq [4, 6, 7, 5, 6, 0, 0, 1, 1, 2, 2, 3, 5, 4, 3]) seed83 <;> omega
theorem row1_4 (l r : Nat) (h : r=4) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h10 : l=r+6
    · apply useBlock 21 10 4 6 ((l-10)/2) ((r-4)/2) (PathAudit.seq [4, 4, 5, 5, 7, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 8, 6]) seed84 <;> omega
    apply useBlock 7 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h11 : l=r+7
    · apply useBlock 22 11 3 7 ((l-11)/2) ((r-4)/2) (PathAudit.seq [3, 4, 8, 6, 7, 8, 9, 9, 10, 10, 6, 0, 0, 1, 1, 2, 2, 3, 5, 5, 4, 7]) seed85 <;> omega
    by_cases h13 : l=r+9
    · apply useBlock 24 13 3 8 ((l-13)/2) ((r-4)/2) (PathAudit.seq [3, 4, 7, 6, 8, 7, 9, 9, 10, 10, 11, 11, 6, 0, 0, 1, 1, 2, 2, 3, 5, 5, 4, 8]) seed86 <;> omega
    apply useBlock 16 5 3 4 ((l-5)/2) ((r-4)/2) (PathAudit.seq [3, 5, 7, 7, 6, 0, 0, 1, 1, 2, 2, 3, 4, 6, 5, 4]) seed40 <;> omega
theorem row1_5 (l r : Nat) (h : r=5) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h10 : l=r+5
    · apply useBlock 22 10 4 6 ((l-10)/2) ((r-5)/2) (PathAudit.seq [4, 5, 7, 4, 6, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 8, 8, 6]) seed87 <;> omega
    apply useBlock 8 0 0 3 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h9 : l=r+4
    · apply useBlock 21 9 3 7 ((l-9)/2) ((r-5)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 10, 9, 7]) seed88 <;> omega
    by_cases h11 : l=r+6
    · apply useBlock 23 11 3 8 ((l-11)/2) ((r-5)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 10, 8, 7, 7, 6, 0, 0, 1, 1, 2, 2, 3, 9, 10, 11, 9, 8]) seed89 <;> omega
    apply useBlock 15 3 3 4 ((l-3)/2) ((r-5)/2) (PathAudit.seq [3, 4, 6, 0, 0, 1, 1, 2, 2, 3, 5, 6, 7, 5, 4]) seed29 <;> omega
theorem row1_6 (l r : Nat) (h : r=6) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h8 : l=r+2
    · apply useBlock 21 8 4 6 ((l-8)/2) ((r-6)/2) (PathAudit.seq [4, 4, 5, 5, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 8, 7, 6, 6]) seed90 <;> omega
    by_cases h10 : l=r+4
    · apply useBlock 23 10 4 7 ((l-10)/2) ((r-6)/2) (PathAudit.seq [4, 4, 5, 5, 6, 9, 10, 10, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 8, 8, 6, 7]) seed91 <;> omega
    by_cases h12 : l=r+6
    · apply useBlock 25 12 4 8 ((l-12)/2) ((r-6)/2) (PathAudit.seq [4, 4, 5, 5, 6, 8, 10, 10, 11, 11, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 6, 7, 9, 8]) seed92 <;> omega
    apply useBlock 7 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h9 : l=r+3
    · apply useBlock 22 9 3 7 ((l-9)/2) ((r-6)/2) (PathAudit.seq [3, 5, 9, 8, 8, 10, 10, 9, 6, 0, 0, 1, 1, 2, 2, 3, 4, 6, 7, 4, 5, 7]) seed93 <;> omega
    by_cases h11 : l=r+5
    · apply useBlock 24 11 3 8 ((l-11)/2) ((r-6)/2) (PathAudit.seq [3, 6, 8, 7, 9, 9, 10, 10, 11, 11, 6, 0, 0, 1, 1, 2, 2, 3, 4, 4, 7, 5, 5, 8]) seed94 <;> omega
    apply useBlock 16 3 3 4 ((l-3)/2) ((r-6)/2) (PathAudit.seq [3, 5, 6, 0, 0, 1, 1, 2, 2, 3, 4, 6, 7, 7, 5, 4]) seed27 <;> omega
theorem row1_7 (l r : Nat) (h : r=7) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h8 : l=r+1
    · apply useBlock 22 8 4 6 ((l-8)/2) ((r-7)/2) (PathAudit.seq [4, 8, 7, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 8, 6]) seed95 <;> omega
    by_cases h10 : l=r+3
    · apply useBlock 24 10 4 7 ((l-10)/2) ((r-7)/2) (PathAudit.seq [4, 3, 5, 4, 6, 5, 7, 8, 8, 6, 0, 0, 1, 1, 2, 2, 3, 10, 11, 11, 9, 9, 10, 7]) seed96 <;> omega
    apply useBlock 18 4 5 3 ((l-4)/2) ((r-7)/2) (PathAudit.seq [5, 5, 7, 6, 0, 0, 1, 1, 2, 2, 3, 4, 4, 7, 8, 8, 6, 3]) seed97 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h7 : l=r+0
    · apply useBlock 21 7 3 7 ((l-7)/2) ((r-7)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 6, 0, 0, 1, 1, 2, 2, 3, 10, 9, 9, 8, 8, 7, 7]) seed53 <;> omega
    by_cases h9 : l=r+2
    · apply useBlock 23 9 3 8 ((l-9)/2) ((r-7)/2) (PathAudit.seq [3, 4, 4, 5, 5, 6, 7, 8, 6, 0, 0, 1, 1, 2, 2, 3, 9, 7, 11, 10, 10, 9, 8]) seed98 <;> omega
    apply useBlock 17 3 5 3 ((l-3)/2) ((r-7)/2) (PathAudit.seq [5, 6, 6, 0, 0, 1, 1, 2, 2, 3, 7, 7, 8, 5, 4, 4, 3]) seed99 <;> omega
theorem row1_8 (l r : Nat) (h : r=8) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h8 : l=r+0
    · apply useBlock 23 8 4 7 ((l-8)/2) ((r-8)/2) (PathAudit.seq [4, 8, 8, 9, 10, 10, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 9, 6, 7]) seed55 <;> omega
    by_cases h10 : l=r+2
    · apply useBlock 25 10 4 8 ((l-10)/2) ((r-8)/2) (PathAudit.seq [4, 4, 9, 8, 10, 10, 11, 11, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 9, 7, 5, 5, 6, 8]) seed100 <;> omega
    by_cases h12 : l=r+4
    · apply useBlock 27 12 6 7 ((l-12)/2) ((r-8)/2) (PathAudit.seq [6, 6, 10, 9, 9, 8, 12, 10, 11, 12, 13, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 7, 7]) seed101 <;> omega
    apply useBlock 19 4 5 4 ((l-4)/2) ((r-8)/2) (PathAudit.seq [5, 4, 8, 6, 0, 0, 1, 1, 2, 2, 3, 5, 6, 7, 9, 8, 7, 3, 4]) seed102 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h9 : l=r+1
    · apply useBlock 24 9 3 8 ((l-9)/2) ((r-8)/2) (PathAudit.seq [3, 7, 9, 9, 10, 10, 11, 11, 6, 0, 0, 1, 1, 2, 2, 3, 4, 4, 5, 6, 8, 5, 7, 8]) seed103 <;> omega
    by_cases h11 : l=r+3
    · apply useBlock 26 11 3 9 ((l-11)/2) ((r-8)/2) (PathAudit.seq [3, 7, 8, 8, 11, 10, 10, 12, 12, 11, 6, 0, 0, 1, 1, 2, 2, 3, 4, 4, 5, 6, 7, 5, 9, 9]) seed104 <;> omega
    apply useBlock 18 3 4 4 ((l-3)/2) ((r-8)/2) (PathAudit.seq [4, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6, 8, 8, 7, 5, 4]) seed105 <;> omega
theorem row1_9 (l r : Nat) (h : r=9) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h10 : l=r+1
    · apply useBlock 26 10 6 6 ((l-10)/2) ((r-9)/2) (PathAudit.seq [6, 7, 10, 10, 9, 9, 12, 12, 11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 8, 8, 6]) seed106 <;> omega
    apply useBlock 20 4 6 3 ((l-4)/2) ((r-9)/2) (PathAudit.seq [6, 7, 8, 6, 0, 0, 1, 1, 2, 2, 3, 8, 9, 9, 7, 5, 5, 4, 4, 3]) seed107 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h9 : l=r+0
    · apply useBlock 17 9 3 5 ((l-9)/2) ((r-1)/2) (PathAudit.seq [3, 4, 7, 5, 4, 6, 8, 7, 6, 0, 0, 1, 1, 2, 2, 3, 5]) seed58 <;> omega
    by_cases h11 : l=r+2
    · apply useBlock 27 11 4 9 ((l-11)/2) ((r-9)/2) (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 12, 12, 13, 10, 11, 11, 9]) seed108 <;> omega
    apply useBlock 19 3 5 4 ((l-3)/2) ((r-9)/2) (PathAudit.seq [5, 6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 7, 9, 8, 7, 5, 4]) seed109 <;> omega
theorem row1_10 (l r : Nat) (h : r=10) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h10 : l=r+0
    · apply useBlock 27 10 6 7 ((l-10)/2) ((r-10)/2) (PathAudit.seq [6, 6, 9, 10, 12, 9, 11, 12, 13, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 8, 10, 7, 7]) seed59 <;> omega
    apply useBlock 19 2 5 4 ((l-2)/2) ((r-10)/2) (PathAudit.seq [5, 6, 0, 0, 1, 1, 2, 2, 3, 5, 7, 7, 8, 8, 9, 4, 6, 3, 4]) seed110 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h11 : l=r+1
    · apply useBlock 20 11 3 6 ((l-11)/2) ((r-2)/2) (PathAudit.seq [3, 5, 8, 7, 5, 4, 7, 9, 9, 8, 6, 0, 0, 1, 1, 2, 2, 3, 4, 6]) seed111 <;> omega
    apply useBlock 20 3 5 4 ((l-3)/2) ((r-10)/2) (PathAudit.seq [5, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 9, 9, 8, 6, 6, 5, 4, 4]) seed112 <;> omega
theorem row1_11 (l r : Nat) (h : r=11) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 20 2 5 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 6, 9, 9, 8, 8, 6, 5, 4, 4]) seed113 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 19 1 6 3 ((l-1)/2) ((r-11)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3]) seed15 <;> omega
theorem row1_12 (l r : Nat) (h : r=12) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed114 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 22 3 6 4 ((l-3)/2) ((r-12)/2) (PathAudit.seq [6, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 5, 6, 10, 10, 9, 9, 8, 5, 4, 4]) seed115 <;> omega
theorem row1_13 (l r : Nat) (h : r=13) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 22 2 5 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 10, 10, 9, 7, 6, 9, 8, 6, 4, 4, 5]) seed116 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 21 1 6 4 ((l-1)/2) ((r-13)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 10, 9, 9, 8, 8, 7, 7, 5, 5, 6, 3, 4, 4]) seed9 <;> omega
theorem row1_14 (l r : Nat) (h : r=14) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 23 2 6 5 ((l-2)/2) ((r-14)/2) (PathAudit.seq [6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 11, 10, 10, 9, 9, 7, 8, 5, 7, 4, 5]) seed117 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 22 1 6 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 10, 10, 9, 9, 8, 8, 7, 7, 5, 6, 4, 5, 3, 4]) seed2 <;> omega
theorem row1_15 (l r : Nat) (h : r=15) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 24 2 5 6 ((l-2)/2) ((r-15)/2) (PathAudit.seq [5, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 11, 11, 10, 10, 9, 9, 8, 7, 7, 4, 6, 6]) seed118 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 23 1 6 5 ((l-1)/2) ((r-15)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 11, 10, 10, 9, 9, 8, 8, 7, 4, 6, 7, 5, 3, 4, 5]) seed10 <;> omega
theorem row1_16 (l r : Nat) (h : r=16) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 25 2 7 5 ((l-2)/2) ((r-16)/2) (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 11, 12, 10, 11, 8, 10, 7, 8, 6, 6, 5, 5]) seed119 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 24 1 6 5 ((l-1)/2) ((r-16)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7, 6, 5, 7, 3, 4, 4, 5]) seed3 <;> omega
theorem row1_17 (l r : Nat) (h : r=17) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 5 7 ((l-2)/2) ((r-17)/2) (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7]) seed120 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 25 1 7 5 ((l-1)/2) ((r-17)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 12, 10, 11, 9, 10, 8, 9, 7, 8, 5, 6, 6, 4, 4, 5]) seed11 <;> omega
theorem row1_18 (l r : Nat) (h : r=18) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 27 2 6 7 ((l-2)/2) ((r-18)/2) (PathAudit.seq [6, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 12, 13, 11, 12, 10, 10, 7, 11, 8, 8, 6, 5, 5, 7]) seed121 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 26 1 6 6 ((l-1)/2) ((r-18)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 12, 12, 11, 11, 10, 10, 9, 9, 8, 8, 5, 7, 7, 4, 3, 5, 4, 6]) seed4 <;> omega
theorem row1_19 (l r : Nat) (h : r=19) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 28 2 5 8 ((l-2)/2) ((r-19)/2) (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 13, 13, 12, 12, 11, 11, 10, 10, 8, 7, 9, 8]) seed122 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 27 1 6 7 ((l-1)/2) ((r-19)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 13, 12, 12, 11, 11, 10, 10, 9, 9, 8, 5, 7, 8, 6, 4, 5, 3, 4, 7]) seed12 <;> omega
theorem row1_20 (l r : Nat) (h : r=20) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 29 2 6 8 ((l-2)/2) ((r-20)/2) (PathAudit.seq [6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 9, 13, 14, 12, 13, 11, 12, 9, 11, 8, 10, 7, 7, 5, 8]) seed76 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 28 1 6 7 ((l-1)/2) ((r-20)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 8, 6, 7, 8, 3, 4, 4, 5, 5, 7]) seed5 <;> omega
theorem row1_21 (l r : Nat) (h : r=21) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 30 2 5 9 ((l-2)/2) ((r-21)/2) (PathAudit.seq [5, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 7, 4, 6, 6, 8, 7, 9, 9]) seed123 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 29 1 6 8 ((l-1)/2) ((r-21)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 7, 7, 8, 5, 6, 4, 5, 3, 4, 8]) seed13 <;> omega
theorem row1_22 (l r : Nat) (h : r=22) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 31 2 7 8 ((l-2)/2) ((r-22)/2) (PathAudit.seq [7, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 9, 7, 6, 6, 8]) seed77 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 30 1 6 8 ((l-1)/2) ((r-22)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 7, 7, 8, 5, 5, 6, 3, 4, 4, 8]) seed6 <;> omega
theorem row1_23 (l r : Nat) (h : r=23) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 20 2 5 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 6, 9, 9, 8, 8, 6, 5, 4, 4]) seed113 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 31 1 6 9 ((l-1)/2) ((r-23)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 5, 6, 4, 5, 3, 4, 9]) seed14 <;> omega
theorem row1_24 (l r : Nat) (h : r=24) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 33 2 6 10 ((l-2)/2) ((r-24)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 15, 16, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 10]) seed78 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 32 1 6 9 ((l-1)/2) ((r-24)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3, 9]) seed7 <;> omega
theorem row1_25 (l r : Nat) (h : r=25) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 20 2 5 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 6, 9, 9, 8, 8, 6, 5, 4, 4]) seed113 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 19 1 6 3 ((l-1)/2) ((r-11)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3]) seed15 <;> omega
theorem row1_26 (l r : Nat) (h : r=26) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed114 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 22 3 6 4 ((l-3)/2) ((r-12)/2) (PathAudit.seq [6, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 5, 6, 10, 10, 9, 9, 8, 5, 4, 4]) seed115 <;> omega
theorem row1_27 (l r : Nat) (h : r=27) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 20 2 5 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 6, 9, 9, 8, 8, 6, 5, 4, 4]) seed113 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 19 1 6 3 ((l-1)/2) ((r-11)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3]) seed15 <;> omega
theorem row1_28 (l r : Nat) (h : r=28) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed114 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 22 1 6 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 10, 10, 9, 9, 8, 8, 7, 7, 5, 6, 4, 5, 3, 4]) seed2 <;> omega
theorem row1_29 (l r : Nat) (h : r=29) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 20 2 5 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 6, 9, 9, 8, 8, 6, 5, 4, 4]) seed113 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 19 1 6 3 ((l-1)/2) ((r-11)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3]) seed15 <;> omega
theorem row1_30 (l r : Nat) (h : r=30) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed114 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 22 1 6 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 10, 10, 9, 9, 8, 8, 7, 7, 5, 6, 4, 5, 3, 4]) seed2 <;> omega
theorem row1_31 (l r : Nat) (h : r=31) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 20 2 5 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 6, 9, 9, 8, 8, 6, 5, 4, 4]) seed113 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 19 1 6 3 ((l-1)/2) ((r-11)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3]) seed15 <;> omega
theorem row1_32 (l r : Nat) (h : r=32) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed114 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 22 1 6 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 10, 10, 9, 9, 8, 8, 7, 7, 5, 6, 4, 5, 3, 4]) seed2 <;> omega
theorem row1_33 (l r : Nat) (h : r=33) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 20 2 5 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 6, 9, 9, 8, 8, 6, 5, 4, 4]) seed113 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 19 1 6 3 ((l-1)/2) ((r-11)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3]) seed15 <;> omega
theorem row1_34 (l r : Nat) (h : r=34) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed114 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 22 1 6 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 10, 10, 9, 9, 8, 8, 7, 7, 5, 6, 4, 5, 3, 4]) seed2 <;> omega
theorem row1_35 (l r : Nat) (h : r=35) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 20 2 5 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 6, 9, 9, 8, 8, 6, 5, 4, 4]) seed113 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 19 1 6 3 ((l-1)/2) ((r-11)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3]) seed15 <;> omega
theorem row1_36 (l r : Nat) (h : r=36) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed114 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 22 1 6 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 10, 10, 9, 9, 8, 8, 7, 7, 5, 6, 4, 5, 3, 4]) seed2 <;> omega
theorem row1_37 (l r : Nat) (h : r=37) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 20 2 5 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 6, 9, 9, 8, 8, 6, 5, 4, 4]) seed113 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 19 1 6 3 ((l-1)/2) ((r-11)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3]) seed15 <;> omega
theorem row1_38 (l r : Nat) (h : r=38) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed114 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 22 1 6 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 10, 10, 9, 9, 8, 8, 7, 7, 5, 6, 4, 5, 3, 4]) seed2 <;> omega
theorem row1_39 (l r : Nat) (h : r=39) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 20 2 5 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 6, 9, 9, 8, 8, 6, 5, 4, 4]) seed113 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 19 1 6 3 ((l-1)/2) ((r-11)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3]) seed15 <;> omega
theorem row1_40 (l r : Nat) (h : 40≤r ∧ r%2=0) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed114 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 22 1 6 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 10, 10, 9, 9, 8, 8, 7, 7, 5, 6, 4, 5, 3, 4]) seed2 <;> omega
theorem row1_41 (l r : Nat) (h : 40≤r ∧ r%2=1) (le : r≤l) (lo : 14≤l+r) : Fits (l+r+7) 6 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 20 2 5 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 6, 9, 9, 8, 8, 6, 5, 4, 4]) seed113 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 19 1 6 3 ((l-1)/2) ((r-11)/2) (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3]) seed15 <;> omega
theorem large (n : Nat) (hn : 21≤n) : AllAt n 6 true := by
  intro l hl
  let r := n-l-7
  have e : n=l+r+7 := by unfold r; omega
  rw [e]
  by_cases le : l≤r
  · have low : 14≤l+r := by omega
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
  · have low : 14≤l+r := by omega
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
theorem alphaYes7 : AllAt 7 6 true := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply useBlock 7 0 0 3 0 0 (PathAudit.seq [0, 0, 1, 1, 2, 2, 3])
    · decide +kernel
    all_goals omega
  omega
theorem alphaYes19 : AllAt 19 6 true := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply useBlock 19 0 0 9 0 0 (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9])
    · decide +kernel
    all_goals omega
  by_cases h1 : p=1
  · subst p
    apply useBlock 19 1 6 3 0 0 (PathAudit.seq [6, 0, 0, 1, 1, 2, 2, 3, 9, 8, 8, 7, 7, 6, 5, 5, 4, 4, 3])
    · decide +kernel
    all_goals omega
  by_cases h2 : p=2
  · subst p
    apply useBlock 19 2 4 5 0 0 (PathAudit.seq [4, 6, 0, 0, 1, 1, 2, 2, 3, 4, 9, 8, 8, 7, 7, 5, 6, 3, 5])
    · decide +kernel
    all_goals omega
  by_cases h3 : p=3
  · subst p
    apply useBlock 19 3 4 5 0 0 (PathAudit.seq [4, 4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 6, 8, 9, 7, 8, 5, 5])
    · decide +kernel
    all_goals omega
  by_cases h4 : p=4
  · subst p
    apply useBlock 19 4 4 5 0 0 (PathAudit.seq [4, 4, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 6, 9, 8, 8, 5, 5])
    · decide +kernel
    all_goals omega
  by_cases h5 : p=5
  · subst p
    apply useBlock 19 5 4 5 0 0 (PathAudit.seq [4, 4, 6, 5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 8, 7, 9, 8, 5])
    · decide +kernel
    all_goals omega
  by_cases h6 : p=6
  · subst p
    apply useBlock 19 6 4 5 0 0 (PathAudit.seq [4, 4, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 6, 8, 5, 5])
    · decide +kernel
    all_goals omega
  by_cases h7 : p=7
  · subst p
    apply useBlock 19 7 4 5 0 0 (PathAudit.seq [4, 4, 9, 8, 8, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 6, 5, 5])
    · decide +kernel
    all_goals omega
  by_cases h8 : p=8
  · subst p
    apply useBlock 19 8 4 5 0 0 (PathAudit.seq [4, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 5, 5])
    · decide +kernel
    all_goals omega
  by_cases h9 : p=9
  · subst p
    apply useBlock 19 9 4 5 0 0 (PathAudit.seq [4, 6, 7, 5, 6, 8, 9, 7, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5])
    · decide +kernel
    all_goals omega
  by_cases h10 : p=10
  · subst p
    apply useBlock 19 10 4 5 0 0 (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5])
    · decide +kernel
    all_goals omega
  by_cases h11 : p=11
  · subst p
    apply useBlock 19 11 4 5 0 0 (PathAudit.seq [4, 6, 3, 4, 7, 5, 8, 7, 9, 8, 6, 0, 0, 1, 1, 2, 2, 3, 5])
    · decide +kernel
    all_goals omega
  by_cases h12 : p=12
  · subst p
    apply useBlock 19 12 6 3 0 0 (PathAudit.seq [6, 4, 5, 3, 4, 7, 7, 5, 8, 8, 9, 6, 0, 0, 1, 1, 2, 2, 3])
    · decide +kernel
    all_goals omega
  omega
theorem alpha (n : Nat) (hn : 7≤n) : AllAt n 6 true ↔ n=7 ∨ n=19 ∨ 21≤n := by
  constructor
  · intro H
    by_cases h : n=7
    · exact Or.inl h
    have e := secondEdge (s:=6) (by decide) (by omega : 1+6<n) (H 1 (by omega))
    have lower := e.1
    have evenBound := e.2
    omega
  · intro h
    by_cases e7 : n=7
    · subst n; exact alphaYes7
    by_cases e19 : n=19
    · subst n; exact alphaYes19
    exact large n (by omega)
theorem ordinaryYes7 : AllAt 7 6 false := by
  intro p hp
  exact weaken (alphaYes7 p hp)
theorem oNo8 : ¬AllAt 8 6 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (0, 1)] <;> decide +kernel
theorem oNo9 : ¬AllAt 9 6 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (0, 1), (8, 7)] <;> decide +kernel
theorem oNo10 : ¬AllAt 10 6 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (0, 1), (8, 7), (9, 8)] <;> decide +kernel
theorem ordinaryYes11 : AllAt 11 6 false := by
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
    apply plain (PathAudit.seq [6, 7, 4, 0, 10, 1, 9, 2, 8, 3, 5])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [6, 5, 7, 4, 0, 10, 1, 9, 2, 8, 3])
    decide +kernel
  omega
theorem ordinaryYes12 : AllAt 12 6 false := by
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
    apply plain (PathAudit.seq [8, 6, 5, 0, 11, 1, 10, 2, 9, 3, 7, 4])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [4, 8, 7, 5, 0, 11, 1, 10, 2, 9, 3, 6])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [7, 4, 8, 6, 5, 0, 11, 1, 10, 2, 9, 3])
    decide +kernel
  omega
theorem ordinaryYes13 : AllAt 13 6 false := by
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
    apply plain (PathAudit.seq [7, 8, 4, 9, 6, 0, 12, 1, 11, 2, 10, 3, 5])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [7, 8, 5, 9, 4, 6, 0, 12, 1, 11, 2, 10, 3])
    decide +kernel
  omega
theorem ordinaryYes14 : AllAt 14 6 false := by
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
    apply plain (PathAudit.seq [9, 6, 5, 7, 0, 13, 1, 12, 2, 11, 3, 8, 4, 10])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [9, 4, 10, 6, 7, 0, 13, 1, 12, 2, 11, 3, 5, 8])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [9, 8, 4, 10, 5, 7, 0, 13, 1, 12, 2, 11, 3, 6])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [6, 8, 9, 5, 10, 4, 7, 0, 13, 1, 12, 2, 11, 3])
    decide +kernel
  omega
theorem ordinaryYes15 : AllAt 15 6 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 14, 1, 13, 2, 12, 3, 11, 4, 10, 5, 9, 6, 8, 7])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [5, 0, 14, 1, 13, 2, 12, 3, 11, 4, 10, 6, 9, 7, 8])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [7, 5, 0, 14, 1, 13, 2, 12, 3, 11, 4, 10, 6, 9, 8])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [8, 7, 5, 0, 14, 1, 13, 2, 12, 3, 11, 4, 10, 6, 9])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [9, 7, 8, 5, 0, 14, 1, 13, 2, 12, 3, 11, 4, 10, 6])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [10, 5, 11, 4, 8, 0, 14, 1, 13, 2, 12, 3, 6, 7, 9])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [6, 11, 4, 10, 7, 8, 0, 14, 1, 13, 2, 12, 3, 5, 9])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [7, 9, 10, 5, 11, 4, 8, 0, 14, 1, 13, 2, 12, 3, 6])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [10, 4, 11, 6, 7, 9, 5, 8, 0, 14, 1, 13, 2, 12, 3])
    decide +kernel
  omega
theorem ordinaryYes16 : AllAt 16 6 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 15, 1, 14, 2, 13, 3, 12, 4, 11, 5, 10, 6, 9, 7, 8])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [6, 0, 15, 1, 14, 2, 13, 3, 12, 4, 11, 7, 9, 8, 5, 10])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [7, 6, 0, 15, 1, 14, 2, 13, 3, 12, 4, 11, 8, 10, 5, 9])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [9, 8, 6, 0, 15, 1, 14, 2, 13, 3, 12, 4, 11, 7, 10, 5])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [7, 5, 10, 6, 0, 15, 1, 14, 2, 13, 3, 12, 4, 11, 8, 9])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [8, 7, 11, 6, 9, 0, 15, 1, 14, 2, 13, 3, 5, 12, 4, 10])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [5, 12, 4, 10, 8, 9, 0, 15, 1, 14, 2, 13, 3, 6, 11, 7])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [8, 7, 11, 4, 12, 6, 9, 0, 15, 1, 14, 2, 13, 3, 5, 10])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [10, 8, 7, 11, 5, 12, 4, 9, 0, 15, 1, 14, 2, 13, 3, 6])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [7, 6, 10, 8, 11, 5, 12, 4, 9, 0, 15, 1, 14, 2, 13, 3])
    decide +kernel
  omega
theorem ordinaryYes17 : AllAt 17 6 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 16, 1, 15, 2, 14, 3, 13, 4, 12, 5, 11, 6, 10, 7, 9, 8])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [6, 0, 16, 1, 15, 2, 14, 3, 13, 4, 12, 5, 10, 7, 11, 9, 8])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [9, 6, 0, 16, 1, 15, 2, 14, 3, 13, 4, 12, 5, 10, 8, 7, 11])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [9, 8, 6, 0, 16, 1, 15, 2, 14, 3, 13, 4, 12, 5, 10, 7, 11])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [7, 11, 8, 6, 0, 16, 1, 15, 2, 14, 3, 13, 4, 12, 5, 10, 9])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [8, 7, 11, 9, 6, 0, 16, 1, 15, 2, 14, 3, 13, 4, 12, 5, 10])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [7, 12, 4, 13, 6, 10, 0, 16, 1, 15, 2, 14, 3, 5, 11, 8, 9])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [11, 7, 12, 5, 13, 4, 10, 0, 16, 1, 15, 2, 14, 3, 6, 8, 9])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [9, 7, 8, 12, 5, 13, 4, 10, 0, 16, 1, 15, 2, 14, 3, 6, 11])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [8, 9, 11, 7, 12, 5, 13, 4, 10, 0, 16, 1, 15, 2, 14, 3, 6])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [11, 6, 9, 7, 8, 12, 5, 13, 4, 10, 0, 16, 1, 15, 2, 14, 3])
    decide +kernel
  omega
theorem ordinaryYes18 : AllAt 18 6 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 17, 1, 16, 2, 15, 3, 14, 4, 13, 5, 12, 6, 11, 7, 10, 8, 9])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [6, 0, 17, 1, 16, 2, 15, 3, 14, 4, 13, 5, 12, 7, 11, 8, 10, 9])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [9, 6, 0, 17, 1, 16, 2, 15, 3, 14, 4, 13, 5, 12, 7, 11, 10, 8])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [7, 11, 6, 0, 17, 1, 16, 2, 15, 3, 14, 4, 13, 5, 12, 9, 8, 10])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [10, 8, 9, 6, 0, 17, 1, 16, 2, 15, 3, 14, 4, 13, 5, 12, 7, 11])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [8, 11, 9, 10, 6, 0, 17, 1, 16, 2, 15, 3, 14, 4, 13, 5, 12, 7])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [9, 10, 7, 13, 6, 11, 0, 17, 1, 16, 2, 15, 3, 5, 14, 4, 12, 8])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [10, 7, 13, 4, 14, 6, 11, 0, 17, 1, 16, 2, 15, 3, 5, 12, 8, 9])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [9, 10, 7, 13, 4, 14, 6, 11, 0, 17, 1, 16, 2, 15, 3, 5, 12, 8])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [7, 12, 5, 13, 4, 14, 8, 9, 11, 0, 17, 1, 16, 2, 15, 3, 6, 10])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [9, 10, 8, 12, 7, 13, 5, 14, 4, 11, 0, 17, 1, 16, 2, 15, 3, 6])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [10, 9, 6, 8, 12, 7, 13, 5, 14, 4, 11, 0, 17, 1, 16, 2, 15, 3])
    decide +kernel
  omega
theorem ordinaryYes19 : AllAt 19 6 false := by
  intro p hp
  exact weaken (alphaYes19 p hp)
theorem ordinaryYes20 : AllAt 20 6 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 19, 1, 18, 2, 17, 3, 16, 4, 15, 5, 14, 6, 13, 7, 12, 8, 11, 9, 10])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [7, 0, 19, 1, 18, 2, 17, 3, 16, 4, 15, 5, 14, 6, 12, 8, 13, 10, 9, 11])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [9, 7, 0, 19, 1, 18, 2, 17, 3, 16, 4, 15, 5, 14, 6, 12, 8, 13, 10, 11])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [9, 10, 7, 0, 19, 1, 18, 2, 17, 3, 16, 4, 15, 5, 14, 6, 12, 8, 13, 11])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [11, 9, 10, 7, 0, 19, 1, 18, 2, 17, 3, 16, 4, 15, 5, 14, 6, 12, 8, 13])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [9, 13, 8, 10, 7, 0, 19, 1, 18, 2, 17, 3, 16, 4, 15, 5, 14, 6, 12, 11])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [10, 11, 8, 13, 9, 7, 0, 19, 1, 18, 2, 17, 3, 16, 4, 15, 5, 14, 6, 12])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [10, 9, 11, 7, 14, 8, 13, 0, 19, 1, 18, 2, 17, 3, 6, 15, 5, 16, 4, 12])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [9, 14, 7, 15, 5, 16, 4, 13, 0, 19, 1, 18, 2, 17, 3, 6, 12, 8, 10, 11])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [12, 8, 14, 7, 15, 5, 16, 4, 13, 0, 19, 1, 18, 2, 17, 3, 6, 11, 9, 10])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [10, 11, 9, 14, 7, 15, 5, 16, 4, 13, 0, 19, 1, 18, 2, 17, 3, 6, 12, 8])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [9, 10, 12, 8, 14, 7, 15, 5, 16, 4, 13, 0, 19, 1, 18, 2, 17, 3, 6, 11])
    decide +kernel
  by_cases h12 : p=12
  · subst p
    apply plain (PathAudit.seq [9, 14, 6, 12, 10, 11, 8, 15, 5, 16, 4, 13, 0, 19, 1, 18, 2, 17, 3, 7])
    decide +kernel
  by_cases h13 : p=13
  · subst p
    apply plain (PathAudit.seq [11, 6, 10, 12, 9, 8, 14, 7, 15, 5, 16, 4, 13, 0, 19, 1, 18, 2, 17, 3])
    decide +kernel
  omega
theorem ordinary (n : Nat) (hn : 7≤n) : AllAt n 6 false ↔ n=7 ∨ 11≤n := by
  constructor
  · intro H
    have ne8 : n≠8 := by intro he; subst n; exact oNo8 H
    have ne9 : n≠9 := by intro he; subst n; exact oNo9 H
    have ne10 : n≠10 := by intro he; subst n; exact oNo10 H
    omega
  · intro h
    by_cases e7 : n=7
    · subst n; exact ordinaryYes7
    by_cases e11 : n=11
    · subst n; exact ordinaryYes11
    by_cases e12 : n=12
    · subst n; exact ordinaryYes12
    by_cases e13 : n=13
    · subst n; exact ordinaryYes13
    by_cases e14 : n=14
    · subst n; exact ordinaryYes14
    by_cases e15 : n=15
    · subst n; exact ordinaryYes15
    by_cases e16 : n=16
    · subst n; exact ordinaryYes16
    by_cases e17 : n=17
    · subst n; exact ordinaryYes17
    by_cases e18 : n=18
    · subst n; exact ordinaryYes18
    by_cases e19 : n=19
    · subst n; exact ordinaryYes19
    by_cases e20 : n=20
    · subst n; exact ordinaryYes20
    exact fun p hp => weaken (large n (by omega) p hp)
#check alpha
#print axioms alpha
#check ordinary
#print axioms ordinary
end Runs6
