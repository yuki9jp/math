import Endpoint
open PathAudit
namespace Runs7
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000
theorem seed0 : SeedOK 8 7 0 0 3 (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3]) = true := by decide +kernel
theorem seed1 : SeedOK 9 7 0 0 4 (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4]) = true := by decide +kernel
theorem seed2 : SeedOK 23 7 1 7 4 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 10, 11, 9, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4]) = true := by decide +kernel
theorem seed3 : SeedOK 25 7 1 7 5 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 12, 10, 11, 9, 10, 8, 9, 7, 8, 5, 6, 6, 4, 4, 5]) = true := by decide +kernel
theorem seed4 : SeedOK 27 7 1 7 6 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 12, 13, 11, 12, 10, 11, 9, 10, 8, 9, 7, 5, 6, 8, 5, 4, 4, 6]) = true := by decide +kernel
theorem seed5 : SeedOK 29 7 1 8 6 (PathAudit.seq [8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 7, 8, 9, 5, 4, 6, 5, 7, 6]) = true := by decide +kernel
theorem seed6 : SeedOK 31 7 1 7 8 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 10, 8, 6, 7, 9, 6, 5, 5, 4, 4, 8]) = true := by decide +kernel
theorem seed7 : SeedOK 33 7 1 7 9 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 10, 7, 8, 8, 6, 6, 5, 5, 4, 4, 9]) = true := by decide +kernel
theorem seed8 : SeedOK 35 7 1 7 10 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 4, 10]) = true := by decide +kernel
theorem seed9 : SeedOK 37 7 1 7 11 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 16, 18, 17, 16, 15, 17, 13, 15, 14, 13, 12, 14, 10, 12, 11, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4, 9, 11]) = true := by decide +kernel
theorem seed10 : SeedOK 24 7 1 7 4 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 4]) = true := by decide +kernel
theorem seed11 : SeedOK 26 7 1 7 5 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 12, 12, 11, 11, 10, 10, 9, 9, 8, 8, 6, 6, 7, 4, 4, 5, 5]) = true := by decide +kernel
theorem seed12 : SeedOK 28 7 1 7 6 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 8, 6, 7, 8, 4, 4, 5, 5, 6]) = true := by decide +kernel
theorem seed13 : SeedOK 30 7 1 7 7 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 6, 8, 8, 4, 4, 5, 5, 6, 7]) = true := by decide +kernel
theorem seed14 : SeedOK 32 7 1 7 8 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 8, 7, 9, 5, 6, 6, 4, 4, 5, 8]) = true := by decide +kernel
theorem seed15 : SeedOK 34 7 1 7 9 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4, 9]) = true := by decide +kernel
theorem seed16 : SeedOK 36 7 1 7 10 (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 16, 17, 17, 15, 15, 16, 13, 14, 14, 12, 11, 13, 12, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4, 9, 11, 10]) = true := by decide +kernel
theorem seed17 : SeedOK 38 7 1 8 10 (PathAudit.seq [8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 9, 10, 11, 7, 8, 9, 7, 6, 6, 5, 5, 4, 10]) = true := by decide +kernel
theorem seed18 : SeedOK 24 7 2 5 6 (PathAudit.seq [5, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 11, 11, 10, 10, 9, 9, 8, 7, 7, 4, 6, 6]) = true := by decide +kernel
theorem seed19 : SeedOK 26 7 2 4 8 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 12, 12, 11, 11, 10, 10, 9, 7, 5, 8, 6, 9, 8]) = true := by decide +kernel
theorem seed20 : SeedOK 28 7 2 4 9 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 13, 13, 12, 12, 11, 11, 10, 10, 8, 9, 6, 8, 5, 7, 9]) = true := by decide +kernel
theorem seed21 : SeedOK 20 7 2 4 5 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 9, 9, 8, 8, 6, 7, 5]) = true := by decide +kernel
theorem seed22 : SeedOK 23 7 2 4 7 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 10, 11, 9, 10, 8, 9, 6, 8, 5, 7]) = true := by decide +kernel
theorem seed23 : SeedOK 25 7 2 4 8 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 10, 11, 11, 12, 8, 9, 9, 10, 5, 7, 6, 8]) = true := by decide +kernel
theorem seed24 : SeedOK 27 7 2 4 9 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 12, 13, 11, 12, 10, 11, 9, 10, 6, 8, 5, 7, 8, 9]) = true := by decide +kernel
theorem seed25 : SeedOK 29 7 2 4 10 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 13, 14, 12, 13, 11, 12, 10, 11, 9, 9, 8, 8, 6, 7, 5, 10]) = true := by decide +kernel
theorem seed26 : SeedOK 31 7 2 4 11 (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 13, 15, 14, 13, 12, 14, 10, 12, 11, 10, 8, 9, 6, 8, 5, 7, 9, 11]) = true := by decide +kernel
theorem seed27 : SeedOK 23 7 3 4 7 (PathAudit.seq [4, 5, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 10, 11, 9, 10, 8, 9, 6, 5, 7, 7]) = true := by decide +kernel
theorem seed28 : SeedOK 25 7 3 4 8 (PathAudit.seq [4, 4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 12, 11, 11, 10, 10, 9, 6, 8, 9, 7, 5, 5, 8]) = true := by decide +kernel
theorem seed29 : SeedOK 27 7 3 4 9 (PathAudit.seq [4, 5, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 12, 13, 11, 12, 10, 11, 9, 10, 6, 5, 7, 7, 8, 9]) = true := by decide +kernel
theorem seed30 : SeedOK 19 7 3 4 5 (PathAudit.seq [4, 4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 6, 8, 9, 7, 8, 5, 5]) = true := by decide +kernel
theorem seed31 : SeedOK 24 7 3 4 7 (PathAudit.seq [4, 8, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 5, 6, 11, 11, 10, 10, 9, 9, 6, 7, 7]) = true := by decide +kernel
theorem seed32 : SeedOK 26 7 3 4 8 (PathAudit.seq [4, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 5, 6, 6, 12, 12, 11, 11, 10, 10, 9, 7, 7, 8]) = true := by decide +kernel
theorem seed33 : SeedOK 18 7 3 4 4 (PathAudit.seq [4, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6, 8, 8, 7, 5, 4]) = true := by decide +kernel
theorem seed34 : SeedOK 24 7 4 5 6 (PathAudit.seq [5, 8, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 10, 11, 11, 9, 7, 8, 6]) = true := by decide +kernel
theorem seed35 : SeedOK 26 7 4 4 8 (PathAudit.seq [4, 10, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 6, 9, 11, 12, 12, 10, 9, 8, 8]) = true := by decide +kernel
theorem seed36 : SeedOK 28 7 4 4 9 (PathAudit.seq [4, 11, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 6, 8, 8, 9, 12, 12, 13, 13, 10, 10, 9]) = true := by decide +kernel
theorem seed37 : SeedOK 20 7 4 4 5 (PathAudit.seq [4, 4, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 8, 9, 9, 7, 6, 5, 5]) = true := by decide +kernel
theorem seed38 : SeedOK 23 7 4 4 7 (PathAudit.seq [4, 8, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 8, 6, 9, 10, 11, 9, 7]) = true := by decide +kernel
theorem seed39 : SeedOK 25 7 4 4 8 (PathAudit.seq [4, 9, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 8, 9, 10, 12, 11, 10, 6, 8]) = true := by decide +kernel
theorem seed40 : SeedOK 27 7 4 4 9 (PathAudit.seq [4, 6, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 8, 5, 6, 8, 7, 9, 13, 12, 12, 11, 10, 10, 9]) = true := by decide +kernel
theorem seed41 : SeedOK 19 7 4 4 5 (PathAudit.seq [4, 4, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 6, 9, 8, 8, 5, 5]) = true := by decide +kernel
theorem seed42 : SeedOK 23 7 5 4 7 (PathAudit.seq [4, 5, 9, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 7, 5, 6, 10, 10, 11, 8, 7]) = true := by decide +kernel
theorem seed43 : SeedOK 25 7 5 4 8 (PathAudit.seq [4, 4, 5, 5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 12, 11, 11, 10, 9, 9, 6, 7, 10, 6, 8]) = true := by decide +kernel
theorem seed44 : SeedOK 27 7 5 4 9 (PathAudit.seq [4, 5, 5, 10, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 7, 6, 6, 10, 12, 13, 11, 12, 9, 11, 8, 9]) = true := by decide +kernel
theorem seed45 : SeedOK 19 7 5 4 5 (PathAudit.seq [4, 4, 6, 5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 8, 7, 9, 8, 5]) = true := by decide +kernel
theorem seed46 : SeedOK 24 7 5 4 7 (PathAudit.seq [4, 8, 9, 10, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 5, 6, 9, 11, 11, 10, 6, 7, 7]) = true := by decide +kernel
theorem seed47 : SeedOK 26 7 5 4 8 (PathAudit.seq [4, 7, 10, 11, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 5, 9, 9, 11, 12, 12, 10, 6, 6, 7, 8]) = true := by decide +kernel
theorem seed48 : SeedOK 18 7 5 4 4 (PathAudit.seq [4, 6, 8, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6, 7, 5, 4]) = true := by decide +kernel
theorem seed49 : SeedOK 24 7 6 5 6 (PathAudit.seq [5, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 10, 9, 7, 8, 6]) = true := by decide +kernel
theorem seed50 : SeedOK 26 7 6 4 8 (PathAudit.seq [4, 10, 12, 12, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 6, 9, 11, 10, 9, 8, 8]) = true := by decide +kernel
theorem seed51 : SeedOK 18 7 6 4 4 (PathAudit.seq [4, 5, 8, 8, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6, 6, 4]) = true := by decide +kernel
theorem seed52 : SeedOK 23 7 6 4 7 (PathAudit.seq [4, 4, 8, 8, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 9, 11, 10, 9, 5, 5, 6, 7]) = true := by decide +kernel
theorem seed53 : SeedOK 25 7 6 4 8 (PathAudit.seq [4, 4, 5, 9, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 8, 9, 10, 12, 11, 10, 6, 6, 5, 8]) = true := by decide +kernel
theorem seed54 : SeedOK 27 7 6 5 8 (PathAudit.seq [5, 5, 10, 10, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 11, 13, 12, 11, 8, 9, 7, 6, 6, 8]) = true := by decide +kernel
theorem seed55 : SeedOK 19 7 6 4 5 (PathAudit.seq [4, 4, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 6, 8, 5, 5]) = true := by decide +kernel
theorem seed56 : SeedOK 23 7 7 4 7 (PathAudit.seq [4, 5, 5, 6, 6, 7, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 10, 10, 11, 8, 9, 9, 7]) = true := by decide +kernel
theorem seed57 : SeedOK 15 7 7 4 3 (PathAudit.seq [4, 4, 5, 5, 6, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3]) = true := by decide +kernel
theorem seed58 : SeedOK 24 7 7 4 7 (PathAudit.seq [4, 6, 10, 10, 11, 11, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 9, 9, 8, 7, 5, 6, 7]) = true := by decide +kernel
theorem seed59 : SeedOK 26 7 7 4 8 (PathAudit.seq [4, 7, 10, 12, 12, 11, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 5, 9, 9, 11, 10, 6, 6, 7, 8]) = true := by decide +kernel
theorem seed60 : SeedOK 18 7 7 4 4 (PathAudit.seq [4, 7, 6, 6, 8, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 5, 4]) = true := by decide +kernel
theorem seed61 : SeedOK 24 7 8 5 6 (PathAudit.seq [5, 7, 8, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 9, 10, 7, 6]) = true := by decide +kernel
theorem seed62 : SeedOK 25 7 8 4 8 (PathAudit.seq [4, 8, 10, 10, 11, 11, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 9, 6, 7, 9, 8]) = true := by decide +kernel
theorem seed63 : SeedOK 27 7 8 5 8 (PathAudit.seq [5, 5, 9, 11, 12, 12, 13, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 10, 11, 8, 10, 6, 6, 7, 8]) = true := by decide +kernel
theorem seed64 : SeedOK 19 7 8 4 5 (PathAudit.seq [4, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 5, 5]) = true := by decide +kernel
theorem seed65 : SeedOK 27 7 9 4 9 (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 13, 12, 12, 11, 11, 10, 10, 9, 9]) = true := by decide +kernel
theorem seed66 : SeedOK 17 7 9 5 3 (PathAudit.seq [5, 4, 4, 6, 6, 5, 8, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3]) = true := by decide +kernel
theorem seed67 : SeedOK 26 7 9 4 8 (PathAudit.seq [4, 9, 9, 10, 11, 11, 12, 12, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 5, 6, 6, 10, 7, 7, 8]) = true := by decide +kernel
theorem seed68 : SeedOK 18 7 9 4 4 (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4]) = true := by decide +kernel
theorem seed69 : SeedOK 28 7 10 4 9 (PathAudit.seq [4, 8, 10, 11, 11, 12, 12, 13, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 8, 6, 9, 10, 7, 9]) = true := by decide +kernel
theorem seed70 : SeedOK 19 7 10 4 5 (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) = true := by decide +kernel
theorem seed71 : SeedOK 21 7 11 4 6 (PathAudit.seq [4, 5, 9, 7, 5, 6, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6]) = true := by decide +kernel
theorem seed72 : SeedOK 20 7 11 4 5 (PathAudit.seq [4, 6, 5, 4, 8, 7, 6, 8, 9, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) = true := by decide +kernel
theorem seed73 : SeedOK 22 7 12 4 6 (PathAudit.seq [4, 5, 8, 4, 6, 8, 7, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6]) = true := by decide +kernel
theorem seed74 : SeedOK 21 7 12 4 6 (PathAudit.seq [4, 4, 7, 5, 5, 8, 8, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) = true := by decide +kernel
theorem seed75 : SeedOK 23 7 13 4 7 (PathAudit.seq [4, 5, 5, 8, 6, 6, 9, 7, 10, 9, 11, 10, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7]) = true := by decide +kernel
theorem seed76 : SeedOK 22 7 13 4 6 (PathAudit.seq [4, 4, 6, 5, 9, 8, 5, 7, 8, 10, 10, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) = true := by decide +kernel
theorem seed77 : SeedOK 24 7 14 5 6 (PathAudit.seq [5, 4, 7, 5, 9, 7, 6, 9, 8, 10, 10, 11, 11, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6]) = true := by decide +kernel
theorem seed78 : SeedOK 23 7 14 4 7 (PathAudit.seq [4, 4, 5, 6, 6, 9, 9, 5, 8, 8, 11, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7]) = true := by decide +kernel
theorem seed79 : SeedOK 25 7 15 4 8 (PathAudit.seq [4, 4, 5, 5, 6, 8, 10, 10, 11, 11, 12, 7, 9, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 8]) = true := by decide +kernel
theorem seed80 : SeedOK 24 7 15 4 7 (PathAudit.seq [4, 4, 5, 6, 6, 8, 8, 5, 10, 9, 9, 11, 11, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7]) = true := by decide +kernel
theorem seed81 : SeedOK 26 7 16 4 8 (PathAudit.seq [4, 4, 9, 6, 5, 5, 7, 9, 8, 10, 10, 11, 11, 12, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 8]) = true := by decide +kernel
theorem seed82 : SeedOK 25 7 16 4 8 (PathAudit.seq [4, 4, 5, 5, 7, 6, 9, 8, 6, 10, 10, 9, 12, 11, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8]) = true := by decide +kernel
theorem seed83 : SeedOK 27 7 17 4 9 (PathAudit.seq [4, 5, 5, 6, 6, 9, 7, 7, 10, 8, 11, 10, 12, 11, 13, 12, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 9]) = true := by decide +kernel
theorem seed84 : SeedOK 26 7 17 4 8 (PathAudit.seq [4, 4, 5, 5, 8, 6, 6, 9, 9, 7, 10, 10, 11, 11, 12, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8]) = true := by decide +kernel
theorem seed85 : SeedOK 28 7 18 4 9 (PathAudit.seq [4, 4, 9, 10, 7, 5, 5, 6, 8, 8, 10, 11, 11, 12, 12, 13, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 9]) = true := by decide +kernel
theorem seed86 : SeedOK 27 7 18 4 9 (PathAudit.seq [4, 4, 5, 5, 6, 8, 7, 6, 10, 9, 8, 10, 11, 11, 12, 12, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9]) = true := by decide +kernel
theorem seed87 : SeedOK 29 7 19 4 10 (PathAudit.seq [4, 5, 5, 6, 6, 7, 11, 9, 7, 8, 9, 10, 12, 11, 13, 12, 14, 13, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 10]) = true := by decide +kernel
theorem seed88 : SeedOK 28 7 19 4 9 (PathAudit.seq [4, 4, 5, 5, 6, 7, 8, 6, 10, 8, 9, 10, 11, 11, 12, 12, 13, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9]) = true := by decide +kernel
theorem seed89 : SeedOK 30 7 20 4 10 (PathAudit.seq [4, 4, 5, 6, 6, 8, 8, 5, 10, 9, 9, 11, 11, 12, 12, 13, 13, 14, 14, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 10]) = true := by decide +kernel
theorem seed90 : SeedOK 29 7 20 4 10 (PathAudit.seq [4, 4, 5, 5, 6, 6, 8, 8, 7, 10, 9, 9, 11, 11, 12, 12, 13, 13, 14, 7, 0, 0, 1, 1, 2, 2, 3, 3, 10]) = true := by decide +kernel
theorem seed91 : SeedOK 31 7 21 4 11 (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 9, 10, 8, 9, 11, 12, 10, 14, 12, 13, 14, 15, 13, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 11]) = true := by decide +kernel
theorem seed92 : SeedOK 30 7 21 4 10 (PathAudit.seq [4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 11, 11, 12, 12, 13, 13, 14, 14, 7, 0, 0, 1, 1, 2, 2, 3, 3, 10]) = true := by decide +kernel
theorem seed93 : SeedOK 32 7 22 4 11 (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 9, 10, 10, 11, 12, 12, 13, 13, 14, 14, 15, 15, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 11]) = true := by decide +kernel
theorem seed94 : SeedOK 33 7 23 4 12 (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 9, 9, 10, 10, 11, 11, 13, 12, 14, 13, 15, 14, 16, 15, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 12]) = true := by decide +kernel
theorem seed95 : SeedOK 34 7 24 4 12 (PathAudit.seq [4, 4, 5, 5, 6, 6, 7, 8, 8, 9, 9, 10, 10, 11, 13, 13, 12, 15, 14, 14, 16, 16, 15, 7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 12]) = true := by decide +kernel
theorem seed96 : SeedOK 19 7 9 5 4 (PathAudit.seq [5, 5, 6, 6, 7, 7, 8, 8, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) = true := by decide +kernel
theorem seed97 : SeedOK 24 7 13 4 7 (PathAudit.seq [4, 5, 7, 9, 5, 6, 9, 8, 10, 10, 11, 11, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 7]) = true := by decide +kernel
theorem seed98 : SeedOK 26 7 15 4 8 (PathAudit.seq [4, 6, 6, 5, 10, 7, 7, 9, 9, 10, 11, 11, 12, 12, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 8]) = true := by decide +kernel
theorem seed99 : SeedOK 23 7 11 4 7 (PathAudit.seq [4, 5, 5, 6, 6, 7, 9, 10, 11, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 10, 8, 7]) = true := by decide +kernel
theorem seed100 : SeedOK 25 7 13 4 8 (PathAudit.seq [4, 4, 5, 5, 6, 7, 9, 10, 12, 11, 10, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 11, 6, 8]) = true := by decide +kernel
theorem seed101 : SeedOK 27 7 15 4 9 (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 10, 11, 13, 12, 11, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 12, 10, 9]) = true := by decide +kernel
theorem seed102 : SeedOK 19 7 7 5 4 (PathAudit.seq [5, 7, 7, 6, 9, 8, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 5, 4]) = true := by decide +kernel
theorem seed103 : SeedOK 23 7 10 4 7 (PathAudit.seq [4, 4, 5, 5, 6, 9, 10, 10, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 8, 8, 6, 7]) = true := by decide +kernel
theorem seed104 : SeedOK 25 7 12 4 8 (PathAudit.seq [4, 4, 5, 5, 6, 8, 10, 10, 11, 11, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 6, 7, 9, 8]) = true := by decide +kernel
theorem seed105 : SeedOK 24 7 11 4 7 (PathAudit.seq [4, 5, 5, 8, 6, 6, 9, 11, 11, 10, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 9, 10, 7]) = true := by decide +kernel
theorem seed106 : SeedOK 26 7 13 4 8 (PathAudit.seq [4, 5, 10, 7, 7, 9, 9, 10, 11, 11, 12, 12, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 6, 5, 8]) = true := by decide +kernel
theorem seed107 : SeedOK 24 7 10 5 6 (PathAudit.seq [5, 5, 6, 10, 9, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 7, 7, 6]) = true := by decide +kernel
theorem seed108 : SeedOK 26 7 12 4 8 (PathAudit.seq [4, 5, 7, 9, 8, 10, 10, 11, 11, 12, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6, 9, 4, 6, 8]) = true := by decide +kernel
theorem seed109 : SeedOK 23 7 9 4 7 (PathAudit.seq [4, 5, 5, 6, 6, 7, 9, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 10, 10, 11, 8, 7]) = true := by decide +kernel
theorem seed110 : SeedOK 25 7 11 4 8 (PathAudit.seq [4, 4, 5, 5, 6, 6, 9, 9, 10, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3, 10, 11, 11, 12, 8, 8]) = true := by decide +kernel
theorem seed111 : SeedOK 27 7 13 4 9 (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 10, 11, 11, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 12, 12, 13, 10, 9]) = true := by decide +kernel
theorem seed112 : SeedOK 19 7 5 5 4 (PathAudit.seq [5, 6, 9, 8, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 7, 7, 5, 4]) = true := by decide +kernel
theorem seed113 : SeedOK 23 7 8 4 7 (PathAudit.seq [4, 8, 8, 9, 10, 10, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 9, 6, 7]) = true := by decide +kernel
theorem seed114 : SeedOK 25 7 10 4 8 (PathAudit.seq [4, 4, 9, 8, 10, 10, 11, 11, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 9, 7, 5, 5, 6, 8]) = true := by decide +kernel
theorem seed115 : SeedOK 27 7 12 4 9 (PathAudit.seq [4, 4, 5, 6, 6, 10, 11, 11, 12, 12, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 8, 10, 9, 8, 5, 9]) = true := by decide +kernel
theorem seed116 : SeedOK 29 7 14 4 10 (PathAudit.seq [4, 4, 5, 5, 6, 9, 11, 11, 12, 12, 13, 13, 14, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 10, 7, 6, 8, 8, 10]) = true := by decide +kernel
theorem seed117 : SeedOK 24 7 9 4 7 (PathAudit.seq [4, 6, 9, 8, 10, 10, 11, 11, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 9, 7, 5, 6, 7]) = true := by decide +kernel
theorem seed118 : SeedOK 26 7 11 4 8 (PathAudit.seq [4, 6, 7, 9, 9, 10, 11, 11, 12, 12, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 7, 10, 5, 6, 8]) = true := by decide +kernel
theorem seed119 : SeedOK 26 7 10 4 8 (PathAudit.seq [4, 5, 8, 10, 10, 11, 11, 12, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 9, 7, 4, 6, 6, 9, 8]) = true := by decide +kernel
theorem seed120 : SeedOK 28 7 12 4 9 (PathAudit.seq [4, 6, 8, 8, 10, 11, 11, 12, 12, 13, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 9, 10, 7, 5, 6, 9]) = true := by decide +kernel
theorem seed121 : SeedOK 20 7 4 5 4 (PathAudit.seq [5, 6, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 8, 8, 9, 9, 5, 4, 4]) = true := by decide +kernel
theorem seed122 : SeedOK 25 7 9 4 8 (PathAudit.seq [4, 4, 5, 5, 6, 6, 9, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3, 10, 12, 11, 10, 8, 11, 9, 8]) = true := by decide +kernel
theorem seed123 : SeedOK 27 7 11 4 9 (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 12, 12, 13, 10, 11, 11, 9]) = true := by decide +kernel
theorem seed124 : SeedOK 19 7 3 5 4 (PathAudit.seq [5, 6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 7, 9, 8, 7, 5, 4]) = true := by decide +kernel
theorem seed125 : SeedOK 27 7 10 4 9 (PathAudit.seq [4, 4, 8, 10, 11, 11, 12, 12, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 5, 5, 9, 10, 6, 7, 8, 9]) = true := by decide +kernel
theorem seed126 : SeedOK 29 7 12 6 8 (PathAudit.seq [6, 6, 7, 7, 9, 12, 12, 10, 13, 13, 14, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 8, 11, 9, 8]) = true := by decide +kernel
theorem seed127 : SeedOK 21 7 4 6 4 (PathAudit.seq [6, 5, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 8, 9, 10, 8, 7, 6, 4]) = true := by decide +kernel
theorem seed128 : SeedOK 28 7 11 6 7 (PathAudit.seq [6, 8, 10, 10, 9, 12, 11, 11, 13, 13, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 7, 9, 8, 7]) = true := by decide +kernel
theorem seed129 : SeedOK 20 7 3 5 4 (PathAudit.seq [5, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 9, 9, 8, 6, 6, 5, 4, 4]) = true := by decide +kernel
theorem seed130 : SeedOK 20 7 2 5 4 (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 6, 9, 9, 8, 8, 6, 5, 4, 4]) = true := by decide +kernel
theorem seed131 : SeedOK 29 7 11 5 9 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 11, 11, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12, 12, 13, 13, 14, 9, 9]) = true := by decide +kernel
theorem seed132 : SeedOK 21 7 3 6 4 (PathAudit.seq [6, 8, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 6, 9, 9, 10, 7, 5, 5, 4]) = true := by decide +kernel
theorem seed133 : SeedOK 21 7 2 6 4 (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) = true := by decide +kernel
theorem seed134 : SeedOK 22 7 3 6 4 (PathAudit.seq [6, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 5, 6, 10, 10, 9, 9, 8, 5, 4, 4]) = true := by decide +kernel
theorem seed135 : SeedOK 22 7 2 6 4 (PathAudit.seq [6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 8, 9, 9, 10, 10, 6, 7, 5, 5, 4]) = true := by decide +kernel
theorem seed136 : SeedOK 23 7 3 7 4 (PathAudit.seq [7, 7, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 9, 8, 10, 9, 11, 10, 6, 6, 5, 5, 4]) = true := by decide +kernel
theorem seed137 : SeedOK 23 7 2 6 5 (PathAudit.seq [6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 11, 10, 10, 9, 9, 7, 8, 5, 7, 4, 5]) = true := by decide +kernel
theorem seed138 : SeedOK 24 7 3 6 5 (PathAudit.seq [6, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 10, 11, 11, 9, 8, 7, 7, 6, 5, 5]) = true := by decide +kernel
theorem seed139 : SeedOK 24 7 2 6 5 (PathAudit.seq [6, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 11, 11, 10, 10, 8, 9, 7, 7, 6, 5, 5]) = true := by decide +kernel
theorem seed140 : SeedOK 25 7 2 7 5 (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 11, 12, 10, 11, 8, 10, 7, 8, 6, 6, 5, 5]) = true := by decide +kernel
theorem seed141 : SeedOK 26 7 2 6 6 (PathAudit.seq [6, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 12, 12, 11, 11, 8, 8, 10, 10, 7, 7, 5, 5, 6]) = true := by decide +kernel
theorem seed142 : SeedOK 27 7 2 6 7 (PathAudit.seq [6, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 12, 13, 11, 12, 10, 10, 7, 11, 8, 8, 6, 5, 5, 7]) = true := by decide +kernel
theorem seed143 : SeedOK 28 7 2 6 7 (PathAudit.seq [6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 9, 13, 13, 12, 12, 11, 10, 8, 11, 9, 8, 5, 7, 7]) = true := by decide +kernel
theorem seed144 : SeedOK 29 7 2 6 8 (PathAudit.seq [6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 9, 13, 14, 12, 13, 11, 12, 9, 11, 8, 10, 7, 7, 5, 8]) = true := by decide +kernel
theorem seed145 : SeedOK 30 7 2 6 8 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 14, 14, 13, 13, 12, 12, 10, 11, 9, 10, 8]) = true := by decide +kernel
theorem seed146 : SeedOK 31 7 2 7 8 (PathAudit.seq [7, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 9, 7, 6, 6, 8]) = true := by decide +kernel
theorem seed147 : SeedOK 32 7 2 6 9 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 15, 15, 14, 14, 13, 13, 12, 11, 10, 12, 8, 10, 9]) = true := by decide +kernel
theorem seed148 : SeedOK 33 7 2 6 10 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 15, 16, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 10]) = true := by decide +kernel
theorem seed149 : SeedOK 34 7 2 6 10 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 16, 16, 15, 15, 14, 14, 13, 13, 9, 12, 12, 11, 8, 10, 10]) = true := by decide +kernel
theorem row0_0 (l r : Nat) (h : l=0) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 8 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 9 0 0 4 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4]) seed1 <;> omega
theorem row0_1 (l r : Nat) (h : l=1) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h14 : r=l+13
    · apply useBlock 23 1 7 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 10, 11, 9, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4]) seed2 <;> omega
    by_cases h16 : r=l+15
    · apply useBlock 25 1 7 5 ((l-1)/2) ((r-16)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 12, 10, 11, 9, 10, 8, 9, 7, 8, 5, 6, 6, 4, 4, 5]) seed3 <;> omega
    by_cases h18 : r=l+17
    · apply useBlock 27 1 7 6 ((l-1)/2) ((r-18)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 12, 13, 11, 12, 10, 11, 9, 10, 8, 9, 7, 5, 6, 8, 5, 4, 4, 6]) seed4 <;> omega
    by_cases h20 : r=l+19
    · apply useBlock 29 1 8 6 ((l-1)/2) ((r-20)/2) (PathAudit.seq [8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 7, 8, 9, 5, 4, 6, 5, 7, 6]) seed5 <;> omega
    by_cases h22 : r=l+21
    · apply useBlock 31 1 7 8 ((l-1)/2) ((r-22)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 10, 8, 6, 7, 9, 6, 5, 5, 4, 4, 8]) seed6 <;> omega
    by_cases h24 : r=l+23
    · apply useBlock 33 1 7 9 ((l-1)/2) ((r-24)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 10, 7, 8, 8, 6, 6, 5, 5, 4, 4, 9]) seed7 <;> omega
    by_cases h26 : r=l+25
    · apply useBlock 35 1 7 10 ((l-1)/2) ((r-26)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 4, 10]) seed8 <;> omega
    by_cases h28 : r=l+27
    · apply useBlock 37 1 7 11 ((l-1)/2) ((r-28)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 16, 18, 17, 16, 15, 17, 13, 15, 14, 13, 12, 14, 10, 12, 11, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4, 9, 11]) seed9 <;> omega
    apply useBlock 23 1 7 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 10, 11, 9, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4]) seed2 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h15 : r=l+14
    · apply useBlock 24 1 7 4 ((l-1)/2) ((r-15)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 4]) seed10 <;> omega
    by_cases h17 : r=l+16
    · apply useBlock 26 1 7 5 ((l-1)/2) ((r-17)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 12, 12, 11, 11, 10, 10, 9, 9, 8, 8, 6, 6, 7, 4, 4, 5, 5]) seed11 <;> omega
    by_cases h19 : r=l+18
    · apply useBlock 28 1 7 6 ((l-1)/2) ((r-19)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 8, 6, 7, 8, 4, 4, 5, 5, 6]) seed12 <;> omega
    by_cases h21 : r=l+20
    · apply useBlock 30 1 7 7 ((l-1)/2) ((r-21)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 6, 8, 8, 4, 4, 5, 5, 6, 7]) seed13 <;> omega
    by_cases h23 : r=l+22
    · apply useBlock 32 1 7 8 ((l-1)/2) ((r-23)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 8, 7, 9, 5, 6, 6, 4, 4, 5, 8]) seed14 <;> omega
    by_cases h25 : r=l+24
    · apply useBlock 34 1 7 9 ((l-1)/2) ((r-25)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4, 9]) seed15 <;> omega
    by_cases h27 : r=l+26
    · apply useBlock 36 1 7 10 ((l-1)/2) ((r-27)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 16, 17, 17, 15, 15, 16, 13, 14, 14, 12, 11, 13, 12, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4, 9, 11, 10]) seed16 <;> omega
    by_cases h29 : r=l+28
    · apply useBlock 38 1 8 10 ((l-1)/2) ((r-29)/2) (PathAudit.seq [8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 9, 10, 11, 7, 8, 9, 7, 6, 6, 5, 5, 4, 10]) seed17 <;> omega
    apply useBlock 24 1 7 4 ((l-1)/2) ((r-15)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 4]) seed10 <;> omega
theorem row0_2 (l r : Nat) (h : l=2) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h14 : r=l+12
    · apply useBlock 24 2 5 6 ((l-2)/2) ((r-14)/2) (PathAudit.seq [5, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 11, 11, 10, 10, 9, 9, 8, 7, 7, 4, 6, 6]) seed18 <;> omega
    by_cases h16 : r=l+14
    · apply useBlock 26 2 4 8 ((l-2)/2) ((r-16)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 12, 12, 11, 11, 10, 10, 9, 7, 5, 8, 6, 9, 8]) seed19 <;> omega
    by_cases h18 : r=l+16
    · apply useBlock 28 2 4 9 ((l-2)/2) ((r-18)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 13, 13, 12, 12, 11, 11, 10, 10, 8, 9, 6, 8, 5, 7, 9]) seed20 <;> omega
    apply useBlock 20 2 4 5 ((l-2)/2) ((r-10)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 9, 9, 8, 8, 6, 7, 5]) seed21 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h13 : r=l+11
    · apply useBlock 23 2 4 7 ((l-2)/2) ((r-13)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 10, 11, 9, 10, 8, 9, 6, 8, 5, 7]) seed22 <;> omega
    by_cases h15 : r=l+13
    · apply useBlock 25 2 4 8 ((l-2)/2) ((r-15)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 10, 11, 11, 12, 8, 9, 9, 10, 5, 7, 6, 8]) seed23 <;> omega
    by_cases h17 : r=l+15
    · apply useBlock 27 2 4 9 ((l-2)/2) ((r-17)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 12, 13, 11, 12, 10, 11, 9, 10, 6, 8, 5, 7, 8, 9]) seed24 <;> omega
    by_cases h19 : r=l+17
    · apply useBlock 29 2 4 10 ((l-2)/2) ((r-19)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 13, 14, 12, 13, 11, 12, 10, 11, 9, 9, 8, 8, 6, 7, 5, 10]) seed25 <;> omega
    by_cases h21 : r=l+19
    · apply useBlock 31 2 4 11 ((l-2)/2) ((r-21)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 13, 15, 14, 13, 12, 14, 10, 12, 11, 10, 8, 9, 6, 8, 5, 7, 9, 11]) seed26 <;> omega
    apply useBlock 23 2 4 7 ((l-2)/2) ((r-13)/2) (PathAudit.seq [4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 10, 11, 9, 10, 8, 9, 6, 8, 5, 7]) seed22 <;> omega
theorem row0_3 (l r : Nat) (h : l=3) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h12 : r=l+9
    · apply useBlock 23 3 4 7 ((l-3)/2) ((r-12)/2) (PathAudit.seq [4, 5, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 10, 11, 9, 10, 8, 9, 6, 5, 7, 7]) seed27 <;> omega
    by_cases h14 : r=l+11
    · apply useBlock 25 3 4 8 ((l-3)/2) ((r-14)/2) (PathAudit.seq [4, 4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 12, 11, 11, 10, 10, 9, 6, 8, 9, 7, 5, 5, 8]) seed28 <;> omega
    by_cases h16 : r=l+13
    · apply useBlock 27 3 4 9 ((l-3)/2) ((r-16)/2) (PathAudit.seq [4, 5, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 12, 13, 11, 12, 10, 11, 9, 10, 6, 5, 7, 7, 8, 9]) seed29 <;> omega
    apply useBlock 19 3 4 5 ((l-3)/2) ((r-8)/2) (PathAudit.seq [4, 4, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 6, 8, 9, 7, 8, 5, 5]) seed30 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h13 : r=l+10
    · apply useBlock 24 3 4 7 ((l-3)/2) ((r-13)/2) (PathAudit.seq [4, 8, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 5, 6, 11, 11, 10, 10, 9, 9, 6, 7, 7]) seed31 <;> omega
    by_cases h15 : r=l+12
    · apply useBlock 26 3 4 8 ((l-3)/2) ((r-15)/2) (PathAudit.seq [4, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 5, 6, 6, 12, 12, 11, 11, 10, 10, 9, 7, 7, 8]) seed32 <;> omega
    apply useBlock 18 3 4 4 ((l-3)/2) ((r-7)/2) (PathAudit.seq [4, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6, 8, 8, 7, 5, 4]) seed33 <;> omega
theorem row0_4 (l r : Nat) (h : l=4) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h12 : r=l+8
    · apply useBlock 24 4 5 6 ((l-4)/2) ((r-12)/2) (PathAudit.seq [5, 8, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 10, 11, 11, 9, 7, 8, 6]) seed34 <;> omega
    by_cases h14 : r=l+10
    · apply useBlock 26 4 4 8 ((l-4)/2) ((r-14)/2) (PathAudit.seq [4, 10, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 6, 9, 11, 12, 12, 10, 9, 8, 8]) seed35 <;> omega
    by_cases h16 : r=l+12
    · apply useBlock 28 4 4 9 ((l-4)/2) ((r-16)/2) (PathAudit.seq [4, 11, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 6, 8, 8, 9, 12, 12, 13, 13, 10, 10, 9]) seed36 <;> omega
    apply useBlock 20 4 4 5 ((l-4)/2) ((r-8)/2) (PathAudit.seq [4, 4, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 8, 9, 9, 7, 6, 5, 5]) seed37 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h11 : r=l+7
    · apply useBlock 23 4 4 7 ((l-4)/2) ((r-11)/2) (PathAudit.seq [4, 8, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 8, 6, 9, 10, 11, 9, 7]) seed38 <;> omega
    by_cases h13 : r=l+9
    · apply useBlock 25 4 4 8 ((l-4)/2) ((r-13)/2) (PathAudit.seq [4, 9, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 8, 9, 10, 12, 11, 10, 6, 8]) seed39 <;> omega
    by_cases h15 : r=l+11
    · apply useBlock 27 4 4 9 ((l-4)/2) ((r-15)/2) (PathAudit.seq [4, 6, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 8, 5, 6, 8, 7, 9, 13, 12, 12, 11, 10, 10, 9]) seed40 <;> omega
    apply useBlock 19 4 4 5 ((l-4)/2) ((r-7)/2) (PathAudit.seq [4, 4, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 6, 9, 8, 8, 5, 5]) seed41 <;> omega
theorem row0_5 (l r : Nat) (h : l=5) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h10 : r=l+5
    · apply useBlock 23 5 4 7 ((l-5)/2) ((r-10)/2) (PathAudit.seq [4, 5, 9, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 7, 5, 6, 10, 10, 11, 8, 7]) seed42 <;> omega
    by_cases h12 : r=l+7
    · apply useBlock 25 5 4 8 ((l-5)/2) ((r-12)/2) (PathAudit.seq [4, 4, 5, 5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 12, 11, 11, 10, 9, 9, 6, 7, 10, 6, 8]) seed43 <;> omega
    by_cases h14 : r=l+9
    · apply useBlock 27 5 4 9 ((l-5)/2) ((r-14)/2) (PathAudit.seq [4, 5, 5, 10, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 7, 6, 6, 10, 12, 13, 11, 12, 9, 11, 8, 9]) seed44 <;> omega
    apply useBlock 19 5 4 5 ((l-5)/2) ((r-6)/2) (PathAudit.seq [4, 4, 6, 5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 8, 7, 9, 8, 5]) seed45 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h11 : r=l+6
    · apply useBlock 24 5 4 7 ((l-5)/2) ((r-11)/2) (PathAudit.seq [4, 8, 9, 10, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 5, 6, 9, 11, 11, 10, 6, 7, 7]) seed46 <;> omega
    by_cases h13 : r=l+8
    · apply useBlock 26 5 4 8 ((l-5)/2) ((r-13)/2) (PathAudit.seq [4, 7, 10, 11, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 5, 9, 9, 11, 12, 12, 10, 6, 6, 7, 8]) seed47 <;> omega
    apply useBlock 18 5 4 4 ((l-5)/2) ((r-5)/2) (PathAudit.seq [4, 6, 8, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6, 7, 5, 4]) seed48 <;> omega
theorem row0_6 (l r : Nat) (h : l=6) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h10 : r=l+4
    · apply useBlock 24 6 5 6 ((l-6)/2) ((r-10)/2) (PathAudit.seq [5, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 10, 9, 7, 8, 6]) seed49 <;> omega
    by_cases h12 : r=l+6
    · apply useBlock 26 6 4 8 ((l-6)/2) ((r-12)/2) (PathAudit.seq [4, 10, 12, 12, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 7, 6, 9, 11, 10, 9, 8, 8]) seed50 <;> omega
    apply useBlock 18 6 4 4 ((l-6)/2) ((r-4)/2) (PathAudit.seq [4, 5, 8, 8, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6, 6, 4]) seed51 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h9 : r=l+3
    · apply useBlock 23 6 4 7 ((l-6)/2) ((r-9)/2) (PathAudit.seq [4, 4, 8, 8, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 9, 11, 10, 9, 5, 5, 6, 7]) seed52 <;> omega
    by_cases h11 : r=l+5
    · apply useBlock 25 6 4 8 ((l-6)/2) ((r-11)/2) (PathAudit.seq [4, 4, 5, 9, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 8, 9, 10, 12, 11, 10, 6, 6, 5, 8]) seed53 <;> omega
    by_cases h13 : r=l+7
    · apply useBlock 27 6 5 8 ((l-6)/2) ((r-13)/2) (PathAudit.seq [5, 5, 10, 10, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 11, 13, 12, 11, 8, 9, 7, 6, 6, 8]) seed54 <;> omega
    apply useBlock 19 6 4 5 ((l-6)/2) ((r-5)/2) (PathAudit.seq [4, 4, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 6, 8, 5, 5]) seed55 <;> omega
theorem row0_7 (l r : Nat) (h : l=7) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h8 : r=l+1
    · apply useBlock 23 7 4 7 ((l-7)/2) ((r-8)/2) (PathAudit.seq [4, 5, 5, 6, 6, 7, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 10, 10, 11, 8, 9, 9, 7]) seed56 <;> omega
    apply useBlock 15 7 4 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [4, 4, 5, 5, 6, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3]) seed57 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h9 : r=l+2
    · apply useBlock 24 7 4 7 ((l-7)/2) ((r-9)/2) (PathAudit.seq [4, 6, 10, 10, 11, 11, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 9, 9, 8, 7, 5, 6, 7]) seed58 <;> omega
    by_cases h11 : r=l+4
    · apply useBlock 26 7 4 8 ((l-7)/2) ((r-11)/2) (PathAudit.seq [4, 7, 10, 12, 12, 11, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 5, 9, 9, 11, 10, 6, 6, 7, 8]) seed59 <;> omega
    apply useBlock 18 7 4 4 ((l-7)/2) ((r-3)/2) (PathAudit.seq [4, 7, 6, 6, 8, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 5, 4]) seed60 <;> omega
theorem row0_8 (l r : Nat) (h : l=8) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h8 : r=l+0
    · apply useBlock 24 8 5 6 ((l-8)/2) ((r-8)/2) (PathAudit.seq [5, 7, 8, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 9, 10, 7, 6]) seed61 <;> omega
    apply useBlock 8 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h9 : r=l+1
    · apply useBlock 25 8 4 8 ((l-8)/2) ((r-9)/2) (PathAudit.seq [4, 8, 10, 10, 11, 11, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 9, 6, 7, 9, 8]) seed62 <;> omega
    by_cases h11 : r=l+3
    · apply useBlock 27 8 5 8 ((l-8)/2) ((r-11)/2) (PathAudit.seq [5, 5, 9, 11, 12, 12, 13, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 10, 11, 8, 10, 6, 6, 7, 8]) seed63 <;> omega
    apply useBlock 19 8 4 5 ((l-8)/2) ((r-3)/2) (PathAudit.seq [4, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 5, 5]) seed64 <;> omega
theorem row0_9 (l r : Nat) (h : l=9) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h10 : r=l+1
    · apply useBlock 27 9 4 9 ((l-9)/2) ((r-10)/2) (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 13, 12, 12, 11, 11, 10, 10, 9, 9]) seed65 <;> omega
    apply useBlock 17 9 5 3 ((l-9)/2) ((r-0)/2) (PathAudit.seq [5, 4, 4, 6, 6, 5, 8, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3]) seed66 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h9 : r=l+0
    · apply useBlock 26 9 4 8 ((l-9)/2) ((r-9)/2) (PathAudit.seq [4, 9, 9, 10, 11, 11, 12, 12, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 5, 6, 6, 10, 7, 7, 8]) seed67 <;> omega
    apply useBlock 18 9 4 4 ((l-9)/2) ((r-1)/2) (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4]) seed68 <;> omega
theorem row0_10 (l r : Nat) (h : l=10) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h10 : r=l+0
    · apply useBlock 28 10 4 9 ((l-10)/2) ((r-10)/2) (PathAudit.seq [4, 8, 10, 11, 11, 12, 12, 13, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 8, 6, 9, 10, 7, 9]) seed69 <;> omega
    apply useBlock 8 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 19 10 4 5 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed70 <;> omega
theorem row0_11 (l r : Nat) (h : l=11) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 11 4 6 ((l-11)/2) ((r-2)/2) (PathAudit.seq [4, 5, 9, 7, 5, 6, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6]) seed71 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 20 11 4 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [4, 6, 5, 4, 8, 7, 6, 8, 9, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed72 <;> omega
theorem row0_12 (l r : Nat) (h : l=12) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 5, 8, 4, 6, 8, 7, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6]) seed73 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 21 12 4 6 ((l-12)/2) ((r-1)/2) (PathAudit.seq [4, 4, 7, 5, 5, 8, 8, 6, 9, 9, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) seed74 <;> omega
theorem row0_13 (l r : Nat) (h : l=13) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 23 13 4 7 ((l-13)/2) ((r-2)/2) (PathAudit.seq [4, 5, 5, 8, 6, 6, 9, 7, 10, 9, 11, 10, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7]) seed75 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 22 13 4 6 ((l-13)/2) ((r-1)/2) (PathAudit.seq [4, 4, 6, 5, 9, 8, 5, 7, 8, 10, 10, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) seed76 <;> omega
theorem row0_14 (l r : Nat) (h : l=14) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 24 14 5 6 ((l-14)/2) ((r-2)/2) (PathAudit.seq [5, 4, 7, 5, 9, 7, 6, 9, 8, 10, 10, 11, 11, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6]) seed77 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 23 14 4 7 ((l-14)/2) ((r-1)/2) (PathAudit.seq [4, 4, 5, 6, 6, 9, 9, 5, 8, 8, 11, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7]) seed78 <;> omega
theorem row0_15 (l r : Nat) (h : l=15) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 25 15 4 8 ((l-15)/2) ((r-2)/2) (PathAudit.seq [4, 4, 5, 5, 6, 8, 10, 10, 11, 11, 12, 7, 9, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 8]) seed79 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 24 15 4 7 ((l-15)/2) ((r-1)/2) (PathAudit.seq [4, 4, 5, 6, 6, 8, 8, 5, 10, 9, 9, 11, 11, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7]) seed80 <;> omega
theorem row0_16 (l r : Nat) (h : l=16) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 26 16 4 8 ((l-16)/2) ((r-2)/2) (PathAudit.seq [4, 4, 9, 6, 5, 5, 7, 9, 8, 10, 10, 11, 11, 12, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 8]) seed81 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 25 16 4 8 ((l-16)/2) ((r-1)/2) (PathAudit.seq [4, 4, 5, 5, 7, 6, 9, 8, 6, 10, 10, 9, 12, 11, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8]) seed82 <;> omega
theorem row0_17 (l r : Nat) (h : l=17) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 27 17 4 9 ((l-17)/2) ((r-2)/2) (PathAudit.seq [4, 5, 5, 6, 6, 9, 7, 7, 10, 8, 11, 10, 12, 11, 13, 12, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 9]) seed83 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 26 17 4 8 ((l-17)/2) ((r-1)/2) (PathAudit.seq [4, 4, 5, 5, 8, 6, 6, 9, 9, 7, 10, 10, 11, 11, 12, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8]) seed84 <;> omega
theorem row0_18 (l r : Nat) (h : l=18) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 28 18 4 9 ((l-18)/2) ((r-2)/2) (PathAudit.seq [4, 4, 9, 10, 7, 5, 5, 6, 8, 8, 10, 11, 11, 12, 12, 13, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 9]) seed85 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 27 18 4 9 ((l-18)/2) ((r-1)/2) (PathAudit.seq [4, 4, 5, 5, 6, 8, 7, 6, 10, 9, 8, 10, 11, 11, 12, 12, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9]) seed86 <;> omega
theorem row0_19 (l r : Nat) (h : l=19) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 29 19 4 10 ((l-19)/2) ((r-2)/2) (PathAudit.seq [4, 5, 5, 6, 6, 7, 11, 9, 7, 8, 9, 10, 12, 11, 13, 12, 14, 13, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 10]) seed87 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 28 19 4 9 ((l-19)/2) ((r-1)/2) (PathAudit.seq [4, 4, 5, 5, 6, 7, 8, 6, 10, 8, 9, 10, 11, 11, 12, 12, 13, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9]) seed88 <;> omega
theorem row0_20 (l r : Nat) (h : l=20) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 30 20 4 10 ((l-20)/2) ((r-2)/2) (PathAudit.seq [4, 4, 5, 6, 6, 8, 8, 5, 10, 9, 9, 11, 11, 12, 12, 13, 13, 14, 14, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 10]) seed89 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 29 20 4 10 ((l-20)/2) ((r-1)/2) (PathAudit.seq [4, 4, 5, 5, 6, 6, 8, 8, 7, 10, 9, 9, 11, 11, 12, 12, 13, 13, 14, 7, 0, 0, 1, 1, 2, 2, 3, 3, 10]) seed90 <;> omega
theorem row0_21 (l r : Nat) (h : l=21) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 31 21 4 11 ((l-21)/2) ((r-2)/2) (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 9, 10, 8, 9, 11, 12, 10, 14, 12, 13, 14, 15, 13, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 11]) seed91 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 30 21 4 10 ((l-21)/2) ((r-1)/2) (PathAudit.seq [4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 11, 11, 12, 12, 13, 13, 14, 14, 7, 0, 0, 1, 1, 2, 2, 3, 3, 10]) seed92 <;> omega
theorem row0_22 (l r : Nat) (h : l=22) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 32 22 4 11 ((l-22)/2) ((r-2)/2) (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 9, 10, 10, 11, 12, 12, 13, 13, 14, 14, 15, 15, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 11]) seed93 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 19 10 4 5 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed70 <;> omega
theorem row0_23 (l r : Nat) (h : l=23) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 33 23 4 12 ((l-23)/2) ((r-2)/2) (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 9, 9, 10, 10, 11, 11, 13, 12, 14, 13, 15, 14, 16, 15, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 12]) seed94 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 20 11 4 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [4, 6, 5, 4, 8, 7, 6, 8, 9, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed72 <;> omega
theorem row0_24 (l r : Nat) (h : l=24) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 34 24 4 12 ((l-24)/2) ((r-2)/2) (PathAudit.seq [4, 4, 5, 5, 6, 6, 7, 8, 8, 9, 9, 10, 10, 11, 13, 13, 12, 15, 14, 14, 16, 16, 15, 7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 12]) seed95 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 19 10 4 5 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed70 <;> omega
theorem row0_25 (l r : Nat) (h : l=25) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 11 4 6 ((l-11)/2) ((r-2)/2) (PathAudit.seq [4, 5, 9, 7, 5, 6, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6]) seed71 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 20 11 4 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [4, 6, 5, 4, 8, 7, 6, 8, 9, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed72 <;> omega
theorem row0_26 (l r : Nat) (h : l=26) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 5, 8, 4, 6, 8, 7, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6]) seed73 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 19 10 4 5 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed70 <;> omega
theorem row0_27 (l r : Nat) (h : l=27) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 11 4 6 ((l-11)/2) ((r-2)/2) (PathAudit.seq [4, 5, 9, 7, 5, 6, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6]) seed71 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 20 11 4 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [4, 6, 5, 4, 8, 7, 6, 8, 9, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed72 <;> omega
theorem row0_28 (l r : Nat) (h : l=28) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 5, 8, 4, 6, 8, 7, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6]) seed73 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 19 10 4 5 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed70 <;> omega
theorem row0_29 (l r : Nat) (h : l=29) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 11 4 6 ((l-11)/2) ((r-2)/2) (PathAudit.seq [4, 5, 9, 7, 5, 6, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6]) seed71 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 20 11 4 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [4, 6, 5, 4, 8, 7, 6, 8, 9, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed72 <;> omega
theorem row0_30 (l r : Nat) (h : l=30) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 5, 8, 4, 6, 8, 7, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6]) seed73 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 19 10 4 5 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed70 <;> omega
theorem row0_31 (l r : Nat) (h : l=31) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 11 4 6 ((l-11)/2) ((r-2)/2) (PathAudit.seq [4, 5, 9, 7, 5, 6, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6]) seed71 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 20 11 4 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [4, 6, 5, 4, 8, 7, 6, 8, 9, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed72 <;> omega
theorem row0_32 (l r : Nat) (h : l=32) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 5, 8, 4, 6, 8, 7, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6]) seed73 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 19 10 4 5 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed70 <;> omega
theorem row0_33 (l r : Nat) (h : l=33) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 11 4 6 ((l-11)/2) ((r-2)/2) (PathAudit.seq [4, 5, 9, 7, 5, 6, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6]) seed71 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 20 11 4 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [4, 6, 5, 4, 8, 7, 6, 8, 9, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed72 <;> omega
theorem row0_34 (l r : Nat) (h : l=34) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 5, 8, 4, 6, 8, 7, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6]) seed73 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 19 10 4 5 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed70 <;> omega
theorem row0_35 (l r : Nat) (h : l=35) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 11 4 6 ((l-11)/2) ((r-2)/2) (PathAudit.seq [4, 5, 9, 7, 5, 6, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6]) seed71 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 20 11 4 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [4, 6, 5, 4, 8, 7, 6, 8, 9, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed72 <;> omega
theorem row0_36 (l r : Nat) (h : l=36) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 5, 8, 4, 6, 8, 7, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6]) seed73 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 19 10 4 5 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed70 <;> omega
theorem row0_37 (l r : Nat) (h : l=37) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 11 4 6 ((l-11)/2) ((r-2)/2) (PathAudit.seq [4, 5, 9, 7, 5, 6, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6]) seed71 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 20 11 4 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [4, 6, 5, 4, 8, 7, 6, 8, 9, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed72 <;> omega
theorem row0_38 (l r : Nat) (h : l=38) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 5, 8, 4, 6, 8, 7, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6]) seed73 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 19 10 4 5 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed70 <;> omega
theorem row0_39 (l r : Nat) (h : l=39) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 11 4 6 ((l-11)/2) ((r-2)/2) (PathAudit.seq [4, 5, 9, 7, 5, 6, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6]) seed71 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 20 11 4 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [4, 6, 5, 4, 8, 7, 6, 8, 9, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed72 <;> omega
theorem row0_40 (l r : Nat) (h : 40≤l ∧ l%2=0) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 12 4 6 ((l-12)/2) ((r-2)/2) (PathAudit.seq [4, 5, 8, 4, 6, 8, 7, 9, 9, 10, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6]) seed73 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 19 10 4 5 ((l-10)/2) ((r-1)/2) (PathAudit.seq [4, 5, 6, 4, 8, 6, 7, 8, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed70 <;> omega
theorem row0_41 (l r : Nat) (h : 40≤l ∧ l%2=1) (le : l≤r) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 21 11 4 6 ((l-11)/2) ((r-2)/2) (PathAudit.seq [4, 5, 9, 7, 5, 6, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6]) seed71 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 20 11 4 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [4, 6, 5, 4, 8, 7, 6, 8, 9, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed72 <;> omega
theorem row1_0 (l r : Nat) (h : r=0) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 8 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 15 7 4 3 ((l-7)/2) ((r-0)/2) (PathAudit.seq [4, 4, 5, 5, 6, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3]) seed57 <;> omega
theorem row1_1 (l r : Nat) (h : r=1) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 9 0 0 4 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h15 : l=r+14
    · apply useBlock 24 15 4 7 ((l-15)/2) ((r-1)/2) (PathAudit.seq [4, 4, 5, 6, 6, 8, 8, 5, 10, 9, 9, 11, 11, 10, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7]) seed80 <;> omega
    by_cases h17 : l=r+16
    · apply useBlock 26 17 4 8 ((l-17)/2) ((r-1)/2) (PathAudit.seq [4, 4, 5, 5, 8, 6, 6, 9, 9, 7, 10, 10, 11, 11, 12, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8]) seed84 <;> omega
    apply useBlock 18 9 4 4 ((l-9)/2) ((r-1)/2) (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4]) seed68 <;> omega
theorem row1_2 (l r : Nat) (h : r=2) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 8 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h13 : l=r+11
    · apply useBlock 23 13 4 7 ((l-13)/2) ((r-2)/2) (PathAudit.seq [4, 5, 5, 8, 6, 6, 9, 7, 10, 9, 11, 10, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7]) seed75 <;> omega
    by_cases h15 : l=r+13
    · apply useBlock 25 15 4 8 ((l-15)/2) ((r-2)/2) (PathAudit.seq [4, 4, 5, 5, 6, 8, 10, 10, 11, 11, 12, 7, 9, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 8]) seed79 <;> omega
    by_cases h17 : l=r+15
    · apply useBlock 27 17 4 9 ((l-17)/2) ((r-2)/2) (PathAudit.seq [4, 5, 5, 6, 6, 9, 7, 7, 10, 8, 11, 10, 12, 11, 13, 12, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 9]) seed83 <;> omega
    apply useBlock 19 9 5 4 ((l-9)/2) ((r-2)/2) (PathAudit.seq [5, 5, 6, 6, 7, 7, 8, 8, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) seed96 <;> omega
theorem row1_3 (l r : Nat) (h : r=3) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 9 0 0 4 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h13 : l=r+10
    · apply useBlock 24 13 4 7 ((l-13)/2) ((r-3)/2) (PathAudit.seq [4, 5, 7, 9, 5, 6, 9, 8, 10, 10, 11, 11, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 7]) seed97 <;> omega
    by_cases h15 : l=r+12
    · apply useBlock 26 15 4 8 ((l-15)/2) ((r-3)/2) (PathAudit.seq [4, 6, 6, 5, 10, 7, 7, 9, 9, 10, 11, 11, 12, 12, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 8]) seed98 <;> omega
    apply useBlock 18 7 4 4 ((l-7)/2) ((r-3)/2) (PathAudit.seq [4, 7, 6, 6, 8, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 5, 4]) seed60 <;> omega
theorem row1_4 (l r : Nat) (h : r=4) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 8 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h11 : l=r+7
    · apply useBlock 23 11 4 7 ((l-11)/2) ((r-4)/2) (PathAudit.seq [4, 5, 5, 6, 6, 7, 9, 10, 11, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 10, 8, 7]) seed99 <;> omega
    by_cases h13 : l=r+9
    · apply useBlock 25 13 4 8 ((l-13)/2) ((r-4)/2) (PathAudit.seq [4, 4, 5, 5, 6, 7, 9, 10, 12, 11, 10, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 11, 6, 8]) seed100 <;> omega
    by_cases h15 : l=r+11
    · apply useBlock 27 15 4 9 ((l-15)/2) ((r-4)/2) (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 10, 11, 13, 12, 11, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 12, 10, 9]) seed101 <;> omega
    apply useBlock 19 7 5 4 ((l-7)/2) ((r-4)/2) (PathAudit.seq [5, 7, 7, 6, 9, 8, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 5, 4]) seed102 <;> omega
theorem row1_5 (l r : Nat) (h : r=5) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h10 : l=r+5
    · apply useBlock 23 10 4 7 ((l-10)/2) ((r-5)/2) (PathAudit.seq [4, 4, 5, 5, 6, 9, 10, 10, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 8, 8, 6, 7]) seed103 <;> omega
    by_cases h12 : l=r+7
    · apply useBlock 25 12 4 8 ((l-12)/2) ((r-5)/2) (PathAudit.seq [4, 4, 5, 5, 6, 8, 10, 10, 11, 11, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 6, 7, 9, 8]) seed104 <;> omega
    apply useBlock 9 0 0 4 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h11 : l=r+6
    · apply useBlock 24 11 4 7 ((l-11)/2) ((r-5)/2) (PathAudit.seq [4, 5, 5, 8, 6, 6, 9, 11, 11, 10, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 9, 10, 7]) seed105 <;> omega
    by_cases h13 : l=r+8
    · apply useBlock 26 13 4 8 ((l-13)/2) ((r-5)/2) (PathAudit.seq [4, 5, 10, 7, 7, 9, 9, 10, 11, 11, 12, 12, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 6, 5, 8]) seed106 <;> omega
    apply useBlock 18 5 4 4 ((l-5)/2) ((r-5)/2) (PathAudit.seq [4, 6, 8, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6, 7, 5, 4]) seed48 <;> omega
theorem row1_6 (l r : Nat) (h : r=6) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h10 : l=r+4
    · apply useBlock 24 10 5 6 ((l-10)/2) ((r-6)/2) (PathAudit.seq [5, 5, 6, 10, 9, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 7, 7, 6]) seed107 <;> omega
    by_cases h12 : l=r+6
    · apply useBlock 26 12 4 8 ((l-12)/2) ((r-6)/2) (PathAudit.seq [4, 5, 7, 9, 8, 10, 10, 11, 11, 12, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6, 9, 4, 6, 8]) seed108 <;> omega
    apply useBlock 8 0 0 3 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h9 : l=r+3
    · apply useBlock 23 9 4 7 ((l-9)/2) ((r-6)/2) (PathAudit.seq [4, 5, 5, 6, 6, 7, 9, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 10, 10, 11, 8, 7]) seed109 <;> omega
    by_cases h11 : l=r+5
    · apply useBlock 25 11 4 8 ((l-11)/2) ((r-6)/2) (PathAudit.seq [4, 4, 5, 5, 6, 6, 9, 9, 10, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3, 10, 11, 11, 12, 8, 8]) seed110 <;> omega
    by_cases h13 : l=r+7
    · apply useBlock 27 13 4 9 ((l-13)/2) ((r-6)/2) (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 10, 11, 11, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 12, 12, 13, 10, 9]) seed111 <;> omega
    apply useBlock 19 5 5 4 ((l-5)/2) ((r-6)/2) (PathAudit.seq [5, 6, 9, 8, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 7, 7, 5, 4]) seed112 <;> omega
theorem row1_7 (l r : Nat) (h : r=7) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h8 : l=r+1
    · apply useBlock 23 8 4 7 ((l-8)/2) ((r-7)/2) (PathAudit.seq [4, 8, 8, 9, 10, 10, 11, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 9, 6, 7]) seed113 <;> omega
    by_cases h10 : l=r+3
    · apply useBlock 25 10 4 8 ((l-10)/2) ((r-7)/2) (PathAudit.seq [4, 4, 9, 8, 10, 10, 11, 11, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 9, 7, 5, 5, 6, 8]) seed114 <;> omega
    by_cases h12 : l=r+5
    · apply useBlock 27 12 4 9 ((l-12)/2) ((r-7)/2) (PathAudit.seq [4, 4, 5, 6, 6, 10, 11, 11, 12, 12, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 8, 10, 9, 8, 5, 9]) seed115 <;> omega
    by_cases h14 : l=r+7
    · apply useBlock 29 14 4 10 ((l-14)/2) ((r-7)/2) (PathAudit.seq [4, 4, 5, 5, 6, 9, 11, 11, 12, 12, 13, 13, 14, 7, 0, 0, 1, 1, 2, 2, 3, 3, 9, 10, 7, 6, 8, 8, 10]) seed116 <;> omega
    apply useBlock 9 0 0 4 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h9 : l=r+2
    · apply useBlock 24 9 4 7 ((l-9)/2) ((r-7)/2) (PathAudit.seq [4, 6, 9, 8, 10, 10, 11, 11, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 9, 7, 5, 6, 7]) seed117 <;> omega
    by_cases h11 : l=r+4
    · apply useBlock 26 11 4 8 ((l-11)/2) ((r-7)/2) (PathAudit.seq [4, 6, 7, 9, 9, 10, 11, 11, 12, 12, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 7, 10, 5, 6, 8]) seed118 <;> omega
    apply useBlock 18 3 4 4 ((l-3)/2) ((r-7)/2) (PathAudit.seq [4, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 6, 8, 8, 7, 5, 4]) seed33 <;> omega
theorem row1_8 (l r : Nat) (h : r=8) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h8 : l=r+0
    · apply useBlock 24 8 5 6 ((l-8)/2) ((r-8)/2) (PathAudit.seq [5, 7, 8, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 9, 10, 7, 6]) seed61 <;> omega
    by_cases h10 : l=r+2
    · apply useBlock 26 10 4 8 ((l-10)/2) ((r-8)/2) (PathAudit.seq [4, 5, 8, 10, 10, 11, 11, 12, 12, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 9, 7, 4, 6, 6, 9, 8]) seed119 <;> omega
    by_cases h12 : l=r+4
    · apply useBlock 28 12 4 9 ((l-12)/2) ((r-8)/2) (PathAudit.seq [4, 6, 8, 8, 10, 11, 11, 12, 12, 13, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 9, 10, 7, 5, 6, 9]) seed120 <;> omega
    apply useBlock 20 4 5 4 ((l-4)/2) ((r-8)/2) (PathAudit.seq [5, 6, 6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 8, 8, 9, 9, 5, 4, 4]) seed121 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h9 : l=r+1
    · apply useBlock 25 9 4 8 ((l-9)/2) ((r-8)/2) (PathAudit.seq [4, 4, 5, 5, 6, 6, 9, 7, 7, 0, 0, 1, 1, 2, 2, 3, 3, 10, 12, 11, 10, 8, 11, 9, 8]) seed122 <;> omega
    by_cases h11 : l=r+3
    · apply useBlock 27 11 4 9 ((l-11)/2) ((r-8)/2) (PathAudit.seq [4, 5, 5, 6, 6, 7, 7, 8, 10, 9, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 12, 12, 13, 10, 11, 11, 9]) seed123 <;> omega
    apply useBlock 19 3 5 4 ((l-3)/2) ((r-8)/2) (PathAudit.seq [5, 6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 7, 9, 8, 7, 5, 4]) seed124 <;> omega
theorem row1_9 (l r : Nat) (h : r=9) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h10 : l=r+1
    · apply useBlock 27 10 4 9 ((l-10)/2) ((r-9)/2) (PathAudit.seq [4, 4, 8, 10, 11, 11, 12, 12, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6, 5, 5, 9, 10, 6, 7, 8, 9]) seed125 <;> omega
    by_cases h12 : l=r+3
    · apply useBlock 29 12 6 8 ((l-12)/2) ((r-9)/2) (PathAudit.seq [6, 6, 7, 7, 9, 12, 12, 10, 13, 13, 14, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 8, 11, 9, 8]) seed126 <;> omega
    apply useBlock 21 4 6 4 ((l-4)/2) ((r-9)/2) (PathAudit.seq [6, 5, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 8, 9, 10, 8, 7, 6, 4]) seed127 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h9 : l=r+0
    · apply useBlock 26 9 4 8 ((l-9)/2) ((r-9)/2) (PathAudit.seq [4, 9, 9, 10, 11, 11, 12, 12, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 5, 5, 6, 6, 10, 7, 7, 8]) seed67 <;> omega
    by_cases h11 : l=r+2
    · apply useBlock 28 11 6 7 ((l-11)/2) ((r-9)/2) (PathAudit.seq [6, 8, 10, 10, 9, 12, 11, 11, 13, 13, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 7, 9, 8, 7]) seed128 <;> omega
    apply useBlock 20 3 5 4 ((l-3)/2) ((r-9)/2) (PathAudit.seq [5, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 9, 9, 8, 6, 6, 5, 4, 4]) seed129 <;> omega
theorem row1_10 (l r : Nat) (h : r=10) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h10 : l=r+0
    · apply useBlock 28 10 4 9 ((l-10)/2) ((r-10)/2) (PathAudit.seq [4, 8, 10, 11, 11, 12, 12, 13, 13, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5, 4, 6, 5, 8, 6, 9, 10, 7, 9]) seed69 <;> omega
    apply useBlock 20 2 5 4 ((l-2)/2) ((r-10)/2) (PathAudit.seq [5, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 6, 9, 9, 8, 8, 6, 5, 4, 4]) seed130 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h11 : l=r+1
    · apply useBlock 29 11 5 9 ((l-11)/2) ((r-10)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 11, 11, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12, 12, 13, 13, 14, 9, 9]) seed131 <;> omega
    apply useBlock 21 3 6 4 ((l-3)/2) ((r-10)/2) (PathAudit.seq [6, 8, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 6, 9, 9, 10, 7, 5, 5, 4]) seed132 <;> omega
theorem row1_11 (l r : Nat) (h : r=11) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed133 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h11 : l=r+0
    · apply useBlock 20 11 4 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [4, 6, 5, 4, 8, 7, 6, 8, 9, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 5]) seed72 <;> omega
    apply useBlock 22 3 6 4 ((l-3)/2) ((r-11)/2) (PathAudit.seq [6, 8, 7, 0, 0, 1, 1, 2, 2, 3, 3, 7, 5, 6, 10, 10, 9, 9, 8, 5, 4, 4]) seed134 <;> omega
theorem row1_12 (l r : Nat) (h : r=12) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 22 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 8, 9, 9, 10, 10, 6, 7, 5, 5, 4]) seed135 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 23 3 7 4 ((l-3)/2) ((r-12)/2) (PathAudit.seq [7, 7, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 9, 8, 10, 9, 11, 10, 6, 6, 5, 5, 4]) seed136 <;> omega
theorem row1_13 (l r : Nat) (h : r=13) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 23 2 6 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 6, 11, 10, 10, 9, 9, 7, 8, 5, 7, 4, 5]) seed137 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h13 : l=r+0
    · apply useBlock 22 13 4 6 ((l-13)/2) ((r-1)/2) (PathAudit.seq [4, 4, 6, 5, 9, 8, 5, 7, 8, 10, 10, 9, 7, 0, 0, 1, 1, 2, 2, 3, 3, 6]) seed76 <;> omega
    apply useBlock 24 3 6 5 ((l-3)/2) ((r-13)/2) (PathAudit.seq [6, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 10, 11, 11, 9, 8, 7, 7, 6, 5, 5]) seed138 <;> omega
theorem row1_14 (l r : Nat) (h : r=14) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 24 2 6 5 ((l-2)/2) ((r-14)/2) (PathAudit.seq [6, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 11, 11, 10, 10, 8, 9, 7, 7, 6, 5, 5]) seed139 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 23 1 7 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 10, 11, 9, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4]) seed2 <;> omega
theorem row1_15 (l r : Nat) (h : r=15) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 25 2 7 5 ((l-2)/2) ((r-15)/2) (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 11, 12, 10, 11, 8, 10, 7, 8, 6, 6, 5, 5]) seed140 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 24 1 7 4 ((l-1)/2) ((r-15)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 4]) seed10 <;> omega
theorem row1_16 (l r : Nat) (h : r=16) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 6 6 ((l-2)/2) ((r-16)/2) (PathAudit.seq [6, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 12, 12, 11, 11, 8, 8, 10, 10, 7, 7, 5, 5, 6]) seed141 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 25 1 7 5 ((l-1)/2) ((r-16)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 12, 10, 11, 9, 10, 8, 9, 7, 8, 5, 6, 6, 4, 4, 5]) seed3 <;> omega
theorem row1_17 (l r : Nat) (h : r=17) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 27 2 6 7 ((l-2)/2) ((r-17)/2) (PathAudit.seq [6, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 12, 13, 11, 12, 10, 10, 7, 11, 8, 8, 6, 5, 5, 7]) seed142 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 26 1 7 5 ((l-1)/2) ((r-17)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 12, 12, 11, 11, 10, 10, 9, 9, 8, 8, 6, 6, 7, 4, 4, 5, 5]) seed11 <;> omega
theorem row1_18 (l r : Nat) (h : r=18) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 28 2 6 7 ((l-2)/2) ((r-18)/2) (PathAudit.seq [6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 9, 13, 13, 12, 12, 11, 10, 8, 11, 9, 8, 5, 7, 7]) seed143 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 27 1 7 6 ((l-1)/2) ((r-18)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 12, 13, 11, 12, 10, 11, 9, 10, 8, 9, 7, 5, 6, 8, 5, 4, 4, 6]) seed4 <;> omega
theorem row1_19 (l r : Nat) (h : r=19) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 29 2 6 8 ((l-2)/2) ((r-19)/2) (PathAudit.seq [6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 9, 13, 14, 12, 13, 11, 12, 9, 11, 8, 10, 7, 7, 5, 8]) seed144 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 28 1 7 6 ((l-1)/2) ((r-19)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 8, 6, 7, 8, 4, 4, 5, 5, 6]) seed12 <;> omega
theorem row1_20 (l r : Nat) (h : r=20) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 30 2 6 8 ((l-2)/2) ((r-20)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 14, 14, 13, 13, 12, 12, 10, 11, 9, 10, 8]) seed145 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 29 1 8 6 ((l-1)/2) ((r-20)/2) (PathAudit.seq [8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 7, 8, 9, 5, 4, 6, 5, 7, 6]) seed5 <;> omega
theorem row1_21 (l r : Nat) (h : r=21) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 31 2 7 8 ((l-2)/2) ((r-21)/2) (PathAudit.seq [7, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 9, 7, 6, 6, 8]) seed146 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 30 1 7 7 ((l-1)/2) ((r-21)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 9, 6, 8, 8, 4, 4, 5, 5, 6, 7]) seed13 <;> omega
theorem row1_22 (l r : Nat) (h : r=22) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 32 2 6 9 ((l-2)/2) ((r-22)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 15, 15, 14, 14, 13, 13, 12, 11, 10, 12, 8, 10, 9]) seed147 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 31 1 7 8 ((l-1)/2) ((r-22)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 10, 8, 6, 7, 9, 6, 5, 5, 4, 4, 8]) seed6 <;> omega
theorem row1_23 (l r : Nat) (h : r=23) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 33 2 6 10 ((l-2)/2) ((r-23)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 15, 16, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 10]) seed148 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 32 1 7 8 ((l-1)/2) ((r-23)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 8, 7, 9, 5, 6, 6, 4, 4, 5, 8]) seed14 <;> omega
theorem row1_24 (l r : Nat) (h : r=24) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 34 2 6 10 ((l-2)/2) ((r-24)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 16, 16, 15, 15, 14, 14, 13, 13, 9, 12, 12, 11, 8, 10, 10]) seed149 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 33 1 7 9 ((l-1)/2) ((r-24)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 10, 7, 8, 8, 6, 6, 5, 5, 4, 4, 9]) seed7 <;> omega
theorem row1_25 (l r : Nat) (h : r=25) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed133 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 34 1 7 9 ((l-1)/2) ((r-25)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4, 9]) seed15 <;> omega
theorem row1_26 (l r : Nat) (h : r=26) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 22 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 8, 9, 9, 10, 10, 6, 7, 5, 5, 4]) seed135 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 35 1 7 10 ((l-1)/2) ((r-26)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 4, 10]) seed8 <;> omega
theorem row1_27 (l r : Nat) (h : r=27) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed133 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 36 1 7 10 ((l-1)/2) ((r-27)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 16, 17, 17, 15, 15, 16, 13, 14, 14, 12, 11, 13, 12, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4, 9, 11, 10]) seed16 <;> omega
theorem row1_28 (l r : Nat) (h : r=28) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 22 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 8, 9, 9, 10, 10, 6, 7, 5, 5, 4]) seed135 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 23 3 7 4 ((l-3)/2) ((r-12)/2) (PathAudit.seq [7, 7, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 9, 8, 10, 9, 11, 10, 6, 6, 5, 5, 4]) seed136 <;> omega
theorem row1_29 (l r : Nat) (h : r=29) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed133 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 38 1 8 10 ((l-1)/2) ((r-29)/2) (PathAudit.seq [8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 9, 10, 11, 7, 8, 9, 7, 6, 6, 5, 5, 4, 10]) seed17 <;> omega
theorem row1_30 (l r : Nat) (h : r=30) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 22 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 8, 9, 9, 10, 10, 6, 7, 5, 5, 4]) seed135 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 23 1 7 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 10, 11, 9, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4]) seed2 <;> omega
theorem row1_31 (l r : Nat) (h : r=31) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed133 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 24 1 7 4 ((l-1)/2) ((r-15)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 4]) seed10 <;> omega
theorem row1_32 (l r : Nat) (h : r=32) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 22 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 8, 9, 9, 10, 10, 6, 7, 5, 5, 4]) seed135 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 23 1 7 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 10, 11, 9, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4]) seed2 <;> omega
theorem row1_33 (l r : Nat) (h : r=33) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed133 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 24 1 7 4 ((l-1)/2) ((r-15)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 4]) seed10 <;> omega
theorem row1_34 (l r : Nat) (h : r=34) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 22 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 8, 9, 9, 10, 10, 6, 7, 5, 5, 4]) seed135 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 23 1 7 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 10, 11, 9, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4]) seed2 <;> omega
theorem row1_35 (l r : Nat) (h : r=35) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed133 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 24 1 7 4 ((l-1)/2) ((r-15)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 4]) seed10 <;> omega
theorem row1_36 (l r : Nat) (h : r=36) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 22 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 8, 9, 9, 10, 10, 6, 7, 5, 5, 4]) seed135 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 23 1 7 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 10, 11, 9, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4]) seed2 <;> omega
theorem row1_37 (l r : Nat) (h : r=37) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed133 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 24 1 7 4 ((l-1)/2) ((r-15)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 4]) seed10 <;> omega
theorem row1_38 (l r : Nat) (h : r=38) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 22 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 8, 9, 9, 10, 10, 6, 7, 5, 5, 4]) seed135 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 23 1 7 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 10, 11, 9, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4]) seed2 <;> omega
theorem row1_39 (l r : Nat) (h : r=39) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed133 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 24 1 7 4 ((l-1)/2) ((r-15)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 4]) seed10 <;> omega
theorem row1_40 (l r : Nat) (h : 40≤r ∧ r%2=0) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 22 2 6 4 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 8, 0, 0, 1, 1, 2, 2, 3, 3, 4, 7, 8, 9, 9, 10, 10, 6, 7, 5, 5, 4]) seed135 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 23 1 7 4 ((l-1)/2) ((r-14)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 10, 11, 9, 10, 8, 9, 7, 8, 6, 6, 5, 5, 4, 4]) seed2 <;> omega
theorem row1_41 (l r : Nat) (h : 40≤r ∧ r%2=1) (le : r≤l) (lo : 15≤l+r) : Fits (l+r+8) 7 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 21 2 6 4 ((l-2)/2) ((r-11)/2) (PathAudit.seq [6, 7, 0, 0, 1, 1, 2, 2, 3, 3, 8, 6, 10, 9, 9, 8, 7, 5, 5, 4, 4]) seed133 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 24 1 7 4 ((l-1)/2) ((r-15)/2) (PathAudit.seq [7, 0, 0, 1, 1, 2, 2, 3, 3, 11, 11, 10, 10, 9, 9, 8, 8, 7, 6, 6, 5, 5, 4, 4]) seed10 <;> omega
theorem large (n : Nat) (hn : 23≤n) : AllAt n 7 true := by
  intro l hl
  let r := n-l-8
  have e : n=l+r+8 := by unfold r; omega
  rw [e]
  by_cases le : l≤r
  · have low : 15≤l+r := by omega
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
  · have low : 15≤l+r := by omega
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
theorem alphaYes8 : AllAt 8 7 true := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply useBlock 8 0 0 3 0 0 (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3])
    · decide +kernel
    all_goals omega
  omega
theorem alpha (n : Nat) (hn : 8≤n) : AllAt n 7 true ↔ n=8 ∨ 23≤n := by
  constructor
  · intro H
    by_cases h : n=8
    · exact Or.inl h
    have e := secondEdge (s:=7) (by decide) (by omega : 1+7<n) (H 1 (by omega))
    have lower := e.1
    have evenBound := e.2
    omega
  · intro h
    by_cases e8 : n=8
    · subst n; exact alphaYes8
    exact large n (by omega)
theorem ordinaryYes8 : AllAt 8 7 false := by
  intro p hp
  exact weaken (alphaYes8 p hp)
theorem oNo9 : ¬AllAt 9 7 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (8, 7), (0, 1)] <;> decide +kernel
theorem oNo10 : ¬AllAt 10 7 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (8, 7), (0, 1), (9, 8)] <;> decide +kernel
theorem oNo11 : ¬AllAt 11 7 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (8, 7), (0, 1), (9, 8), (10, 9)] <;> decide +kernel
theorem ordinaryYes12 : AllAt 12 7 false := by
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
    apply plain (PathAudit.seq [6, 5, 7, 4, 0, 11, 1, 10, 2, 9, 3, 8])
    decide +kernel
  omega
theorem ordinaryYes13 : AllAt 13 7 false := by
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
    apply plain (PathAudit.seq [7, 4, 8, 6, 5, 0, 12, 1, 11, 2, 10, 3, 9])
    decide +kernel
  omega
theorem ordinaryYes14 : AllAt 14 7 false := by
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
    apply plain (PathAudit.seq [6, 8, 9, 5, 0, 13, 1, 12, 2, 11, 3, 10, 4, 7])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [7, 8, 6, 9, 5, 0, 13, 1, 12, 2, 11, 3, 10, 4])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [7, 8, 5, 9, 4, 6, 0, 13, 1, 12, 2, 11, 3, 10])
    decide +kernel
  omega
theorem ordinaryYes15 : AllAt 15 7 false := by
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
    apply plain (PathAudit.seq [8, 10, 7, 6, 0, 14, 1, 13, 2, 12, 3, 11, 4, 9, 5])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [10, 5, 9, 8, 6, 0, 14, 1, 13, 2, 12, 3, 11, 4, 7])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [9, 5, 10, 7, 8, 6, 0, 14, 1, 13, 2, 12, 3, 11, 4])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [6, 8, 9, 5, 10, 4, 7, 0, 14, 1, 13, 2, 12, 3, 11])
    decide +kernel
  omega
theorem ordinaryYes16 : AllAt 16 7 false := by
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
    apply plain (PathAudit.seq [6, 8, 5, 11, 7, 0, 15, 1, 14, 2, 13, 3, 12, 4, 9, 10])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [10, 9, 6, 11, 5, 7, 0, 15, 1, 14, 2, 13, 3, 12, 4, 8])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [10, 6, 11, 5, 8, 9, 7, 0, 15, 1, 14, 2, 13, 3, 12, 4])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [10, 4, 11, 6, 7, 9, 5, 8, 0, 15, 1, 14, 2, 13, 3, 12])
    decide +kernel
  omega
theorem ordinaryYes17 : AllAt 17 7 false := by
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
    apply plain (PathAudit.seq [7, 12, 5, 11, 8, 0, 16, 1, 15, 2, 14, 3, 13, 4, 6, 10, 9])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [9, 10, 5, 12, 6, 8, 0, 16, 1, 15, 2, 14, 3, 13, 4, 7, 11])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [11, 6, 12, 5, 9, 10, 8, 0, 16, 1, 15, 2, 14, 3, 13, 4, 7])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [10, 9, 7, 11, 6, 12, 5, 8, 0, 16, 1, 15, 2, 14, 3, 13, 4])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [7, 6, 10, 8, 11, 5, 12, 4, 9, 0, 16, 1, 15, 2, 14, 3, 13])
    decide +kernel
  omega
theorem ordinaryYes18 : AllAt 18 7 false := by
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
    apply plain (PathAudit.seq [11, 6, 12, 5, 13, 9, 0, 17, 1, 16, 2, 15, 3, 14, 4, 7, 8, 10])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [10, 7, 13, 5, 12, 8, 9, 0, 17, 1, 16, 2, 15, 3, 14, 4, 6, 11])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [8, 12, 6, 13, 5, 10, 11, 9, 0, 17, 1, 16, 2, 15, 3, 14, 4, 7])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [7, 13, 5, 12, 8, 10, 11, 6, 9, 0, 17, 1, 16, 2, 15, 3, 14, 4])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [11, 6, 9, 7, 8, 12, 5, 13, 4, 10, 0, 17, 1, 16, 2, 15, 3, 14])
    decide +kernel
  omega
theorem ordinaryYes19 : AllAt 19 7 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 18, 1, 17, 2, 16, 3, 15, 4, 14, 5, 13, 6, 12, 7, 11, 8, 10, 9])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [7, 0, 18, 1, 17, 2, 16, 3, 15, 4, 14, 5, 13, 8, 11, 9, 10, 6, 12])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [9, 7, 0, 18, 1, 17, 2, 16, 3, 15, 4, 14, 5, 13, 8, 11, 10, 6, 12])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [10, 8, 7, 0, 18, 1, 17, 2, 16, 3, 15, 4, 14, 5, 13, 9, 12, 6, 11])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [12, 6, 10, 7, 0, 18, 1, 17, 2, 16, 3, 15, 4, 14, 5, 13, 8, 9, 11])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [12, 6, 10, 9, 7, 0, 18, 1, 17, 2, 16, 3, 15, 4, 14, 5, 13, 8, 11])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [8, 14, 5, 13, 6, 10, 0, 18, 1, 17, 2, 16, 3, 15, 4, 7, 12, 11, 9])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [8, 13, 5, 14, 7, 11, 10, 0, 18, 1, 17, 2, 16, 3, 15, 4, 6, 12, 9])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [12, 8, 13, 6, 14, 5, 11, 10, 0, 18, 1, 17, 2, 16, 3, 15, 4, 7, 9])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [12, 8, 13, 6, 14, 5, 11, 9, 10, 0, 18, 1, 17, 2, 16, 3, 15, 4, 7])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [11, 9, 12, 8, 7, 13, 6, 14, 5, 10, 0, 18, 1, 17, 2, 16, 3, 15, 4])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [10, 9, 6, 8, 12, 7, 13, 5, 14, 4, 11, 0, 18, 1, 17, 2, 16, 3, 15])
    decide +kernel
  omega
theorem ordinaryYes20 : AllAt 20 7 false := by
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
    apply plain (PathAudit.seq [12, 7, 15, 5, 14, 8, 11, 0, 19, 1, 18, 2, 17, 3, 16, 4, 6, 13, 9, 10])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [10, 9, 15, 5, 14, 6, 13, 11, 0, 19, 1, 18, 2, 17, 3, 16, 4, 7, 12, 8])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [9, 10, 12, 8, 15, 5, 14, 6, 11, 0, 19, 1, 18, 2, 17, 3, 16, 4, 7, 13])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [9, 13, 8, 14, 6, 15, 5, 12, 10, 11, 0, 19, 1, 18, 2, 17, 3, 16, 4, 7])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [10, 12, 9, 13, 8, 7, 14, 6, 15, 5, 11, 0, 19, 1, 18, 2, 17, 3, 16, 4])
    decide +kernel
  by_cases h12 : p=12
  · subst p
    apply plain (PathAudit.seq [6, 10, 9, 11, 8, 13, 7, 14, 5, 15, 4, 12, 0, 19, 1, 18, 2, 17, 3, 16])
    decide +kernel
  omega
theorem ordinaryYes21 : AllAt 21 7 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 20, 1, 19, 2, 18, 3, 17, 4, 16, 5, 15, 6, 14, 7, 13, 8, 12, 9, 11, 10])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [7, 0, 20, 1, 19, 2, 18, 3, 17, 4, 16, 5, 15, 6, 14, 8, 13, 9, 12, 10, 11])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [10, 7, 0, 20, 1, 19, 2, 18, 3, 17, 4, 16, 5, 15, 6, 14, 8, 13, 9, 11, 12])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [11, 12, 7, 0, 20, 1, 19, 2, 18, 3, 17, 4, 16, 5, 15, 6, 14, 8, 10, 13, 9])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [11, 12, 10, 7, 0, 20, 1, 19, 2, 18, 3, 17, 4, 16, 5, 15, 6, 14, 8, 13, 9])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [9, 12, 10, 11, 7, 0, 20, 1, 19, 2, 18, 3, 17, 4, 16, 5, 15, 6, 14, 8, 13])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [10, 11, 13, 9, 12, 7, 0, 20, 1, 19, 2, 18, 3, 17, 4, 16, 5, 15, 6, 14, 8])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [11, 10, 13, 7, 15, 8, 12, 0, 20, 1, 19, 2, 18, 3, 17, 4, 6, 16, 5, 14, 9])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [11, 10, 8, 16, 5, 15, 6, 12, 0, 20, 1, 19, 2, 18, 3, 17, 4, 7, 14, 9, 13])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [11, 10, 13, 7, 16, 5, 15, 8, 12, 0, 20, 1, 19, 2, 18, 3, 17, 4, 6, 14, 9])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [13, 5, 16, 6, 15, 8, 14, 9, 10, 12, 0, 20, 1, 19, 2, 18, 3, 17, 4, 7, 11])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [14, 9, 11, 10, 13, 7, 15, 6, 16, 5, 12, 0, 20, 1, 19, 2, 18, 3, 17, 4, 8])
    decide +kernel
  by_cases h12 : p=12
  · subst p
    apply plain (PathAudit.seq [10, 11, 14, 8, 13, 9, 7, 15, 6, 16, 5, 12, 0, 20, 1, 19, 2, 18, 3, 17, 4])
    decide +kernel
  by_cases h13 : p=13
  · subst p
    apply plain (PathAudit.seq [11, 6, 10, 12, 9, 8, 14, 7, 15, 5, 16, 4, 13, 0, 20, 1, 19, 2, 18, 3, 17])
    decide +kernel
  omega
theorem ordinaryYes22 : AllAt 22 7 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 21, 1, 20, 2, 19, 3, 18, 4, 17, 5, 16, 6, 15, 7, 14, 8, 13, 9, 12, 10, 11])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [8, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17, 5, 16, 6, 15, 9, 11, 12, 7, 14, 10, 13])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [10, 8, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17, 5, 16, 6, 15, 9, 13, 12, 7, 14, 11])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [12, 9, 8, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17, 5, 16, 6, 15, 10, 14, 7, 13, 11])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [12, 13, 10, 8, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17, 5, 16, 6, 15, 9, 14, 7, 11])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [10, 13, 11, 12, 8, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17, 5, 16, 6, 15, 9, 14, 7])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [11, 14, 7, 13, 9, 8, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17, 5, 16, 6, 15, 10, 12])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [12, 10, 13, 7, 14, 9, 8, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17, 5, 16, 6, 15, 11])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [10, 14, 7, 17, 5, 16, 8, 13, 0, 21, 1, 20, 2, 19, 3, 18, 4, 6, 15, 9, 12, 11])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [11, 10, 14, 7, 17, 5, 16, 8, 13, 0, 21, 1, 20, 2, 19, 3, 18, 4, 6, 15, 9, 12])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [11, 12, 10, 15, 6, 16, 5, 17, 9, 13, 0, 21, 1, 20, 2, 19, 3, 18, 4, 7, 14, 8])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [9, 15, 8, 16, 6, 17, 5, 14, 10, 11, 13, 0, 21, 1, 20, 2, 19, 3, 18, 4, 7, 12])
    decide +kernel
  by_cases h12 : p=12
  · subst p
    apply plain (PathAudit.seq [11, 10, 12, 15, 9, 14, 7, 16, 6, 17, 5, 13, 0, 21, 1, 20, 2, 19, 3, 18, 4, 8])
    decide +kernel
  by_cases h13 : p=13
  · subst p
    apply plain (PathAudit.seq [9, 14, 8, 15, 11, 12, 10, 7, 16, 6, 17, 5, 13, 0, 21, 1, 20, 2, 19, 3, 18, 4])
    decide +kernel
  by_cases h14 : p=14
  · subst p
    apply plain (PathAudit.seq [11, 6, 12, 10, 13, 9, 8, 15, 7, 16, 5, 17, 4, 14, 0, 21, 1, 20, 2, 19, 3, 18])
    decide +kernel
  omega
theorem ordinary (n : Nat) (hn : 8≤n) : AllAt n 7 false ↔ n=8 ∨ 12≤n := by
  constructor
  · intro H
    have ne9 : n≠9 := by intro he; subst n; exact oNo9 H
    have ne10 : n≠10 := by intro he; subst n; exact oNo10 H
    have ne11 : n≠11 := by intro he; subst n; exact oNo11 H
    omega
  · intro h
    by_cases e8 : n=8
    · subst n; exact ordinaryYes8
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
    by_cases e21 : n=21
    · subst n; exact ordinaryYes21
    by_cases e22 : n=22
    · subst n; exact ordinaryYes22
    exact fun p hp => weaken (large n (by omega) p hp)
#check alpha
#print axioms alpha
#check ordinary
#print axioms ordinary
end Runs7
