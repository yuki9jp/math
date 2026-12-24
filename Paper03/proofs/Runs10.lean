import Endpoint
open PathAudit
namespace Runs10
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000
theorem seed0 : SeedOK 11 10 0 0 5 (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) = true := by decide +kernel
theorem seed1 : SeedOK 12 10 0 0 5 (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]) = true := by decide +kernel
theorem seed2 : SeedOK 34 10 1 10 6 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 9, 10, 8, 9, 7, 8, 6, 7, 5, 6]) = true := by decide +kernel
theorem seed3 : SeedOK 36 10 1 10 7 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 10, 9, 11, 7, 8, 8, 9, 5, 6, 6, 7]) = true := by decide +kernel
theorem seed4 : SeedOK 38 10 1 10 8 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 9, 10, 8, 9, 11, 11, 5, 6, 6, 7, 7, 8]) = true := by decide +kernel
theorem seed5 : SeedOK 40 10 1 10 9 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 11, 11, 10, 9, 8, 6, 12, 8, 7, 5, 6, 7, 9]) = true := by decide +kernel
theorem seed6 : SeedOK 42 10 1 10 10 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 11, 12, 9, 11, 8, 9, 7, 8, 6, 7, 5, 6, 12, 10]) = true := by decide +kernel
theorem seed7 : SeedOK 44 10 1 10 11 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 12, 11, 13, 9, 10, 8, 9, 12, 8, 7, 7, 6, 6, 5, 11]) = true := by decide +kernel
theorem seed8 : SeedOK 46 10 1 10 12 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 12, 13, 11, 11, 9, 10, 13, 8, 7, 9, 8, 6, 5, 7, 6, 12]) = true := by decide +kernel
theorem seed9 : SeedOK 48 10 1 10 13 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 23, 23, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 12, 13, 14, 9, 11, 8, 10, 12, 9, 7, 8, 6, 7, 5, 6, 11, 13]) = true := by decide +kernel
theorem seed10 : SeedOK 50 10 1 10 14 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 24, 24, 23, 23, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 13, 13, 14, 11, 12, 12, 9, 10, 7, 7, 11, 9, 6, 6, 5, 8, 8, 14]) = true := by decide +kernel
theorem seed11 : SeedOK 52 10 1 10 15 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 25, 25, 24, 24, 23, 23, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 9, 9, 8, 8, 7, 7, 6, 6, 5, 15]) = true := by decide +kernel
theorem seed12 : SeedOK 54 10 1 10 16 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 25, 26, 26, 24, 24, 25, 22, 23, 23, 21, 21, 22, 19, 20, 20, 18, 18, 19, 16, 17, 17, 15, 14, 14, 13, 13, 12, 12, 11, 11, 9, 10, 8, 9, 7, 8, 6, 7, 5, 6, 15, 16]) = true := by decide +kernel
theorem seed13 : SeedOK 33 10 1 10 6 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 9, 9, 10, 7, 8, 8, 6, 5, 7, 6]) = true := by decide +kernel
theorem seed14 : SeedOK 35 10 1 10 7 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 9, 10, 11, 7, 6, 6, 5, 9, 8, 8, 7]) = true := by decide +kernel
theorem seed15 : SeedOK 37 10 1 10 8 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 10, 11, 9, 9, 8, 7, 7, 6, 6, 5, 11, 8]) = true := by decide +kernel
theorem seed16 : SeedOK 39 10 1 10 9 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 11, 11, 8, 10, 7, 9, 12, 8, 6, 7, 5, 6, 9]) = true := by decide +kernel
theorem seed17 : SeedOK 41 10 1 11 9 (PathAudit.seq [11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 19, 20, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 10, 12, 9, 10, 8, 8, 7, 7, 6, 6, 11, 9]) = true := by decide +kernel
theorem seed18 : SeedOK 43 10 1 10 11 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 12, 12, 9, 11, 8, 10, 13, 9, 7, 8, 6, 7, 5, 6, 11]) = true := by decide +kernel
theorem seed19 : SeedOK 45 10 1 10 12 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 12, 13, 10, 11, 13, 9, 11, 8, 9, 7, 8, 6, 7, 5, 6, 12]) = true := by decide +kernel
theorem seed20 : SeedOK 47 10 1 10 13 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 23, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 12, 13, 14, 10, 11, 12, 8, 11, 7, 8, 9, 7, 6, 6, 5, 9, 13]) = true := by decide +kernel
theorem seed21 : SeedOK 49 10 1 10 14 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 24, 23, 23, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 13, 13, 14, 11, 12, 12, 10, 9, 11, 7, 8, 8, 9, 5, 6, 6, 7, 14]) = true := by decide +kernel
theorem seed22 : SeedOK 51 10 1 10 15 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 25, 24, 24, 23, 23, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 14, 14, 13, 13, 12, 12, 11, 11, 9, 10, 8, 9, 7, 8, 6, 7, 5, 6, 15]) = true := by decide +kernel
theorem seed23 : SeedOK 31 10 1 10 5 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 9, 9, 8, 8, 7, 7, 6, 6, 5]) = true := by decide +kernel
theorem seed24 : SeedOK 33 10 2 6 10 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 15, 16, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 10]) = true := by decide +kernel
theorem seed25 : SeedOK 35 10 2 6 11 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 16, 17, 15, 16, 14, 15, 13, 14, 12, 12, 10, 13, 8, 10, 9, 11]) = true := by decide +kernel
theorem seed26 : SeedOK 37 10 2 6 12 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 10, 13, 12, 10, 8, 11, 9, 12]) = true := by decide +kernel
theorem seed27 : SeedOK 39 10 2 6 13 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 12, 12, 14, 8, 10, 9, 11, 10, 13]) = true := by decide +kernel
theorem seed28 : SeedOK 41 10 2 6 14 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 19, 20, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 12, 13, 13, 11, 10, 12, 8, 10, 9, 14]) = true := by decide +kernel
theorem seed29 : SeedOK 29 10 2 6 8 (PathAudit.seq [6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 9, 13, 14, 12, 13, 11, 12, 9, 11, 8, 10, 7, 7, 5, 8]) = true := by decide +kernel
theorem seed30 : SeedOK 34 10 2 6 10 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 16, 16, 15, 15, 14, 14, 13, 13, 9, 12, 12, 11, 8, 10, 10]) = true := by decide +kernel
theorem seed31 : SeedOK 36 10 2 7 10 (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 17, 17, 16, 16, 15, 15, 14, 14, 13, 12, 12, 11, 11, 10]) = true := by decide +kernel
theorem seed32 : SeedOK 38 10 2 6 12 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 10, 13, 13, 12, 9, 11, 8, 10, 12]) = true := by decide +kernel
theorem seed33 : SeedOK 40 10 2 6 13 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 13, 12, 14, 10, 12, 9, 11, 8, 10, 13]) = true := by decide +kernel
theorem seed34 : SeedOK 26 10 2 7 5 (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) = true := by decide +kernel
theorem seed35 : SeedOK 34 10 3 5 11 (PathAudit.seq [5, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 10, 16, 16, 15, 15, 14, 14, 13, 12, 12, 9, 11, 11]) = true := by decide +kernel
theorem seed36 : SeedOK 36 10 3 5 12 (PathAudit.seq [5, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 9, 11, 10, 12, 11, 17, 17, 16, 16, 15, 15, 14, 13, 13, 12]) = true := by decide +kernel
theorem seed37 : SeedOK 26 10 3 5 7 (PathAudit.seq [5, 8, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 9, 10, 11, 11, 12, 12, 8, 9, 7, 7]) = true := by decide +kernel
theorem seed38 : SeedOK 33 10 3 5 11 (PathAudit.seq [5, 6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 8, 6, 7, 8, 9, 9, 10, 11]) = true := by decide +kernel
theorem seed39 : SeedOK 35 10 3 5 12 (PathAudit.seq [5, 6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 11, 11, 10, 9, 9, 8, 7, 6, 8, 12]) = true := by decide +kernel
theorem seed40 : SeedOK 25 10 3 5 7 (PathAudit.seq [5, 7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 9, 9, 11, 12, 10, 11, 8, 8, 6, 7]) = true := by decide +kernel
theorem seed41 : SeedOK 33 10 4 7 9 (PathAudit.seq [7, 9, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 12, 14, 15, 15, 16, 12, 13, 11, 11, 10, 10, 8, 9]) = true := by decide +kernel
theorem seed42 : SeedOK 35 10 4 7 10 (PathAudit.seq [7, 7, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 10, 16, 16, 17, 14, 15, 15, 13, 12, 12, 11, 11, 9, 8, 8, 10]) = true := by decide +kernel
theorem seed43 : SeedOK 37 10 4 7 11 (PathAudit.seq [7, 7, 16, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 10, 12, 15, 15, 17, 18, 16, 17, 14, 14, 12, 13, 11, 10, 8, 8, 9, 11]) = true := by decide +kernel
theorem seed44 : SeedOK 39 10 4 8 11 (PathAudit.seq [8, 12, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 8, 10, 9, 15, 14, 18, 18, 19, 16, 17, 17, 13, 13, 14, 11, 12, 10, 11]) = true := by decide +kernel
theorem seed45 : SeedOK 27 10 4 6 7 (PathAudit.seq [6, 8, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 11, 12, 13, 11, 10, 9, 9, 7, 8, 5, 7]) = true := by decide +kernel
theorem seed46 : SeedOK 34 10 4 6 10 (PathAudit.seq [6, 14, 15, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 8, 10, 9, 13, 15, 16, 16, 14, 13, 12, 12, 11, 10]) = true := by decide +kernel
theorem seed47 : SeedOK 36 10 4 8 9 (PathAudit.seq [8, 11, 15, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 8, 10, 13, 16, 16, 17, 17, 14, 14, 13, 12, 12, 10, 11, 9]) = true := by decide +kernel
theorem seed48 : SeedOK 24 10 4 6 5 (PathAudit.seq [6, 7, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 9, 11, 11, 10, 8, 7, 5]) = true := by decide +kernel
theorem seed49 : SeedOK 34 10 5 5 11 (PathAudit.seq [5, 12, 14, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 13, 14, 16, 16, 15, 13, 11, 9, 9, 10, 12, 11]) = true := by decide +kernel
theorem seed50 : SeedOK 36 10 5 5 12 (PathAudit.seq [5, 13, 15, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 10, 13, 14, 16, 17, 17, 15, 14, 11, 11, 9, 12, 12]) = true := by decide +kernel
theorem seed51 : SeedOK 26 10 5 5 7 (PathAudit.seq [5, 9, 9, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 10, 12, 12, 11, 8, 8, 7]) = true := by decide +kernel
theorem seed52 : SeedOK 33 10 5 7 9 (PathAudit.seq [7, 8, 8, 11, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 10, 13, 13, 15, 16, 14, 15, 12, 12, 10, 11, 9, 9]) = true := by decide +kernel
theorem seed53 : SeedOK 35 10 5 7 10 (PathAudit.seq [7, 8, 8, 9, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 11, 16, 17, 15, 16, 14, 15, 13, 13, 12, 12, 10, 9, 11, 10]) = true := by decide +kernel
theorem seed54 : SeedOK 25 10 5 5 7 (PathAudit.seq [5, 6, 6, 7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 9, 11, 10, 12, 11, 8, 8, 7]) = true := by decide +kernel
theorem seed55 : SeedOK 33 10 6 7 9 (PathAudit.seq [7, 7, 8, 10, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 10, 12, 14, 15, 16, 14, 13, 11, 12, 9, 11, 8, 9]) = true := by decide +kernel
theorem seed56 : SeedOK 35 10 6 7 10 (PathAudit.seq [7, 7, 14, 14, 16, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 10, 13, 12, 12, 15, 17, 16, 15, 11, 11, 9, 8, 8, 10]) = true := by decide +kernel
theorem seed57 : SeedOK 37 10 6 7 11 (PathAudit.seq [7, 7, 14, 15, 17, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 10, 12, 11, 15, 16, 18, 17, 16, 12, 13, 14, 10, 8, 8, 9, 11]) = true := by decide +kernel
theorem seed58 : SeedOK 39 10 6 8 11 (PathAudit.seq [8, 8, 14, 16, 18, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 11, 16, 13, 15, 17, 19, 18, 17, 14, 12, 12, 13, 10, 9, 9, 11]) = true := by decide +kernel
theorem seed59 : SeedOK 27 10 6 6 7 (PathAudit.seq [6, 8, 12, 12, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 11, 11, 10, 9, 9, 7, 8, 5, 7]) = true := by decide +kernel
theorem seed60 : SeedOK 34 10 6 8 8 (PathAudit.seq [8, 9, 11, 12, 14, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 10, 12, 13, 15, 16, 16, 14, 13, 11, 10, 8]) = true := by decide +kernel
theorem seed61 : SeedOK 36 10 6 8 9 (PathAudit.seq [8, 11, 14, 14, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 8, 10, 13, 13, 16, 17, 17, 15, 12, 12, 10, 11, 9]) = true := by decide +kernel
theorem seed62 : SeedOK 24 10 6 6 5 (PathAudit.seq [6, 7, 9, 11, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 9, 10, 8, 7, 5]) = true := by decide +kernel
theorem seed63 : SeedOK 34 10 7 5 11 (PathAudit.seq [5, 12, 14, 16, 16, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 13, 14, 15, 13, 11, 9, 9, 10, 12, 11]) = true := by decide +kernel
theorem seed64 : SeedOK 24 10 7 5 6 (PathAudit.seq [5, 7, 8, 11, 11, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 9, 9, 7, 6]) = true := by decide +kernel
theorem seed65 : SeedOK 33 10 7 6 10 (PathAudit.seq [6, 7, 7, 8, 8, 13, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 11, 12, 14, 14, 15, 15, 16, 11, 13, 9, 9, 10, 10]) = true := by decide +kernel
theorem seed66 : SeedOK 23 10 7 5 6 (PathAudit.seq [5, 6, 8, 10, 11, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 8, 9, 7, 6]) = true := by decide +kernel
theorem seed67 : SeedOK 33 10 8 6 10 (PathAudit.seq [6, 6, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 9, 13, 13, 12, 12, 11, 10, 9, 7, 7, 8, 10]) = true := by decide +kernel
theorem seed68 : SeedOK 35 10 8 9 8 (PathAudit.seq [9, 9, 12, 12, 15, 16, 17, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 10, 13, 13, 16, 14, 14, 11, 11, 8, 8]) = true := by decide +kernel
theorem seed69 : SeedOK 37 10 8 7 11 (PathAudit.seq [7, 7, 16, 16, 17, 17, 18, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 10, 12, 15, 15, 14, 14, 12, 13, 11, 10, 8, 8, 9, 11]) = true := by decide +kernel
theorem seed70 : SeedOK 39 10 8 8 11 (PathAudit.seq [8, 8, 15, 17, 18, 18, 19, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 11, 14, 16, 17, 14, 13, 13, 16, 12, 12, 10, 9, 9, 11]) = true := by decide +kernel
theorem seed71 : SeedOK 27 10 8 6 7 (PathAudit.seq [6, 6, 9, 9, 13, 12, 12, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 8, 11, 10, 10, 7, 7]) = true := by decide +kernel
theorem seed72 : SeedOK 34 10 8 8 8 (PathAudit.seq [8, 9, 11, 12, 14, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 10, 12, 13, 15, 14, 13, 11, 10, 8]) = true := by decide +kernel
theorem seed73 : SeedOK 36 10 8 9 8 (PathAudit.seq [9, 10, 12, 13, 15, 17, 17, 16, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 9, 11, 12, 14, 15, 16, 14, 13, 11, 10, 8]) = true := by decide +kernel
theorem seed74 : SeedOK 24 10 8 6 5 (PathAudit.seq [6, 7, 10, 9, 9, 11, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 8, 7, 5]) = true := by decide +kernel
theorem seed75 : SeedOK 34 10 9 5 11 (PathAudit.seq [5, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 10, 13, 12, 12, 9, 11, 11]) = true := by decide +kernel
theorem seed76 : SeedOK 24 10 9 5 6 (PathAudit.seq [5, 7, 9, 10, 8, 9, 11, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 7, 6]) = true := by decide +kernel
theorem seed77 : SeedOK 33 10 9 6 10 (PathAudit.seq [6, 7, 7, 8, 8, 9, 9, 10, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 14, 15, 16, 14, 13, 12, 11, 13, 15, 11, 10]) = true := by decide +kernel
theorem seed78 : SeedOK 23 10 9 5 6 (PathAudit.seq [5, 6, 9, 9, 8, 8, 11, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 7, 6]) = true := by decide +kernel
theorem seed79 : SeedOK 33 10 10 6 10 (PathAudit.seq [6, 6, 7, 12, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 9, 9, 13, 10, 11, 13, 12, 8, 8, 7, 10]) = true := by decide +kernel
theorem seed80 : SeedOK 35 10 10 9 8 (PathAudit.seq [9, 9, 12, 12, 16, 14, 15, 16, 17, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 10, 13, 13, 14, 11, 11, 8, 8]) = true := by decide +kernel
theorem seed81 : SeedOK 37 10 10 8 10 (PathAudit.seq [8, 8, 9, 9, 14, 13, 17, 17, 18, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 12, 14, 15, 16, 16, 12, 13, 11, 11, 10, 10]) = true := by decide +kernel
theorem seed82 : SeedOK 39 10 10 9 10 (PathAudit.seq [9, 9, 12, 12, 15, 15, 19, 18, 18, 17, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 11, 11, 14, 14, 17, 16, 16, 13, 13, 10, 10]) = true := by decide +kernel
theorem seed83 : SeedOK 27 10 10 6 7 (PathAudit.seq [6, 6, 9, 10, 12, 9, 11, 12, 13, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 8, 10, 7, 7]) = true := by decide +kernel
theorem seed84 : SeedOK 34 10 10 8 8 (PathAudit.seq [8, 9, 11, 12, 15, 14, 14, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 10, 12, 13, 13, 11, 10, 8]) = true := by decide +kernel
theorem seed85 : SeedOK 36 10 10 9 8 (PathAudit.seq [9, 10, 12, 13, 16, 15, 15, 17, 17, 16, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 9, 11, 12, 14, 14, 13, 11, 10, 8]) = true := by decide +kernel
theorem seed86 : SeedOK 24 10 10 6 5 (PathAudit.seq [6, 8, 8, 7, 10, 9, 9, 11, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 7, 5]) = true := by decide +kernel
theorem seed87 : SeedOK 22 10 11 5 5 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) = true := by decide +kernel
theorem seed88 : SeedOK 33 10 11 5 11 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11]) = true := by decide +kernel
theorem seed89 : SeedOK 23 10 11 5 6 (PathAudit.seq [5, 7, 8, 6, 7, 9, 9, 8, 11, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6]) = true := by decide +kernel
theorem seed90 : SeedOK 35 10 12 8 9 (PathAudit.seq [8, 8, 11, 11, 15, 14, 14, 13, 17, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 10, 13, 12, 12, 9, 9]) = true := by decide +kernel
theorem seed91 : SeedOK 36 10 12 9 8 (PathAudit.seq [9, 10, 12, 14, 14, 13, 16, 15, 15, 17, 17, 16, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 9, 11, 12, 13, 11, 10, 8]) = true := by decide +kernel
theorem seed92 : SeedOK 24 10 13 6 5 (PathAudit.seq [6, 7, 5, 6, 8, 8, 7, 10, 9, 9, 11, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) = true := by decide +kernel
theorem seed93 : SeedOK 25 10 13 5 7 (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) = true := by decide +kernel
theorem seed94 : SeedOK 39 10 14 9 10 (PathAudit.seq [9, 9, 12, 12, 16, 15, 15, 14, 18, 16, 17, 18, 19, 17, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 11, 11, 14, 13, 13, 10, 10]) = true := by decide +kernel
theorem seed95 : SeedOK 26 10 14 6 6 (PathAudit.seq [6, 7, 8, 8, 9, 5, 7, 11, 10, 9, 11, 12, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6]) = true := by decide +kernel
theorem seed96 : SeedOK 26 10 15 7 5 (PathAudit.seq [7, 8, 8, 9, 5, 6, 6, 7, 11, 10, 9, 11, 12, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) = true := by decide +kernel
theorem seed97 : SeedOK 27 10 15 5 8 (PathAudit.seq [5, 6, 6, 8, 7, 10, 9, 7, 11, 9, 12, 11, 13, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8]) = true := by decide +kernel
theorem seed98 : SeedOK 29 10 16 6 8 (PathAudit.seq [6, 6, 10, 7, 7, 8, 11, 9, 9, 12, 12, 10, 13, 13, 14, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8]) = true := by decide +kernel
theorem seed99 : SeedOK 28 10 16 6 7 (PathAudit.seq [6, 5, 11, 8, 7, 6, 8, 9, 9, 11, 10, 12, 12, 13, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) = true := by decide +kernel
theorem seed100 : SeedOK 28 10 17 8 5 (PathAudit.seq [8, 11, 5, 6, 6, 7, 7, 8, 9, 9, 11, 10, 12, 12, 13, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) = true := by decide +kernel
theorem seed101 : SeedOK 29 10 17 5 9 (PathAudit.seq [5, 6, 6, 7, 12, 8, 7, 9, 8, 10, 11, 11, 13, 12, 14, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9]) = true := by decide +kernel
theorem seed102 : SeedOK 31 10 18 7 8 (PathAudit.seq [7, 8, 6, 6, 13, 9, 9, 7, 10, 10, 11, 12, 12, 13, 14, 14, 15, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8]) = true := by decide +kernel
theorem seed103 : SeedOK 30 10 18 6 8 (PathAudit.seq [6, 5, 7, 7, 8, 12, 9, 9, 10, 6, 11, 11, 12, 13, 13, 14, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8]) = true := by decide +kernel
theorem seed104 : SeedOK 30 10 19 9 5 (PathAudit.seq [9, 6, 5, 7, 6, 8, 12, 9, 7, 10, 8, 11, 11, 12, 13, 13, 14, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) = true := by decide +kernel
theorem seed105 : SeedOK 31 10 19 6 9 (PathAudit.seq [6, 11, 7, 6, 5, 7, 8, 8, 11, 9, 12, 10, 13, 12, 14, 13, 15, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9]) = true := by decide +kernel
theorem seed106 : SeedOK 33 10 20 6 10 (PathAudit.seq [6, 6, 7, 7, 9, 9, 8, 13, 11, 8, 12, 10, 13, 12, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10]) = true := by decide +kernel
theorem seed107 : SeedOK 32 10 20 6 9 (PathAudit.seq [6, 5, 7, 6, 12, 7, 8, 8, 9, 11, 10, 12, 11, 13, 13, 14, 14, 15, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9]) = true := by decide +kernel
theorem seed108 : SeedOK 34 10 21 5 11 (PathAudit.seq [5, 6, 8, 7, 6, 10, 9, 8, 13, 9, 11, 12, 12, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 11]) = true := by decide +kernel
theorem seed109 : SeedOK 33 10 21 5 11 (PathAudit.seq [5, 6, 6, 7, 7, 8, 13, 9, 8, 10, 9, 11, 12, 12, 14, 13, 15, 14, 16, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 11]) = true := by decide +kernel
theorem seed110 : SeedOK 35 10 2 11 6 (PathAudit.seq [11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 16, 16, 17, 14, 14, 15, 15, 12, 12, 13, 13, 10, 10, 9, 9, 8, 8, 7, 7, 6, 6]) = true := by decide +kernel
theorem seed111 : SeedOK 34 10 22 7 9 (PathAudit.seq [7, 13, 8, 5, 6, 6, 9, 7, 10, 8, 11, 11, 12, 12, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9]) = true := by decide +kernel
theorem seed112 : SeedOK 35 10 23 5 12 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 10, 9, 12, 11, 9, 13, 11, 14, 13, 15, 14, 16, 15, 17, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12]) = true := by decide +kernel
theorem seed113 : SeedOK 37 10 2 12 6 (PathAudit.seq [12, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 17, 17, 18, 15, 16, 16, 14, 14, 15, 12, 13, 13, 11, 10, 10, 9, 9, 8, 8, 7, 7, 6, 6]) = true := by decide +kernel
theorem seed114 : SeedOK 36 10 24 6 11 (PathAudit.seq [6, 5, 7, 6, 8, 7, 13, 8, 9, 9, 10, 12, 11, 13, 12, 14, 14, 15, 15, 16, 16, 17, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 11]) = true := by decide +kernel
theorem seed115 : SeedOK 37 10 25 5 13 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 12, 10, 9, 11, 14, 12, 11, 13, 15, 14, 16, 15, 17, 16, 18, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 13]) = true := by decide +kernel
theorem seed116 : SeedOK 63 10 26 8 23 (PathAudit.seq [8, 22, 25, 25, 24, 24, 22, 21, 19, 18, 17, 17, 16, 15, 12, 7, 14, 12, 13, 11, 11, 9, 9, 8, 6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 7, 5, 10, 13, 15, 14, 18, 20, 21, 23, 28, 26, 26, 27, 30, 28, 27, 29, 31, 30, 29, 16, 20, 19, 23]) = true := by decide +kernel
theorem seed117 : SeedOK 38 10 26 6 12 (PathAudit.seq [6, 5, 7, 6, 8, 7, 9, 9, 10, 14, 11, 11, 12, 8, 13, 13, 14, 15, 15, 16, 16, 17, 17, 18, 18, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12]) = true := by decide +kernel
theorem seed118 : SeedOK 39 10 27 5 14 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 11, 12, 10, 11, 13, 13, 12, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 14]) = true := by decide +kernel
theorem seed119 : SeedOK 41 10 2 13 7 (PathAudit.seq [13, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 19, 19, 20, 17, 18, 18, 16, 16, 17, 14, 14, 15, 15, 12, 12, 11, 11, 10, 10, 9, 9, 8, 8, 7, 7]) = true := by decide +kernel
theorem seed120 : SeedOK 43 10 2 8 13 (PathAudit.seq [8, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 8, 10, 9, 11, 10, 12, 20, 21, 19, 20, 18, 19, 17, 18, 16, 17, 14, 16, 13, 15, 12, 14, 11, 13]) = true := by decide +kernel
theorem seed121 : SeedOK 45 10 2 8 14 (PathAudit.seq [8, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 8, 10, 9, 11, 10, 12, 21, 22, 20, 21, 19, 20, 18, 19, 17, 18, 16, 16, 14, 17, 12, 15, 13, 13, 11, 14]) = true := by decide +kernel
theorem seed122 : SeedOK 23 10 11 6 5 (PathAudit.seq [6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]) = true := by decide +kernel
theorem seed123 : SeedOK 36 10 23 5 12 (PathAudit.seq [5, 6, 6, 7, 7, 8, 12, 9, 8, 10, 9, 13, 13, 11, 14, 14, 15, 15, 16, 16, 17, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 11, 12]) = true := by decide +kernel
theorem seed124 : SeedOK 24 10 11 5 6 (PathAudit.seq [5, 8, 8, 7, 7, 10, 9, 9, 11, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6]) = true := by decide +kernel
theorem seed125 : SeedOK 33 10 19 6 10 (PathAudit.seq [6, 7, 7, 8, 9, 9, 14, 10, 11, 11, 8, 12, 13, 13, 15, 14, 16, 15, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 10]) = true := by decide +kernel
theorem seed126 : SeedOK 23 10 9 6 5 (PathAudit.seq [6, 8, 9, 7, 8, 10, 11, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 6, 5]) = true := by decide +kernel
theorem seed127 : SeedOK 34 10 19 5 11 (PathAudit.seq [5, 9, 13, 7, 8, 8, 9, 10, 11, 12, 12, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 11]) = true := by decide +kernel
theorem seed128 : SeedOK 36 10 21 5 12 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 10, 9, 13, 13, 11, 14, 14, 15, 15, 16, 16, 17, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12, 9, 11, 12]) = true := by decide +kernel
theorem seed129 : SeedOK 33 10 17 7 9 (PathAudit.seq [7, 8, 10, 11, 8, 9, 11, 12, 12, 10, 15, 13, 13, 14, 16, 15, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 9]) = true := by decide +kernel
theorem seed130 : SeedOK 35 10 19 7 10 (PathAudit.seq [7, 8, 8, 10, 9, 14, 12, 9, 11, 11, 13, 12, 15, 13, 16, 15, 17, 16, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 10]) = true := by decide +kernel
theorem seed131 : SeedOK 33 10 16 6 10 (PathAudit.seq [6, 6, 7, 7, 8, 8, 9, 10, 11, 9, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 13, 13, 12, 12, 10]) = true := by decide +kernel
theorem seed132 : SeedOK 34 10 17 5 11 (PathAudit.seq [5, 6, 6, 8, 9, 10, 11, 12, 12, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 7, 13, 9, 7, 11]) = true := by decide +kernel
theorem seed133 : SeedOK 36 10 19 5 12 (PathAudit.seq [5, 8, 12, 9, 7, 10, 9, 13, 13, 11, 14, 14, 15, 15, 16, 16, 17, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 8, 7, 11, 12]) = true := by decide +kernel
theorem seed134 : SeedOK 34 10 16 8 8 (PathAudit.seq [8, 10, 10, 9, 12, 11, 11, 13, 13, 12, 15, 14, 14, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 8]) = true := by decide +kernel
theorem seed135 : SeedOK 33 10 15 6 10 (PathAudit.seq [6, 7, 7, 8, 8, 9, 9, 10, 13, 12, 16, 15, 15, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 14, 13, 11, 11, 10]) = true := by decide +kernel
theorem seed136 : SeedOK 35 10 17 8 9 (PathAudit.seq [8, 10, 11, 9, 10, 12, 12, 11, 14, 13, 13, 15, 15, 14, 17, 16, 16, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 9]) = true := by decide +kernel
theorem seed137 : SeedOK 25 10 7 7 5 (PathAudit.seq [7, 11, 12, 10, 11, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 8, 8, 7, 6, 6, 5]) = true := by decide +kernel
theorem seed138 : SeedOK 33 10 14 6 10 (PathAudit.seq [6, 6, 7, 7, 8, 8, 9, 10, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 13, 13, 12, 9, 11, 12, 10]) = true := by decide +kernel
theorem seed139 : SeedOK 35 10 16 8 9 (PathAudit.seq [8, 8, 12, 11, 11, 10, 14, 13, 13, 12, 16, 14, 15, 16, 17, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 9, 9]) = true := by decide +kernel
theorem seed140 : SeedOK 37 10 18 6 12 (PathAudit.seq [6, 7, 16, 17, 18, 16, 15, 14, 14, 12, 13, 9, 9, 11, 10, 5, 7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 8, 11, 13, 17, 15, 12]) = true := by decide +kernel
theorem seed141 : SeedOK 34 10 15 5 11 (PathAudit.seq [5, 8, 9, 10, 11, 12, 12, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 8, 7, 13, 9, 7, 11]) = true := by decide +kernel
theorem seed142 : SeedOK 36 10 17 5 12 (PathAudit.seq [5, 7, 8, 10, 9, 13, 13, 11, 14, 14, 15, 15, 16, 16, 17, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 12, 9, 7, 6, 11, 12]) = true := by decide +kernel
theorem seed143 : SeedOK 38 10 19 5 13 (PathAudit.seq [5, 7, 12, 11, 11, 10, 14, 12, 13, 14, 15, 15, 16, 16, 17, 17, 18, 18, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 9, 9, 8, 8, 6, 7, 13]) = true := by decide +kernel
theorem seed144 : SeedOK 26 10 7 6 6 (PathAudit.seq [6, 8, 9, 12, 12, 11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 8, 10, 10, 9, 7, 6]) = true := by decide +kernel
theorem seed145 : SeedOK 34 10 14 8 8 (PathAudit.seq [8, 9, 12, 11, 11, 13, 13, 12, 15, 14, 14, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 10, 10, 8]) = true := by decide +kernel
theorem seed146 : SeedOK 33 10 13 6 10 (PathAudit.seq [6, 7, 7, 8, 8, 9, 9, 10, 13, 13, 15, 12, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 14, 15, 16, 14, 11, 11, 10]) = true := by decide +kernel
theorem seed147 : SeedOK 35 10 15 7 10 (PathAudit.seq [7, 8, 8, 9, 9, 10, 12, 13, 11, 12, 16, 15, 17, 16, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 13, 14, 15, 11, 10]) = true := by decide +kernel
theorem seed148 : SeedOK 25 10 5 7 5 (PathAudit.seq [7, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 9, 11, 8, 8, 7, 6, 6, 5]) = true := by decide +kernel
theorem seed149 : SeedOK 33 10 12 6 10 (PathAudit.seq [6, 6, 7, 7, 8, 12, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 11, 13, 12, 10, 13, 8, 9, 9, 10]) = true := by decide +kernel
theorem seed150 : SeedOK 35 10 14 8 9 (PathAudit.seq [8, 8, 11, 12, 14, 11, 13, 14, 16, 13, 15, 16, 17, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 10, 12, 9, 9]) = true := by decide +kernel
theorem seed151 : SeedOK 37 10 16 6 12 (PathAudit.seq [6, 7, 16, 16, 15, 14, 14, 12, 13, 9, 9, 11, 10, 5, 7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 8, 11, 13, 17, 17, 18, 15, 12]) = true := by decide +kernel
theorem seed152 : SeedOK 39 10 18 9 10 (PathAudit.seq [9, 9, 13, 12, 12, 11, 15, 13, 14, 15, 16, 14, 18, 16, 17, 18, 19, 17, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 11, 10, 10]) = true := by decide +kernel
theorem seed153 : SeedOK 27 10 6 7 6 (PathAudit.seq [7, 9, 12, 12, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 10, 8, 11, 11, 9, 6, 8, 5, 6]) = true := by decide +kernel
theorem seed154 : SeedOK 34 10 13 5 11 (PathAudit.seq [5, 10, 11, 12, 12, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 13, 9, 9, 8, 8, 11]) = true := by decide +kernel
theorem seed155 : SeedOK 36 10 15 5 12 (PathAudit.seq [5, 6, 9, 13, 13, 11, 14, 14, 15, 15, 16, 16, 17, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 10, 8, 8, 6, 7, 12, 9, 11, 12]) = true := by decide +kernel
theorem seed156 : SeedOK 38 10 17 5 13 (PathAudit.seq [5, 9, 11, 10, 14, 12, 13, 14, 15, 15, 16, 16, 17, 17, 18, 18, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 11, 12, 7, 8, 8, 9, 13]) = true := by decide +kernel
theorem seed157 : SeedOK 26 10 5 6 6 (PathAudit.seq [6, 9, 9, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 8, 11, 12, 12, 10, 7, 7, 5, 6]) = true := by decide +kernel
theorem seed158 : SeedOK 34 10 12 8 8 (PathAudit.seq [8, 9, 11, 13, 13, 12, 15, 14, 14, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 10, 12, 11, 10, 8]) = true := by decide +kernel
theorem seed159 : SeedOK 36 10 14 9 8 (PathAudit.seq [9, 10, 13, 12, 12, 14, 14, 13, 16, 15, 15, 17, 17, 16, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 9, 11, 11, 10, 8]) = true := by decide +kernel
theorem seed160 : SeedOK 26 10 4 7 5 (PathAudit.seq [7, 9, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 8, 11, 12, 12, 10, 8, 9, 5]) = true := by decide +kernel
theorem seed161 : SeedOK 35 10 13 7 10 (PathAudit.seq [7, 8, 8, 9, 9, 10, 15, 13, 16, 15, 17, 16, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 13, 14, 12, 12, 11, 11, 10]) = true := by decide +kernel
theorem seed162 : SeedOK 25 10 3 7 5 (PathAudit.seq [7, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 9, 12, 11, 11, 8, 8, 7, 6, 6, 5]) = true := by decide +kernel
theorem seed163 : SeedOK 37 10 14 6 12 (PathAudit.seq [6, 7, 16, 16, 14, 12, 13, 9, 9, 11, 10, 5, 7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 8, 11, 13, 15, 14, 17, 17, 18, 15, 12]) = true := by decide +kernel
theorem seed164 : SeedOK 39 10 16 9 10 (PathAudit.seq [9, 9, 12, 13, 15, 12, 14, 15, 16, 14, 18, 16, 17, 18, 19, 17, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 11, 11, 13, 10, 10]) = true := by decide +kernel
theorem seed165 : SeedOK 27 10 4 7 6 (PathAudit.seq [7, 9, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 10, 8, 11, 12, 13, 11, 9, 6, 8, 5, 6]) = true := by decide +kernel
theorem seed166 : SeedOK 36 10 13 5 12 (PathAudit.seq [5, 13, 13, 11, 14, 14, 15, 15, 16, 16, 17, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 10, 12, 9, 11, 12]) = true := by decide +kernel
theorem seed167 : SeedOK 38 10 15 5 13 (PathAudit.seq [5, 10, 14, 12, 13, 14, 15, 15, 16, 16, 17, 17, 18, 18, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 12, 11, 11, 9, 9, 8, 8, 13]) = true := by decide +kernel
theorem seed168 : SeedOK 26 10 3 6 6 (PathAudit.seq [6, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 11, 11, 12, 12, 9, 9, 8, 7, 7, 5, 6]) = true := by decide +kernel
theorem seed169 : SeedOK 27 10 3 8 5 (PathAudit.seq [8, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 11, 13, 12, 11, 10, 12, 8, 6, 7, 9, 6, 5]) = true := by decide +kernel
theorem seed170 : SeedOK 41 10 16 6 14 (PathAudit.seq [6, 7, 16, 16, 12, 14, 15, 12, 13, 9, 9, 11, 10, 5, 7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 8, 11, 13, 17, 18, 18, 15, 19, 19, 20, 17, 14]) = true := by decide +kernel
theorem seed171 : SeedOK 29 10 4 8 6 (PathAudit.seq [8, 10, 13, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 12, 14, 13, 12, 9, 11, 8, 9, 7, 7, 6, 6]) = true := by decide +kernel
theorem seed172 : SeedOK 28 10 15 5 8 (PathAudit.seq [5, 6, 8, 11, 6, 7, 9, 9, 11, 10, 12, 12, 13, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 8]) = true := by decide +kernel
theorem seed173 : SeedOK 28 10 3 7 6 (PathAudit.seq [7, 11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 9, 12, 12, 13, 13, 10, 10, 9, 8, 8, 7, 6, 6]) = true := by decide +kernel
theorem seed174 : SeedOK 28 10 2 7 6 (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 13, 13, 12, 12, 11, 8, 10, 11, 9, 7, 8, 5, 6, 6]) = true := by decide +kernel
theorem seed175 : SeedOK 29 10 3 9 5 (PathAudit.seq [9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 13, 13, 14, 11, 11, 12, 12, 9, 8, 8, 7, 7, 6, 6, 5]) = true := by decide +kernel
theorem seed176 : SeedOK 29 10 2 8 6 (PathAudit.seq [8, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 14, 13, 13, 12, 12, 8, 11, 11, 10, 7, 9, 6, 7, 5, 6]) = true := by decide +kernel
theorem seed177 : SeedOK 30 10 3 8 6 (PathAudit.seq [8, 11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 10, 13, 14, 14, 12, 12, 13, 8, 9, 9, 7, 7, 6, 6]) = true := by decide +kernel
theorem seed178 : SeedOK 30 10 2 7 7 (PathAudit.seq [7, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 14, 14, 13, 13, 12, 11, 9, 12, 10, 9, 8, 8, 6, 6, 7]) = true := by decide +kernel
theorem seed179 : SeedOK 31 10 3 9 6 (PathAudit.seq [9, 9, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 11, 14, 15, 13, 14, 12, 10, 10, 13, 11, 8, 8, 7, 7, 6]) = true := by decide +kernel
theorem seed180 : SeedOK 31 10 2 9 6 (PathAudit.seq [9, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 12, 14, 15, 13, 14, 10, 11, 12, 13, 9, 10, 8, 8, 7, 7, 6, 6]) = true := by decide +kernel
theorem seed181 : SeedOK 32 10 3 8 7 (PathAudit.seq [8, 11, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 10, 10, 12, 11, 15, 15, 14, 14, 13, 12, 9, 9, 8, 7, 7]) = true := by decide +kernel
theorem seed182 : SeedOK 32 10 2 7 8 (PathAudit.seq [7, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 7, 10, 15, 15, 14, 14, 13, 13, 11, 12, 10, 11, 9, 9, 6, 8, 8]) = true := by decide +kernel
theorem seed183 : SeedOK 53 10 22 6 20 (PathAudit.seq [6, 7, 16, 22, 18, 14, 19, 17, 17, 18, 12, 15, 14, 12, 13, 9, 9, 11, 10, 5, 7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 8, 11, 13, 15, 16, 21, 20, 22, 21, 23, 23, 24, 24, 25, 25, 26, 19, 20]) = true := by decide +kernel
theorem seed184 : SeedOK 34 10 3 7 9 (PathAudit.seq [7, 11, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 8, 8, 9, 13, 16, 16, 15, 15, 13, 14, 12, 12, 11, 10, 10, 9]) = true := by decide +kernel
theorem seed185 : SeedOK 34 10 2 11 5 (PathAudit.seq [11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 15, 16, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 9, 8, 8, 7, 7, 6, 6, 5]) = true := by decide +kernel
theorem seed186 : SeedOK 38 10 2 7 11 (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 12, 12, 13, 10, 11, 11]) = true := by decide +kernel
theorem seed187 : SeedOK 39 10 2 7 12 (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 13, 12, 14, 10, 11, 11, 12]) = true := by decide +kernel
theorem seed188 : SeedOK 40 10 2 7 12 (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 11, 13, 14, 12, 10, 11, 12]) = true := by decide +kernel
theorem row0_0 (l r : Nat) (h : l=0) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 12 0 0 5 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]) seed1 <;> omega
theorem row0_1 (l r : Nat) (h : l=1) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h22 : r=l+21
    · apply useBlock 34 1 10 6 ((l-1)/2) ((r-22)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 9, 10, 8, 9, 7, 8, 6, 7, 5, 6]) seed2 <;> omega
    by_cases h24 : r=l+23
    · apply useBlock 36 1 10 7 ((l-1)/2) ((r-24)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 10, 9, 11, 7, 8, 8, 9, 5, 6, 6, 7]) seed3 <;> omega
    by_cases h26 : r=l+25
    · apply useBlock 38 1 10 8 ((l-1)/2) ((r-26)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 9, 10, 8, 9, 11, 11, 5, 6, 6, 7, 7, 8]) seed4 <;> omega
    by_cases h28 : r=l+27
    · apply useBlock 40 1 10 9 ((l-1)/2) ((r-28)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 11, 11, 10, 9, 8, 6, 12, 8, 7, 5, 6, 7, 9]) seed5 <;> omega
    by_cases h30 : r=l+29
    · apply useBlock 42 1 10 10 ((l-1)/2) ((r-30)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 11, 12, 9, 11, 8, 9, 7, 8, 6, 7, 5, 6, 12, 10]) seed6 <;> omega
    by_cases h32 : r=l+31
    · apply useBlock 44 1 10 11 ((l-1)/2) ((r-32)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 12, 11, 13, 9, 10, 8, 9, 12, 8, 7, 7, 6, 6, 5, 11]) seed7 <;> omega
    by_cases h34 : r=l+33
    · apply useBlock 46 1 10 12 ((l-1)/2) ((r-34)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 12, 13, 11, 11, 9, 10, 13, 8, 7, 9, 8, 6, 5, 7, 6, 12]) seed8 <;> omega
    by_cases h36 : r=l+35
    · apply useBlock 48 1 10 13 ((l-1)/2) ((r-36)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 23, 23, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 12, 13, 14, 9, 11, 8, 10, 12, 9, 7, 8, 6, 7, 5, 6, 11, 13]) seed9 <;> omega
    by_cases h38 : r=l+37
    · apply useBlock 50 1 10 14 ((l-1)/2) ((r-38)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 24, 24, 23, 23, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 13, 13, 14, 11, 12, 12, 9, 10, 7, 7, 11, 9, 6, 6, 5, 8, 8, 14]) seed10 <;> omega
    by_cases h40 : r=l+39
    · apply useBlock 52 1 10 15 ((l-1)/2) ((r-40)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 25, 25, 24, 24, 23, 23, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 9, 9, 8, 8, 7, 7, 6, 6, 5, 15]) seed11 <;> omega
    by_cases h42 : r=l+41
    · apply useBlock 54 1 10 16 ((l-1)/2) ((r-42)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 25, 26, 26, 24, 24, 25, 22, 23, 23, 21, 21, 22, 19, 20, 20, 18, 18, 19, 16, 17, 17, 15, 14, 14, 13, 13, 12, 12, 11, 11, 9, 10, 8, 9, 7, 8, 6, 7, 5, 6, 15, 16]) seed12 <;> omega
    apply useBlock 34 1 10 6 ((l-1)/2) ((r-22)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 9, 10, 8, 9, 7, 8, 6, 7, 5, 6]) seed2 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h21 : r=l+20
    · apply useBlock 33 1 10 6 ((l-1)/2) ((r-21)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 9, 9, 10, 7, 8, 8, 6, 5, 7, 6]) seed13 <;> omega
    by_cases h23 : r=l+22
    · apply useBlock 35 1 10 7 ((l-1)/2) ((r-23)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 9, 10, 11, 7, 6, 6, 5, 9, 8, 8, 7]) seed14 <;> omega
    by_cases h25 : r=l+24
    · apply useBlock 37 1 10 8 ((l-1)/2) ((r-25)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 10, 11, 9, 9, 8, 7, 7, 6, 6, 5, 11, 8]) seed15 <;> omega
    by_cases h27 : r=l+26
    · apply useBlock 39 1 10 9 ((l-1)/2) ((r-27)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 11, 11, 8, 10, 7, 9, 12, 8, 6, 7, 5, 6, 9]) seed16 <;> omega
    by_cases h29 : r=l+28
    · apply useBlock 41 1 11 9 ((l-1)/2) ((r-29)/2) (PathAudit.seq [11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 19, 20, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 10, 12, 9, 10, 8, 8, 7, 7, 6, 6, 11, 9]) seed17 <;> omega
    by_cases h31 : r=l+30
    · apply useBlock 43 1 10 11 ((l-1)/2) ((r-31)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 12, 12, 9, 11, 8, 10, 13, 9, 7, 8, 6, 7, 5, 6, 11]) seed18 <;> omega
    by_cases h33 : r=l+32
    · apply useBlock 45 1 10 12 ((l-1)/2) ((r-33)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 12, 13, 10, 11, 13, 9, 11, 8, 9, 7, 8, 6, 7, 5, 6, 12]) seed19 <;> omega
    by_cases h35 : r=l+34
    · apply useBlock 47 1 10 13 ((l-1)/2) ((r-35)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 23, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 12, 13, 14, 10, 11, 12, 8, 11, 7, 8, 9, 7, 6, 6, 5, 9, 13]) seed20 <;> omega
    by_cases h37 : r=l+36
    · apply useBlock 49 1 10 14 ((l-1)/2) ((r-37)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 24, 23, 23, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 13, 13, 14, 11, 12, 12, 10, 9, 11, 7, 8, 8, 9, 5, 6, 6, 7, 14]) seed21 <;> omega
    by_cases h39 : r=l+38
    · apply useBlock 51 1 10 15 ((l-1)/2) ((r-39)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 25, 24, 24, 23, 23, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 14, 14, 13, 13, 12, 12, 11, 11, 9, 10, 8, 9, 7, 8, 6, 7, 5, 6, 15]) seed22 <;> omega
    apply useBlock 31 1 10 5 ((l-1)/2) ((r-19)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 9, 9, 8, 8, 7, 7, 6, 6, 5]) seed23 <;> omega
theorem row0_2 (l r : Nat) (h : l=2) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h20 : r=l+18
    · apply useBlock 33 2 6 10 ((l-2)/2) ((r-20)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 15, 16, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 10]) seed24 <;> omega
    by_cases h22 : r=l+20
    · apply useBlock 35 2 6 11 ((l-2)/2) ((r-22)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 16, 17, 15, 16, 14, 15, 13, 14, 12, 12, 10, 13, 8, 10, 9, 11]) seed25 <;> omega
    by_cases h24 : r=l+22
    · apply useBlock 37 2 6 12 ((l-2)/2) ((r-24)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 10, 13, 12, 10, 8, 11, 9, 12]) seed26 <;> omega
    by_cases h26 : r=l+24
    · apply useBlock 39 2 6 13 ((l-2)/2) ((r-26)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 12, 12, 14, 8, 10, 9, 11, 10, 13]) seed27 <;> omega
    by_cases h28 : r=l+26
    · apply useBlock 41 2 6 14 ((l-2)/2) ((r-28)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 19, 20, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 12, 13, 13, 11, 10, 12, 8, 10, 9, 14]) seed28 <;> omega
    apply useBlock 29 2 6 8 ((l-2)/2) ((r-16)/2) (PathAudit.seq [6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 9, 13, 14, 12, 13, 11, 12, 9, 11, 8, 10, 7, 7, 5, 8]) seed29 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h21 : r=l+19
    · apply useBlock 34 2 6 10 ((l-2)/2) ((r-21)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 16, 16, 15, 15, 14, 14, 13, 13, 9, 12, 12, 11, 8, 10, 10]) seed30 <;> omega
    by_cases h23 : r=l+21
    · apply useBlock 36 2 7 10 ((l-2)/2) ((r-23)/2) (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 17, 17, 16, 16, 15, 15, 14, 14, 13, 12, 12, 11, 11, 10]) seed31 <;> omega
    by_cases h25 : r=l+23
    · apply useBlock 38 2 6 12 ((l-2)/2) ((r-25)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 10, 13, 13, 12, 9, 11, 8, 10, 12]) seed32 <;> omega
    by_cases h27 : r=l+25
    · apply useBlock 40 2 6 13 ((l-2)/2) ((r-27)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 13, 12, 14, 10, 12, 9, 11, 8, 10, 13]) seed33 <;> omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed34 <;> omega
theorem row0_3 (l r : Nat) (h : l=3) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h20 : r=l+17
    · apply useBlock 34 3 5 11 ((l-3)/2) ((r-20)/2) (PathAudit.seq [5, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 10, 16, 16, 15, 15, 14, 14, 13, 12, 12, 9, 11, 11]) seed35 <;> omega
    by_cases h22 : r=l+19
    · apply useBlock 36 3 5 12 ((l-3)/2) ((r-22)/2) (PathAudit.seq [5, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 9, 11, 10, 12, 11, 17, 17, 16, 16, 15, 15, 14, 13, 13, 12]) seed36 <;> omega
    apply useBlock 26 3 5 7 ((l-3)/2) ((r-12)/2) (PathAudit.seq [5, 8, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 9, 10, 11, 11, 12, 12, 8, 9, 7, 7]) seed37 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h19 : r=l+16
    · apply useBlock 33 3 5 11 ((l-3)/2) ((r-19)/2) (PathAudit.seq [5, 6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 8, 6, 7, 8, 9, 9, 10, 11]) seed38 <;> omega
    by_cases h21 : r=l+18
    · apply useBlock 35 3 5 12 ((l-3)/2) ((r-21)/2) (PathAudit.seq [5, 6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 11, 11, 10, 9, 9, 8, 7, 6, 8, 12]) seed39 <;> omega
    apply useBlock 25 3 5 7 ((l-3)/2) ((r-11)/2) (PathAudit.seq [5, 7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 9, 9, 11, 12, 10, 11, 8, 8, 6, 7]) seed40 <;> omega
theorem row0_4 (l r : Nat) (h : l=4) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h18 : r=l+14
    · apply useBlock 33 4 7 9 ((l-4)/2) ((r-18)/2) (PathAudit.seq [7, 9, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 12, 14, 15, 15, 16, 12, 13, 11, 11, 10, 10, 8, 9]) seed41 <;> omega
    by_cases h20 : r=l+16
    · apply useBlock 35 4 7 10 ((l-4)/2) ((r-20)/2) (PathAudit.seq [7, 7, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 10, 16, 16, 17, 14, 15, 15, 13, 12, 12, 11, 11, 9, 8, 8, 10]) seed42 <;> omega
    by_cases h22 : r=l+18
    · apply useBlock 37 4 7 11 ((l-4)/2) ((r-22)/2) (PathAudit.seq [7, 7, 16, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 10, 12, 15, 15, 17, 18, 16, 17, 14, 14, 12, 13, 11, 10, 8, 8, 9, 11]) seed43 <;> omega
    by_cases h24 : r=l+20
    · apply useBlock 39 4 8 11 ((l-4)/2) ((r-24)/2) (PathAudit.seq [8, 12, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 8, 10, 9, 15, 14, 18, 18, 19, 16, 17, 17, 13, 13, 14, 11, 12, 10, 11]) seed44 <;> omega
    apply useBlock 27 4 6 7 ((l-4)/2) ((r-12)/2) (PathAudit.seq [6, 8, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 11, 12, 13, 11, 10, 9, 9, 7, 8, 5, 7]) seed45 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h19 : r=l+15
    · apply useBlock 34 4 6 10 ((l-4)/2) ((r-19)/2) (PathAudit.seq [6, 14, 15, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 8, 10, 9, 13, 15, 16, 16, 14, 13, 12, 12, 11, 10]) seed46 <;> omega
    by_cases h21 : r=l+17
    · apply useBlock 36 4 8 9 ((l-4)/2) ((r-21)/2) (PathAudit.seq [8, 11, 15, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 8, 10, 13, 16, 16, 17, 17, 14, 14, 13, 12, 12, 10, 11, 9]) seed47 <;> omega
    apply useBlock 24 4 6 5 ((l-4)/2) ((r-9)/2) (PathAudit.seq [6, 7, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 9, 11, 11, 10, 8, 7, 5]) seed48 <;> omega
theorem row0_5 (l r : Nat) (h : l=5) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h18 : r=l+13
    · apply useBlock 34 5 5 11 ((l-5)/2) ((r-18)/2) (PathAudit.seq [5, 12, 14, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 13, 14, 16, 16, 15, 13, 11, 9, 9, 10, 12, 11]) seed49 <;> omega
    by_cases h20 : r=l+15
    · apply useBlock 36 5 5 12 ((l-5)/2) ((r-20)/2) (PathAudit.seq [5, 13, 15, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 10, 13, 14, 16, 17, 17, 15, 14, 11, 11, 9, 12, 12]) seed50 <;> omega
    apply useBlock 26 5 5 7 ((l-5)/2) ((r-10)/2) (PathAudit.seq [5, 9, 9, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 10, 12, 12, 11, 8, 8, 7]) seed51 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h17 : r=l+12
    · apply useBlock 33 5 7 9 ((l-5)/2) ((r-17)/2) (PathAudit.seq [7, 8, 8, 11, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 10, 13, 13, 15, 16, 14, 15, 12, 12, 10, 11, 9, 9]) seed52 <;> omega
    by_cases h19 : r=l+14
    · apply useBlock 35 5 7 10 ((l-5)/2) ((r-19)/2) (PathAudit.seq [7, 8, 8, 9, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 11, 16, 17, 15, 16, 14, 15, 13, 13, 12, 12, 10, 9, 11, 10]) seed53 <;> omega
    apply useBlock 25 5 5 7 ((l-5)/2) ((r-9)/2) (PathAudit.seq [5, 6, 6, 7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 9, 11, 10, 12, 11, 8, 8, 7]) seed54 <;> omega
theorem row0_6 (l r : Nat) (h : l=6) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h16 : r=l+10
    · apply useBlock 33 6 7 9 ((l-6)/2) ((r-16)/2) (PathAudit.seq [7, 7, 8, 10, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 10, 12, 14, 15, 16, 14, 13, 11, 12, 9, 11, 8, 9]) seed55 <;> omega
    by_cases h18 : r=l+12
    · apply useBlock 35 6 7 10 ((l-6)/2) ((r-18)/2) (PathAudit.seq [7, 7, 14, 14, 16, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 10, 13, 12, 12, 15, 17, 16, 15, 11, 11, 9, 8, 8, 10]) seed56 <;> omega
    by_cases h20 : r=l+14
    · apply useBlock 37 6 7 11 ((l-6)/2) ((r-20)/2) (PathAudit.seq [7, 7, 14, 15, 17, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 10, 12, 11, 15, 16, 18, 17, 16, 12, 13, 14, 10, 8, 8, 9, 11]) seed57 <;> omega
    by_cases h22 : r=l+16
    · apply useBlock 39 6 8 11 ((l-6)/2) ((r-22)/2) (PathAudit.seq [8, 8, 14, 16, 18, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 11, 16, 13, 15, 17, 19, 18, 17, 14, 12, 12, 13, 10, 9, 9, 11]) seed58 <;> omega
    apply useBlock 27 6 6 7 ((l-6)/2) ((r-10)/2) (PathAudit.seq [6, 8, 12, 12, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 11, 11, 10, 9, 9, 7, 8, 5, 7]) seed59 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h17 : r=l+11
    · apply useBlock 34 6 8 8 ((l-6)/2) ((r-17)/2) (PathAudit.seq [8, 9, 11, 12, 14, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 10, 12, 13, 15, 16, 16, 14, 13, 11, 10, 8]) seed60 <;> omega
    by_cases h19 : r=l+13
    · apply useBlock 36 6 8 9 ((l-6)/2) ((r-19)/2) (PathAudit.seq [8, 11, 14, 14, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 8, 10, 13, 13, 16, 17, 17, 15, 12, 12, 10, 11, 9]) seed61 <;> omega
    apply useBlock 24 6 6 5 ((l-6)/2) ((r-7)/2) (PathAudit.seq [6, 7, 9, 11, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 9, 10, 8, 7, 5]) seed62 <;> omega
theorem row0_7 (l r : Nat) (h : l=7) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h16 : r=l+9
    · apply useBlock 34 7 5 11 ((l-7)/2) ((r-16)/2) (PathAudit.seq [5, 12, 14, 16, 16, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 13, 14, 15, 13, 11, 9, 9, 10, 12, 11]) seed63 <;> omega
    apply useBlock 24 7 5 6 ((l-7)/2) ((r-6)/2) (PathAudit.seq [5, 7, 8, 11, 11, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 9, 9, 7, 6]) seed64 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h15 : r=l+8
    · apply useBlock 33 7 6 10 ((l-7)/2) ((r-15)/2) (PathAudit.seq [6, 7, 7, 8, 8, 13, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 11, 12, 14, 14, 15, 15, 16, 11, 13, 9, 9, 10, 10]) seed65 <;> omega
    apply useBlock 23 7 5 6 ((l-7)/2) ((r-5)/2) (PathAudit.seq [5, 6, 8, 10, 11, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 8, 9, 7, 6]) seed66 <;> omega
theorem row0_8 (l r : Nat) (h : l=8) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h14 : r=l+6
    · apply useBlock 33 8 6 10 ((l-8)/2) ((r-14)/2) (PathAudit.seq [6, 6, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 9, 13, 13, 12, 12, 11, 10, 9, 7, 7, 8, 10]) seed67 <;> omega
    by_cases h16 : r=l+8
    · apply useBlock 35 8 9 8 ((l-8)/2) ((r-16)/2) (PathAudit.seq [9, 9, 12, 12, 15, 16, 17, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 10, 13, 13, 16, 14, 14, 11, 11, 8, 8]) seed68 <;> omega
    by_cases h18 : r=l+10
    · apply useBlock 37 8 7 11 ((l-8)/2) ((r-18)/2) (PathAudit.seq [7, 7, 16, 16, 17, 17, 18, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 10, 12, 15, 15, 14, 14, 12, 13, 11, 10, 8, 8, 9, 11]) seed69 <;> omega
    by_cases h20 : r=l+12
    · apply useBlock 39 8 8 11 ((l-8)/2) ((r-20)/2) (PathAudit.seq [8, 8, 15, 17, 18, 18, 19, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 11, 14, 16, 17, 14, 13, 13, 16, 12, 12, 10, 9, 9, 11]) seed70 <;> omega
    apply useBlock 27 8 6 7 ((l-8)/2) ((r-8)/2) (PathAudit.seq [6, 6, 9, 9, 13, 12, 12, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 8, 11, 10, 10, 7, 7]) seed71 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h15 : r=l+7
    · apply useBlock 34 8 8 8 ((l-8)/2) ((r-15)/2) (PathAudit.seq [8, 9, 11, 12, 14, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 10, 12, 13, 15, 14, 13, 11, 10, 8]) seed72 <;> omega
    by_cases h17 : r=l+9
    · apply useBlock 36 8 9 8 ((l-8)/2) ((r-17)/2) (PathAudit.seq [9, 10, 12, 13, 15, 17, 17, 16, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 9, 11, 12, 14, 15, 16, 14, 13, 11, 10, 8]) seed73 <;> omega
    apply useBlock 24 8 6 5 ((l-8)/2) ((r-5)/2) (PathAudit.seq [6, 7, 10, 9, 9, 11, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 8, 7, 5]) seed74 <;> omega
theorem row0_9 (l r : Nat) (h : l=9) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h14 : r=l+5
    · apply useBlock 34 9 5 11 ((l-9)/2) ((r-14)/2) (PathAudit.seq [5, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 10, 13, 12, 12, 9, 11, 11]) seed75 <;> omega
    apply useBlock 24 9 5 6 ((l-9)/2) ((r-4)/2) (PathAudit.seq [5, 7, 9, 10, 8, 9, 11, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 7, 6]) seed76 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h13 : r=l+4
    · apply useBlock 33 9 6 10 ((l-9)/2) ((r-13)/2) (PathAudit.seq [6, 7, 7, 8, 8, 9, 9, 10, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 14, 15, 16, 14, 13, 12, 11, 13, 15, 11, 10]) seed77 <;> omega
    apply useBlock 23 9 5 6 ((l-9)/2) ((r-3)/2) (PathAudit.seq [5, 6, 9, 9, 8, 8, 11, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 7, 6]) seed78 <;> omega
theorem row0_10 (l r : Nat) (h : l=10) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h12 : r=l+2
    · apply useBlock 33 10 6 10 ((l-10)/2) ((r-12)/2) (PathAudit.seq [6, 6, 7, 12, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 9, 9, 13, 10, 11, 13, 12, 8, 8, 7, 10]) seed79 <;> omega
    by_cases h14 : r=l+4
    · apply useBlock 35 10 9 8 ((l-10)/2) ((r-14)/2) (PathAudit.seq [9, 9, 12, 12, 16, 14, 15, 16, 17, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 10, 13, 13, 14, 11, 11, 8, 8]) seed80 <;> omega
    by_cases h16 : r=l+6
    · apply useBlock 37 10 8 10 ((l-10)/2) ((r-16)/2) (PathAudit.seq [8, 8, 9, 9, 14, 13, 17, 17, 18, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 12, 14, 15, 16, 16, 12, 13, 11, 11, 10, 10]) seed81 <;> omega
    by_cases h18 : r=l+8
    · apply useBlock 39 10 9 10 ((l-10)/2) ((r-18)/2) (PathAudit.seq [9, 9, 12, 12, 15, 15, 19, 18, 18, 17, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 11, 11, 14, 14, 17, 16, 16, 13, 13, 10, 10]) seed82 <;> omega
    apply useBlock 27 10 6 7 ((l-10)/2) ((r-6)/2) (PathAudit.seq [6, 6, 9, 10, 12, 9, 11, 12, 13, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 8, 10, 7, 7]) seed83 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h13 : r=l+3
    · apply useBlock 34 10 8 8 ((l-10)/2) ((r-13)/2) (PathAudit.seq [8, 9, 11, 12, 15, 14, 14, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 10, 12, 13, 13, 11, 10, 8]) seed84 <;> omega
    by_cases h15 : r=l+5
    · apply useBlock 36 10 9 8 ((l-10)/2) ((r-15)/2) (PathAudit.seq [9, 10, 12, 13, 16, 15, 15, 17, 17, 16, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 9, 11, 12, 14, 14, 13, 11, 10, 8]) seed85 <;> omega
    apply useBlock 24 10 6 5 ((l-10)/2) ((r-3)/2) (PathAudit.seq [6, 8, 8, 7, 10, 9, 9, 11, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 7, 5]) seed86 <;> omega
theorem row0_11 (l r : Nat) (h : l=11) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 11 5 5 ((l-11)/2) ((r-0)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed87 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h11 : r=l+0
    · apply useBlock 33 11 5 11 ((l-11)/2) ((r-11)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11]) seed88 <;> omega
    apply useBlock 23 11 5 6 ((l-11)/2) ((r-1)/2) (PathAudit.seq [5, 7, 8, 6, 7, 9, 9, 8, 11, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6]) seed89 <;> omega
theorem row0_12 (l r : Nat) (h : l=12) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h12 : r=l+0
    · apply useBlock 35 12 8 9 ((l-12)/2) ((r-12)/2) (PathAudit.seq [8, 8, 11, 11, 15, 14, 14, 13, 17, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 10, 13, 12, 12, 9, 9]) seed90 <;> omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h13 : r=l+1
    · apply useBlock 36 12 9 8 ((l-12)/2) ((r-13)/2) (PathAudit.seq [9, 10, 12, 14, 14, 13, 16, 15, 15, 17, 17, 16, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 9, 11, 12, 13, 11, 10, 8]) seed91 <;> omega
    apply useBlock 12 0 0 5 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]) seed1 <;> omega
theorem row0_13 (l r : Nat) (h : l=13) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 24 13 6 5 ((l-13)/2) ((r-0)/2) (PathAudit.seq [6, 7, 5, 6, 8, 8, 7, 10, 9, 9, 11, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed92 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed93 <;> omega
theorem row0_14 (l r : Nat) (h : l=14) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h14 : r=l+0
    · apply useBlock 39 14 9 10 ((l-14)/2) ((r-14)/2) (PathAudit.seq [9, 9, 12, 12, 16, 15, 15, 14, 18, 16, 17, 18, 19, 17, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 11, 11, 14, 13, 13, 10, 10]) seed94 <;> omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 26 14 6 6 ((l-14)/2) ((r-1)/2) (PathAudit.seq [6, 7, 8, 8, 9, 5, 7, 11, 10, 9, 11, 12, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6]) seed95 <;> omega
theorem row0_15 (l r : Nat) (h : l=15) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 26 15 7 5 ((l-15)/2) ((r-0)/2) (PathAudit.seq [7, 8, 8, 9, 5, 6, 6, 7, 11, 10, 9, 11, 12, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed96 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 27 15 5 8 ((l-15)/2) ((r-1)/2) (PathAudit.seq [5, 6, 6, 8, 7, 10, 9, 7, 11, 9, 12, 11, 13, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8]) seed97 <;> omega
theorem row0_16 (l r : Nat) (h : l=16) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 29 16 6 8 ((l-16)/2) ((r-2)/2) (PathAudit.seq [6, 6, 10, 7, 7, 8, 11, 9, 9, 12, 12, 10, 13, 13, 14, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8]) seed98 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 28 16 6 7 ((l-16)/2) ((r-1)/2) (PathAudit.seq [6, 5, 11, 8, 7, 6, 8, 9, 9, 11, 10, 12, 12, 13, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed99 <;> omega
theorem row0_17 (l r : Nat) (h : l=17) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 28 17 8 5 ((l-17)/2) ((r-0)/2) (PathAudit.seq [8, 11, 5, 6, 6, 7, 7, 8, 9, 9, 11, 10, 12, 12, 13, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed100 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 29 17 5 9 ((l-17)/2) ((r-1)/2) (PathAudit.seq [5, 6, 6, 7, 12, 8, 7, 9, 8, 10, 11, 11, 13, 12, 14, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9]) seed101 <;> omega
theorem row0_18 (l r : Nat) (h : l=18) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 31 18 7 8 ((l-18)/2) ((r-2)/2) (PathAudit.seq [7, 8, 6, 6, 13, 9, 9, 7, 10, 10, 11, 12, 12, 13, 14, 14, 15, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8]) seed102 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 30 18 6 8 ((l-18)/2) ((r-1)/2) (PathAudit.seq [6, 5, 7, 7, 8, 12, 9, 9, 10, 6, 11, 11, 12, 13, 13, 14, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8]) seed103 <;> omega
theorem row0_19 (l r : Nat) (h : l=19) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 30 19 9 5 ((l-19)/2) ((r-0)/2) (PathAudit.seq [9, 6, 5, 7, 6, 8, 12, 9, 7, 10, 8, 11, 11, 12, 13, 13, 14, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed104 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 31 19 6 9 ((l-19)/2) ((r-1)/2) (PathAudit.seq [6, 11, 7, 6, 5, 7, 8, 8, 11, 9, 12, 10, 13, 12, 14, 13, 15, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9]) seed105 <;> omega
theorem row0_20 (l r : Nat) (h : l=20) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 33 20 6 10 ((l-20)/2) ((r-2)/2) (PathAudit.seq [6, 6, 7, 7, 9, 9, 8, 13, 11, 8, 12, 10, 13, 12, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10]) seed106 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 32 20 6 9 ((l-20)/2) ((r-1)/2) (PathAudit.seq [6, 5, 7, 6, 12, 7, 8, 8, 9, 11, 10, 12, 11, 13, 13, 14, 14, 15, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9]) seed107 <;> omega
theorem row0_21 (l r : Nat) (h : l=21) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 34 21 5 11 ((l-21)/2) ((r-2)/2) (PathAudit.seq [5, 6, 8, 7, 6, 10, 9, 8, 13, 9, 11, 12, 12, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 11]) seed108 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 33 21 5 11 ((l-21)/2) ((r-1)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 13, 9, 8, 10, 9, 11, 12, 12, 14, 13, 15, 14, 16, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 11]) seed109 <;> omega
theorem row0_22 (l r : Nat) (h : l=22) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h22 : r=l+0
    · apply useBlock 35 2 11 6 ((l-2)/2) ((r-22)/2) (PathAudit.seq [11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 16, 16, 17, 14, 14, 15, 15, 12, 12, 13, 13, 10, 10, 9, 9, 8, 8, 7, 7, 6, 6]) seed110 <;> omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 34 22 7 9 ((l-22)/2) ((r-1)/2) (PathAudit.seq [7, 13, 8, 5, 6, 6, 9, 7, 10, 8, 11, 11, 12, 12, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9]) seed111 <;> omega
theorem row0_23 (l r : Nat) (h : l=23) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 11 5 5 ((l-11)/2) ((r-0)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed87 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 35 23 5 12 ((l-23)/2) ((r-1)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 10, 9, 12, 11, 9, 13, 11, 14, 13, 15, 14, 16, 15, 17, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12]) seed112 <;> omega
theorem row0_24 (l r : Nat) (h : l=24) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h24 : r=l+0
    · apply useBlock 37 2 12 6 ((l-2)/2) ((r-24)/2) (PathAudit.seq [12, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 17, 17, 18, 15, 16, 16, 14, 14, 15, 12, 13, 13, 11, 10, 10, 9, 9, 8, 8, 7, 7, 6, 6]) seed113 <;> omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 36 24 6 11 ((l-24)/2) ((r-1)/2) (PathAudit.seq [6, 5, 7, 6, 8, 7, 13, 8, 9, 9, 10, 12, 11, 13, 12, 14, 14, 15, 15, 16, 16, 17, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 11]) seed114 <;> omega
theorem row0_25 (l r : Nat) (h : l=25) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 11 5 5 ((l-11)/2) ((r-0)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed87 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 37 25 5 13 ((l-25)/2) ((r-1)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 12, 10, 9, 11, 14, 12, 11, 13, 15, 14, 16, 15, 17, 16, 18, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 13]) seed115 <;> omega
theorem row0_26 (l r : Nat) (h : l=26) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h26 : r=l+0
    · apply useBlock 63 26 8 23 ((l-26)/2) ((r-26)/2) (PathAudit.seq [8, 22, 25, 25, 24, 24, 22, 21, 19, 18, 17, 17, 16, 15, 12, 7, 14, 12, 13, 11, 11, 9, 9, 8, 6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 7, 5, 10, 13, 15, 14, 18, 20, 21, 23, 28, 26, 26, 27, 30, 28, 27, 29, 31, 30, 29, 16, 20, 19, 23]) seed116 <;> omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 38 26 6 12 ((l-26)/2) ((r-1)/2) (PathAudit.seq [6, 5, 7, 6, 8, 7, 9, 9, 10, 14, 11, 11, 12, 8, 13, 13, 14, 15, 15, 16, 16, 17, 17, 18, 18, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12]) seed117 <;> omega
theorem row0_27 (l r : Nat) (h : l=27) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 11 5 5 ((l-11)/2) ((r-0)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed87 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 39 27 5 14 ((l-27)/2) ((r-1)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 11, 12, 10, 11, 13, 13, 12, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 14]) seed118 <;> omega
theorem row0_28 (l r : Nat) (h : l=28) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h28 : r=l+0
    · apply useBlock 41 2 13 7 ((l-2)/2) ((r-28)/2) (PathAudit.seq [13, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 19, 19, 20, 17, 18, 18, 16, 16, 17, 14, 14, 15, 15, 12, 12, 11, 11, 10, 10, 9, 9, 8, 8, 7, 7]) seed119 <;> omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 26 14 6 6 ((l-14)/2) ((r-1)/2) (PathAudit.seq [6, 7, 8, 8, 9, 5, 7, 11, 10, 9, 11, 12, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6]) seed95 <;> omega
theorem row0_29 (l r : Nat) (h : l=29) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 11 5 5 ((l-11)/2) ((r-0)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed87 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed93 <;> omega
theorem row0_30 (l r : Nat) (h : l=30) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h30 : r=l+0
    · apply useBlock 43 2 8 13 ((l-2)/2) ((r-30)/2) (PathAudit.seq [8, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 8, 10, 9, 11, 10, 12, 20, 21, 19, 20, 18, 19, 17, 18, 16, 17, 14, 16, 13, 15, 12, 14, 11, 13]) seed120 <;> omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 26 14 6 6 ((l-14)/2) ((r-1)/2) (PathAudit.seq [6, 7, 8, 8, 9, 5, 7, 11, 10, 9, 11, 12, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6]) seed95 <;> omega
theorem row0_31 (l r : Nat) (h : l=31) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 11 5 5 ((l-11)/2) ((r-0)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed87 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed93 <;> omega
theorem row0_32 (l r : Nat) (h : l=32) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h32 : r=l+0
    · apply useBlock 45 2 8 14 ((l-2)/2) ((r-32)/2) (PathAudit.seq [8, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 8, 10, 9, 11, 10, 12, 21, 22, 20, 21, 19, 20, 18, 19, 17, 18, 16, 16, 14, 17, 12, 15, 13, 13, 11, 14]) seed121 <;> omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 26 14 6 6 ((l-14)/2) ((r-1)/2) (PathAudit.seq [6, 7, 8, 8, 9, 5, 7, 11, 10, 9, 11, 12, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6]) seed95 <;> omega
theorem row0_33 (l r : Nat) (h : l=33) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 11 5 5 ((l-11)/2) ((r-0)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed87 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed93 <;> omega
theorem row0_34 (l r : Nat) (h : l=34) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 29 16 6 8 ((l-16)/2) ((r-2)/2) (PathAudit.seq [6, 6, 10, 7, 7, 8, 11, 9, 9, 12, 12, 10, 13, 13, 14, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8]) seed98 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 26 14 6 6 ((l-14)/2) ((r-1)/2) (PathAudit.seq [6, 7, 8, 8, 9, 5, 7, 11, 10, 9, 11, 12, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6]) seed95 <;> omega
theorem row0_35 (l r : Nat) (h : l=35) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 11 5 5 ((l-11)/2) ((r-0)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed87 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed93 <;> omega
theorem row0_36 (l r : Nat) (h : l=36) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 29 16 6 8 ((l-16)/2) ((r-2)/2) (PathAudit.seq [6, 6, 10, 7, 7, 8, 11, 9, 9, 12, 12, 10, 13, 13, 14, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8]) seed98 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 26 14 6 6 ((l-14)/2) ((r-1)/2) (PathAudit.seq [6, 7, 8, 8, 9, 5, 7, 11, 10, 9, 11, 12, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6]) seed95 <;> omega
theorem row0_37 (l r : Nat) (h : l=37) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 11 5 5 ((l-11)/2) ((r-0)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed87 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed93 <;> omega
theorem row0_38 (l r : Nat) (h : l=38) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 29 16 6 8 ((l-16)/2) ((r-2)/2) (PathAudit.seq [6, 6, 10, 7, 7, 8, 11, 9, 9, 12, 12, 10, 13, 13, 14, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8]) seed98 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 26 14 6 6 ((l-14)/2) ((r-1)/2) (PathAudit.seq [6, 7, 8, 8, 9, 5, 7, 11, 10, 9, 11, 12, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6]) seed95 <;> omega
theorem row0_39 (l r : Nat) (h : l=39) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 11 5 5 ((l-11)/2) ((r-0)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed87 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed93 <;> omega
theorem row0_40 (l r : Nat) (h : 40≤l ∧ l%2=0) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 29 16 6 8 ((l-16)/2) ((r-2)/2) (PathAudit.seq [6, 6, 10, 7, 7, 8, 11, 9, 9, 12, 12, 10, 13, 13, 14, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8]) seed98 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 26 14 6 6 ((l-14)/2) ((r-1)/2) (PathAudit.seq [6, 7, 8, 8, 9, 5, 7, 11, 10, 9, 11, 12, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6]) seed95 <;> omega
theorem row0_41 (l r : Nat) (h : 40≤l ∧ l%2=1) (le : l≤r) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 22 11 5 5 ((l-11)/2) ((r-0)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed87 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed93 <;> omega
theorem row1_0 (l r : Nat) (h : r=0) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 22 11 5 5 ((l-11)/2) ((r-0)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed87 <;> omega
theorem row1_1 (l r : Nat) (h : r=1) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 12 0 0 5 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h21 : l=r+20
    · apply useBlock 33 21 5 11 ((l-21)/2) ((r-1)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 13, 9, 8, 10, 9, 11, 12, 12, 14, 13, 15, 14, 16, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 11]) seed109 <;> omega
    apply useBlock 23 11 6 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]) seed122 <;> omega
theorem row1_2 (l r : Nat) (h : r=2) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h21 : l=r+19
    · apply useBlock 34 21 5 11 ((l-21)/2) ((r-2)/2) (PathAudit.seq [5, 6, 8, 7, 6, 10, 9, 8, 13, 9, 11, 12, 12, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 11]) seed108 <;> omega
    by_cases h23 : l=r+21
    · apply useBlock 36 23 5 12 ((l-23)/2) ((r-2)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 12, 9, 8, 10, 9, 13, 13, 11, 14, 14, 15, 15, 16, 16, 17, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 11, 12]) seed123 <;> omega
    apply useBlock 24 11 5 6 ((l-11)/2) ((r-2)/2) (PathAudit.seq [5, 8, 8, 7, 7, 10, 9, 9, 11, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6]) seed124 <;> omega
theorem row1_3 (l r : Nat) (h : r=3) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 12 0 0 5 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h19 : l=r+16
    · apply useBlock 33 19 6 10 ((l-19)/2) ((r-3)/2) (PathAudit.seq [6, 7, 7, 8, 9, 9, 14, 10, 11, 11, 8, 12, 13, 13, 15, 14, 16, 15, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 10]) seed125 <;> omega
    apply useBlock 23 9 6 5 ((l-9)/2) ((r-3)/2) (PathAudit.seq [6, 8, 9, 7, 8, 10, 11, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 6, 5]) seed126 <;> omega
theorem row1_4 (l r : Nat) (h : r=4) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h19 : l=r+15
    · apply useBlock 34 19 5 11 ((l-19)/2) ((r-4)/2) (PathAudit.seq [5, 9, 13, 7, 8, 8, 9, 10, 11, 12, 12, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 11]) seed127 <;> omega
    by_cases h21 : l=r+17
    · apply useBlock 36 21 5 12 ((l-21)/2) ((r-4)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 10, 9, 13, 13, 11, 14, 14, 15, 15, 16, 16, 17, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12, 9, 11, 12]) seed128 <;> omega
    apply useBlock 24 9 5 6 ((l-9)/2) ((r-4)/2) (PathAudit.seq [5, 7, 9, 10, 8, 9, 11, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 7, 6]) seed76 <;> omega
theorem row1_5 (l r : Nat) (h : r=5) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 12 0 0 5 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h17 : l=r+12
    · apply useBlock 33 17 7 9 ((l-17)/2) ((r-5)/2) (PathAudit.seq [7, 8, 10, 11, 8, 9, 11, 12, 12, 10, 15, 13, 13, 14, 16, 15, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 9]) seed129 <;> omega
    by_cases h19 : l=r+14
    · apply useBlock 35 19 7 10 ((l-19)/2) ((r-5)/2) (PathAudit.seq [7, 8, 8, 10, 9, 14, 12, 9, 11, 11, 13, 12, 15, 13, 16, 15, 17, 16, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 10]) seed130 <;> omega
    apply useBlock 23 7 5 6 ((l-7)/2) ((r-5)/2) (PathAudit.seq [5, 6, 8, 10, 11, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 8, 9, 7, 6]) seed66 <;> omega
theorem row1_6 (l r : Nat) (h : r=6) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h16 : l=r+10
    · apply useBlock 33 16 6 10 ((l-16)/2) ((r-6)/2) (PathAudit.seq [6, 6, 7, 7, 8, 8, 9, 10, 11, 9, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 13, 13, 12, 12, 10]) seed131 <;> omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h17 : l=r+11
    · apply useBlock 34 17 5 11 ((l-17)/2) ((r-6)/2) (PathAudit.seq [5, 6, 6, 8, 9, 10, 11, 12, 12, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 7, 13, 9, 7, 11]) seed132 <;> omega
    by_cases h19 : l=r+13
    · apply useBlock 36 19 5 12 ((l-19)/2) ((r-6)/2) (PathAudit.seq [5, 8, 12, 9, 7, 10, 9, 13, 13, 11, 14, 14, 15, 15, 16, 16, 17, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 8, 7, 11, 12]) seed133 <;> omega
    apply useBlock 24 7 5 6 ((l-7)/2) ((r-6)/2) (PathAudit.seq [5, 7, 8, 11, 11, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 9, 9, 7, 6]) seed64 <;> omega
theorem row1_7 (l r : Nat) (h : r=7) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h16 : l=r+9
    · apply useBlock 34 16 8 8 ((l-16)/2) ((r-7)/2) (PathAudit.seq [8, 10, 10, 9, 12, 11, 11, 13, 13, 12, 15, 14, 14, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 8]) seed134 <;> omega
    apply useBlock 12 0 0 5 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h15 : l=r+8
    · apply useBlock 33 15 6 10 ((l-15)/2) ((r-7)/2) (PathAudit.seq [6, 7, 7, 8, 8, 9, 9, 10, 13, 12, 16, 15, 15, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 14, 13, 11, 11, 10]) seed135 <;> omega
    by_cases h17 : l=r+10
    · apply useBlock 35 17 8 9 ((l-17)/2) ((r-7)/2) (PathAudit.seq [8, 10, 11, 9, 10, 12, 12, 11, 14, 13, 13, 15, 15, 14, 17, 16, 16, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 9]) seed136 <;> omega
    apply useBlock 25 7 7 5 ((l-7)/2) ((r-7)/2) (PathAudit.seq [7, 11, 12, 10, 11, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 8, 8, 7, 6, 6, 5]) seed137 <;> omega
theorem row1_8 (l r : Nat) (h : r=8) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h14 : l=r+6
    · apply useBlock 33 14 6 10 ((l-14)/2) ((r-8)/2) (PathAudit.seq [6, 6, 7, 7, 8, 8, 9, 10, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 13, 13, 12, 9, 11, 12, 10]) seed138 <;> omega
    by_cases h16 : l=r+8
    · apply useBlock 35 16 8 9 ((l-16)/2) ((r-8)/2) (PathAudit.seq [8, 8, 12, 11, 11, 10, 14, 13, 13, 12, 16, 14, 15, 16, 17, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 9, 9]) seed139 <;> omega
    by_cases h18 : l=r+10
    · apply useBlock 37 18 6 12 ((l-18)/2) ((r-8)/2) (PathAudit.seq [6, 7, 16, 17, 18, 16, 15, 14, 14, 12, 13, 9, 9, 11, 10, 5, 7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 8, 11, 13, 17, 15, 12]) seed140 <;> omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h15 : l=r+7
    · apply useBlock 34 15 5 11 ((l-15)/2) ((r-8)/2) (PathAudit.seq [5, 8, 9, 10, 11, 12, 12, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 8, 7, 13, 9, 7, 11]) seed141 <;> omega
    by_cases h17 : l=r+9
    · apply useBlock 36 17 5 12 ((l-17)/2) ((r-8)/2) (PathAudit.seq [5, 7, 8, 10, 9, 13, 13, 11, 14, 14, 15, 15, 16, 16, 17, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 12, 9, 7, 6, 11, 12]) seed142 <;> omega
    by_cases h19 : l=r+11
    · apply useBlock 38 19 5 13 ((l-19)/2) ((r-8)/2) (PathAudit.seq [5, 7, 12, 11, 11, 10, 14, 12, 13, 14, 15, 15, 16, 16, 17, 17, 18, 18, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 9, 9, 8, 8, 6, 7, 13]) seed143 <;> omega
    apply useBlock 26 7 6 6 ((l-7)/2) ((r-8)/2) (PathAudit.seq [6, 8, 9, 12, 12, 11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 8, 10, 10, 9, 7, 6]) seed144 <;> omega
theorem row1_9 (l r : Nat) (h : r=9) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h14 : l=r+5
    · apply useBlock 34 14 8 8 ((l-14)/2) ((r-9)/2) (PathAudit.seq [8, 9, 12, 11, 11, 13, 13, 12, 15, 14, 14, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 10, 10, 8]) seed145 <;> omega
    apply useBlock 24 4 6 5 ((l-4)/2) ((r-9)/2) (PathAudit.seq [6, 7, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 9, 11, 11, 10, 8, 7, 5]) seed48 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h13 : l=r+4
    · apply useBlock 33 13 6 10 ((l-13)/2) ((r-9)/2) (PathAudit.seq [6, 7, 7, 8, 8, 9, 9, 10, 13, 13, 15, 12, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 14, 15, 16, 14, 11, 11, 10]) seed146 <;> omega
    by_cases h15 : l=r+6
    · apply useBlock 35 15 7 10 ((l-15)/2) ((r-9)/2) (PathAudit.seq [7, 8, 8, 9, 9, 10, 12, 13, 11, 12, 16, 15, 17, 16, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 13, 14, 15, 11, 10]) seed147 <;> omega
    apply useBlock 25 5 7 5 ((l-5)/2) ((r-9)/2) (PathAudit.seq [7, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 9, 11, 8, 8, 7, 6, 6, 5]) seed148 <;> omega
theorem row1_10 (l r : Nat) (h : r=10) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h12 : l=r+2
    · apply useBlock 33 12 6 10 ((l-12)/2) ((r-10)/2) (PathAudit.seq [6, 6, 7, 7, 8, 12, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 11, 13, 12, 10, 13, 8, 9, 9, 10]) seed149 <;> omega
    by_cases h14 : l=r+4
    · apply useBlock 35 14 8 9 ((l-14)/2) ((r-10)/2) (PathAudit.seq [8, 8, 11, 12, 14, 11, 13, 14, 16, 13, 15, 16, 17, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 10, 12, 9, 9]) seed150 <;> omega
    by_cases h16 : l=r+6
    · apply useBlock 37 16 6 12 ((l-16)/2) ((r-10)/2) (PathAudit.seq [6, 7, 16, 16, 15, 14, 14, 12, 13, 9, 9, 11, 10, 5, 7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 8, 11, 13, 17, 17, 18, 15, 12]) seed151 <;> omega
    by_cases h18 : l=r+8
    · apply useBlock 39 18 9 10 ((l-18)/2) ((r-10)/2) (PathAudit.seq [9, 9, 13, 12, 12, 11, 15, 13, 14, 15, 16, 14, 18, 16, 17, 18, 19, 17, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 11, 10, 10]) seed152 <;> omega
    apply useBlock 27 6 7 6 ((l-6)/2) ((r-10)/2) (PathAudit.seq [7, 9, 12, 12, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 10, 8, 11, 11, 9, 6, 8, 5, 6]) seed153 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h13 : l=r+3
    · apply useBlock 34 13 5 11 ((l-13)/2) ((r-10)/2) (PathAudit.seq [5, 10, 11, 12, 12, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 13, 9, 9, 8, 8, 11]) seed154 <;> omega
    by_cases h15 : l=r+5
    · apply useBlock 36 15 5 12 ((l-15)/2) ((r-10)/2) (PathAudit.seq [5, 6, 9, 13, 13, 11, 14, 14, 15, 15, 16, 16, 17, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 10, 8, 8, 6, 7, 12, 9, 11, 12]) seed155 <;> omega
    by_cases h17 : l=r+7
    · apply useBlock 38 17 5 13 ((l-17)/2) ((r-10)/2) (PathAudit.seq [5, 9, 11, 10, 14, 12, 13, 14, 15, 15, 16, 16, 17, 17, 18, 18, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 11, 12, 7, 8, 8, 9, 13]) seed156 <;> omega
    apply useBlock 26 5 6 6 ((l-5)/2) ((r-10)/2) (PathAudit.seq [6, 9, 9, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 8, 11, 12, 12, 10, 7, 7, 5, 6]) seed157 <;> omega
theorem row1_11 (l r : Nat) (h : r=11) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h12 : l=r+1
    · apply useBlock 34 12 8 8 ((l-12)/2) ((r-11)/2) (PathAudit.seq [8, 9, 11, 13, 13, 12, 15, 14, 14, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 10, 12, 11, 10, 8]) seed158 <;> omega
    by_cases h14 : l=r+3
    · apply useBlock 36 14 9 8 ((l-14)/2) ((r-11)/2) (PathAudit.seq [9, 10, 13, 12, 12, 14, 14, 13, 16, 15, 15, 17, 17, 16, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 9, 11, 11, 10, 8]) seed159 <;> omega
    apply useBlock 26 4 7 5 ((l-4)/2) ((r-11)/2) (PathAudit.seq [7, 9, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 8, 11, 12, 12, 10, 8, 9, 5]) seed160 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h11 : l=r+0
    · apply useBlock 33 11 5 11 ((l-11)/2) ((r-11)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11]) seed88 <;> omega
    by_cases h13 : l=r+2
    · apply useBlock 35 13 7 10 ((l-13)/2) ((r-11)/2) (PathAudit.seq [7, 8, 8, 9, 9, 10, 15, 13, 16, 15, 17, 16, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 13, 14, 12, 12, 11, 11, 10]) seed161 <;> omega
    apply useBlock 25 3 7 5 ((l-3)/2) ((r-11)/2) (PathAudit.seq [7, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 9, 12, 11, 11, 8, 8, 7, 6, 6, 5]) seed162 <;> omega
theorem row1_12 (l r : Nat) (h : r=12) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h12 : l=r+0
    · apply useBlock 35 12 8 9 ((l-12)/2) ((r-12)/2) (PathAudit.seq [8, 8, 11, 11, 15, 14, 14, 13, 17, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 10, 13, 12, 12, 9, 9]) seed90 <;> omega
    by_cases h14 : l=r+2
    · apply useBlock 37 14 6 12 ((l-14)/2) ((r-12)/2) (PathAudit.seq [6, 7, 16, 16, 14, 12, 13, 9, 9, 11, 10, 5, 7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 8, 11, 13, 15, 14, 17, 17, 18, 15, 12]) seed163 <;> omega
    by_cases h16 : l=r+4
    · apply useBlock 39 16 9 10 ((l-16)/2) ((r-12)/2) (PathAudit.seq [9, 9, 12, 13, 15, 12, 14, 15, 16, 14, 18, 16, 17, 18, 19, 17, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 11, 11, 13, 10, 10]) seed164 <;> omega
    apply useBlock 27 4 7 6 ((l-4)/2) ((r-12)/2) (PathAudit.seq [7, 9, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 10, 8, 11, 12, 13, 11, 9, 6, 8, 5, 6]) seed165 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h13 : l=r+1
    · apply useBlock 36 13 5 12 ((l-13)/2) ((r-12)/2) (PathAudit.seq [5, 13, 13, 11, 14, 14, 15, 15, 16, 16, 17, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 10, 12, 9, 11, 12]) seed166 <;> omega
    by_cases h15 : l=r+3
    · apply useBlock 38 15 5 13 ((l-15)/2) ((r-12)/2) (PathAudit.seq [5, 10, 14, 12, 13, 14, 15, 15, 16, 16, 17, 17, 18, 18, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 12, 11, 11, 9, 9, 8, 8, 13]) seed167 <;> omega
    apply useBlock 26 3 6 6 ((l-3)/2) ((r-12)/2) (PathAudit.seq [6, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 11, 11, 12, 12, 9, 9, 8, 7, 7, 5, 6]) seed168 <;> omega
theorem row1_13 (l r : Nat) (h : r=13) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed34 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h13 : l=r+0
    · apply useBlock 25 13 5 7 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed93 <;> omega
    apply useBlock 27 3 8 5 ((l-3)/2) ((r-13)/2) (PathAudit.seq [8, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 11, 13, 12, 11, 10, 12, 8, 6, 7, 9, 6, 5]) seed169 <;> omega
theorem row1_14 (l r : Nat) (h : r=14) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h14 : l=r+0
    · apply useBlock 39 14 9 10 ((l-14)/2) ((r-14)/2) (PathAudit.seq [9, 9, 12, 12, 16, 15, 15, 14, 18, 16, 17, 18, 19, 17, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 11, 11, 14, 13, 13, 10, 10]) seed94 <;> omega
    by_cases h16 : l=r+2
    · apply useBlock 41 16 6 14 ((l-16)/2) ((r-14)/2) (PathAudit.seq [6, 7, 16, 16, 12, 14, 15, 12, 13, 9, 9, 11, 10, 5, 7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 8, 11, 13, 17, 18, 18, 15, 19, 19, 20, 17, 14]) seed170 <;> omega
    apply useBlock 29 4 8 6 ((l-4)/2) ((r-14)/2) (PathAudit.seq [8, 10, 13, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 12, 14, 13, 12, 9, 11, 8, 9, 7, 7, 6, 6]) seed171 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h15 : l=r+1
    · apply useBlock 28 15 5 8 ((l-15)/2) ((r-2)/2) (PathAudit.seq [5, 6, 8, 11, 6, 7, 9, 9, 11, 10, 12, 12, 13, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 8]) seed172 <;> omega
    apply useBlock 28 3 7 6 ((l-3)/2) ((r-14)/2) (PathAudit.seq [7, 11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 9, 12, 12, 13, 13, 10, 10, 9, 8, 8, 7, 6, 6]) seed173 <;> omega
theorem row1_15 (l r : Nat) (h : r=15) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 28 2 7 6 ((l-2)/2) ((r-15)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 13, 13, 12, 12, 11, 8, 10, 11, 9, 7, 8, 5, 6, 6]) seed174 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 29 3 9 5 ((l-3)/2) ((r-15)/2) (PathAudit.seq [9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 13, 13, 14, 11, 11, 12, 12, 9, 8, 8, 7, 7, 6, 6, 5]) seed175 <;> omega
theorem row1_16 (l r : Nat) (h : r=16) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 29 2 8 6 ((l-2)/2) ((r-16)/2) (PathAudit.seq [8, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 14, 13, 13, 12, 12, 8, 11, 11, 10, 7, 9, 6, 7, 5, 6]) seed176 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 30 3 8 6 ((l-3)/2) ((r-16)/2) (PathAudit.seq [8, 11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 10, 13, 14, 14, 12, 12, 13, 8, 9, 9, 7, 7, 6, 6]) seed177 <;> omega
theorem row1_17 (l r : Nat) (h : r=17) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 30 2 7 7 ((l-2)/2) ((r-17)/2) (PathAudit.seq [7, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 14, 14, 13, 13, 12, 11, 9, 12, 10, 9, 8, 8, 6, 6, 7]) seed178 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 31 3 9 6 ((l-3)/2) ((r-17)/2) (PathAudit.seq [9, 9, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 11, 14, 15, 13, 14, 12, 10, 10, 13, 11, 8, 8, 7, 7, 6]) seed179 <;> omega
theorem row1_18 (l r : Nat) (h : r=18) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 31 2 9 6 ((l-2)/2) ((r-18)/2) (PathAudit.seq [9, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 12, 14, 15, 13, 14, 10, 11, 12, 13, 9, 10, 8, 8, 7, 7, 6, 6]) seed180 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 32 3 8 7 ((l-3)/2) ((r-18)/2) (PathAudit.seq [8, 11, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 10, 10, 12, 11, 15, 15, 14, 14, 13, 12, 9, 9, 8, 7, 7]) seed181 <;> omega
theorem row1_19 (l r : Nat) (h : r=19) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 32 2 7 8 ((l-2)/2) ((r-19)/2) (PathAudit.seq [7, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 7, 10, 15, 15, 14, 14, 13, 13, 11, 12, 10, 11, 9, 9, 6, 8, 8]) seed182 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 31 1 10 5 ((l-1)/2) ((r-19)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 9, 9, 8, 8, 7, 7, 6, 6, 5]) seed23 <;> omega
theorem row1_20 (l r : Nat) (h : r=20) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h20 : l=r+0
    · apply useBlock 33 20 6 10 ((l-20)/2) ((r-2)/2) (PathAudit.seq [6, 6, 7, 7, 9, 9, 8, 13, 11, 8, 12, 10, 13, 12, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10]) seed106 <;> omega
    by_cases h22 : l=r+2
    · apply useBlock 53 22 6 20 ((l-22)/2) ((r-20)/2) (PathAudit.seq [6, 7, 16, 22, 18, 14, 19, 17, 17, 18, 12, 15, 14, 12, 13, 9, 9, 11, 10, 5, 7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 8, 11, 13, 15, 16, 21, 20, 22, 21, 23, 23, 24, 24, 25, 25, 26, 19, 20]) seed183 <;> omega
    apply useBlock 33 2 6 10 ((l-2)/2) ((r-20)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 15, 16, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 10]) seed24 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h21 : l=r+1
    · apply useBlock 34 21 5 11 ((l-21)/2) ((r-2)/2) (PathAudit.seq [5, 6, 8, 7, 6, 10, 9, 8, 13, 9, 11, 12, 12, 13, 14, 14, 15, 15, 16, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 11]) seed108 <;> omega
    apply useBlock 34 3 7 9 ((l-3)/2) ((r-20)/2) (PathAudit.seq [7, 11, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 8, 8, 9, 13, 16, 16, 15, 15, 13, 14, 12, 12, 11, 10, 10, 9]) seed184 <;> omega
theorem row1_21 (l r : Nat) (h : r=21) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 34 2 11 5 ((l-2)/2) ((r-21)/2) (PathAudit.seq [11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 15, 16, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 9, 8, 8, 7, 7, 6, 6, 5]) seed185 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 33 1 10 6 ((l-1)/2) ((r-21)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 9, 9, 10, 7, 8, 8, 6, 5, 7, 6]) seed13 <;> omega
theorem row1_22 (l r : Nat) (h : r=22) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 35 2 11 6 ((l-2)/2) ((r-22)/2) (PathAudit.seq [11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 16, 16, 17, 14, 14, 15, 15, 12, 12, 13, 13, 10, 10, 9, 9, 8, 8, 7, 7, 6, 6]) seed110 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 34 1 10 6 ((l-1)/2) ((r-22)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 9, 10, 8, 9, 7, 8, 6, 7, 5, 6]) seed2 <;> omega
theorem row1_23 (l r : Nat) (h : r=23) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 36 2 7 10 ((l-2)/2) ((r-23)/2) (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 17, 17, 16, 16, 15, 15, 14, 14, 13, 12, 12, 11, 11, 10]) seed31 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 35 1 10 7 ((l-1)/2) ((r-23)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 9, 10, 11, 7, 6, 6, 5, 9, 8, 8, 7]) seed14 <;> omega
theorem row1_24 (l r : Nat) (h : r=24) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 37 2 12 6 ((l-2)/2) ((r-24)/2) (PathAudit.seq [12, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 17, 17, 18, 15, 16, 16, 14, 14, 15, 12, 13, 13, 11, 10, 10, 9, 9, 8, 8, 7, 7, 6, 6]) seed113 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 36 1 10 7 ((l-1)/2) ((r-24)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 10, 9, 11, 7, 8, 8, 9, 5, 6, 6, 7]) seed3 <;> omega
theorem row1_25 (l r : Nat) (h : r=25) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 38 2 7 11 ((l-2)/2) ((r-25)/2) (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 12, 12, 13, 10, 11, 11]) seed186 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 37 1 10 8 ((l-1)/2) ((r-25)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 10, 11, 9, 9, 8, 7, 7, 6, 6, 5, 11, 8]) seed15 <;> omega
theorem row1_26 (l r : Nat) (h : r=26) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h26 : l=r+0
    · apply useBlock 63 26 8 23 ((l-26)/2) ((r-26)/2) (PathAudit.seq [8, 22, 25, 25, 24, 24, 22, 21, 19, 18, 17, 17, 16, 15, 12, 7, 14, 12, 13, 11, 11, 9, 9, 8, 6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 7, 5, 10, 13, 15, 14, 18, 20, 21, 23, 28, 26, 26, 27, 30, 28, 27, 29, 31, 30, 29, 16, 20, 19, 23]) seed116 <;> omega
    apply useBlock 39 2 7 12 ((l-2)/2) ((r-26)/2) (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 13, 12, 14, 10, 11, 11, 12]) seed187 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 38 1 10 8 ((l-1)/2) ((r-26)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 9, 10, 8, 9, 11, 11, 5, 6, 6, 7, 7, 8]) seed4 <;> omega
theorem row1_27 (l r : Nat) (h : r=27) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 40 2 7 12 ((l-2)/2) ((r-27)/2) (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 11, 13, 14, 12, 10, 11, 12]) seed188 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 39 1 10 9 ((l-1)/2) ((r-27)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 11, 11, 8, 10, 7, 9, 12, 8, 6, 7, 5, 6, 9]) seed16 <;> omega
theorem row1_28 (l r : Nat) (h : r=28) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 41 2 13 7 ((l-2)/2) ((r-28)/2) (PathAudit.seq [13, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 19, 19, 20, 17, 18, 18, 16, 16, 17, 14, 14, 15, 15, 12, 12, 11, 11, 10, 10, 9, 9, 8, 8, 7, 7]) seed119 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 40 1 10 9 ((l-1)/2) ((r-28)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 11, 11, 10, 9, 8, 6, 12, 8, 7, 5, 6, 7, 9]) seed5 <;> omega
theorem row1_29 (l r : Nat) (h : r=29) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed34 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 41 1 11 9 ((l-1)/2) ((r-29)/2) (PathAudit.seq [11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 19, 20, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 10, 12, 9, 10, 8, 8, 7, 7, 6, 6, 11, 9]) seed17 <;> omega
theorem row1_30 (l r : Nat) (h : r=30) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 43 2 8 13 ((l-2)/2) ((r-30)/2) (PathAudit.seq [8, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 8, 10, 9, 11, 10, 12, 20, 21, 19, 20, 18, 19, 17, 18, 16, 17, 14, 16, 13, 15, 12, 14, 11, 13]) seed120 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 42 1 10 10 ((l-1)/2) ((r-30)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 11, 12, 9, 11, 8, 9, 7, 8, 6, 7, 5, 6, 12, 10]) seed6 <;> omega
theorem row1_31 (l r : Nat) (h : r=31) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed34 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 43 1 10 11 ((l-1)/2) ((r-31)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 12, 12, 9, 11, 8, 10, 13, 9, 7, 8, 6, 7, 5, 6, 11]) seed18 <;> omega
theorem row1_32 (l r : Nat) (h : r=32) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 45 2 8 14 ((l-2)/2) ((r-32)/2) (PathAudit.seq [8, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 8, 10, 9, 11, 10, 12, 21, 22, 20, 21, 19, 20, 18, 19, 17, 18, 16, 16, 14, 17, 12, 15, 13, 13, 11, 14]) seed121 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 44 1 10 11 ((l-1)/2) ((r-32)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 12, 11, 13, 9, 10, 8, 9, 12, 8, 7, 7, 6, 6, 5, 11]) seed7 <;> omega
theorem row1_33 (l r : Nat) (h : r=33) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed34 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 45 1 10 12 ((l-1)/2) ((r-33)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 12, 13, 10, 11, 13, 9, 11, 8, 9, 7, 8, 6, 7, 5, 6, 12]) seed19 <;> omega
theorem row1_34 (l r : Nat) (h : r=34) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 29 2 8 6 ((l-2)/2) ((r-16)/2) (PathAudit.seq [8, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 14, 13, 13, 12, 12, 8, 11, 11, 10, 7, 9, 6, 7, 5, 6]) seed176 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 30 3 8 6 ((l-3)/2) ((r-16)/2) (PathAudit.seq [8, 11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 10, 13, 14, 14, 12, 12, 13, 8, 9, 9, 7, 7, 6, 6]) seed177 <;> omega
theorem row1_35 (l r : Nat) (h : r=35) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed34 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 29 3 9 5 ((l-3)/2) ((r-15)/2) (PathAudit.seq [9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 13, 13, 14, 11, 11, 12, 12, 9, 8, 8, 7, 7, 6, 6, 5]) seed175 <;> omega
theorem row1_36 (l r : Nat) (h : r=36) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 29 2 8 6 ((l-2)/2) ((r-16)/2) (PathAudit.seq [8, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 14, 13, 13, 12, 12, 8, 11, 11, 10, 7, 9, 6, 7, 5, 6]) seed176 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 30 3 8 6 ((l-3)/2) ((r-16)/2) (PathAudit.seq [8, 11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 10, 13, 14, 14, 12, 12, 13, 8, 9, 9, 7, 7, 6, 6]) seed177 <;> omega
theorem row1_37 (l r : Nat) (h : r=37) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed34 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 29 3 9 5 ((l-3)/2) ((r-15)/2) (PathAudit.seq [9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 13, 13, 14, 11, 11, 12, 12, 9, 8, 8, 7, 7, 6, 6, 5]) seed175 <;> omega
theorem row1_38 (l r : Nat) (h : r=38) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 29 2 8 6 ((l-2)/2) ((r-16)/2) (PathAudit.seq [8, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 14, 13, 13, 12, 12, 8, 11, 11, 10, 7, 9, 6, 7, 5, 6]) seed176 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 30 3 8 6 ((l-3)/2) ((r-16)/2) (PathAudit.seq [8, 11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 10, 13, 14, 14, 12, 12, 13, 8, 9, 9, 7, 7, 6, 6]) seed177 <;> omega
theorem row1_39 (l r : Nat) (h : r=39) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed34 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 29 3 9 5 ((l-3)/2) ((r-15)/2) (PathAudit.seq [9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 13, 13, 14, 11, 11, 12, 12, 9, 8, 8, 7, 7, 6, 6, 5]) seed175 <;> omega
theorem row1_40 (l r : Nat) (h : 40≤r ∧ r%2=0) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 29 2 8 6 ((l-2)/2) ((r-16)/2) (PathAudit.seq [8, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 14, 13, 13, 12, 12, 8, 11, 11, 10, 7, 9, 6, 7, 5, 6]) seed176 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 30 3 8 6 ((l-3)/2) ((r-16)/2) (PathAudit.seq [8, 11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 10, 13, 14, 14, 12, 12, 13, 8, 9, 9, 7, 7, 6, 6]) seed177 <;> omega
theorem row1_41 (l r : Nat) (h : 40≤r ∧ r%2=1) (le : r≤l) (lo : 22≤l+r) : Fits (l+r+11) 10 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed34 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 29 3 9 5 ((l-3)/2) ((r-15)/2) (PathAudit.seq [9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 13, 13, 14, 11, 11, 12, 12, 9, 8, 8, 7, 7, 6, 6, 5]) seed175 <;> omega
theorem large (n : Nat) (hn : 33≤n) : AllAt n 10 true := by
  intro l hl
  let r := n-l-11
  have e : n=l+r+11 := by unfold r; omega
  rw [e]
  by_cases le : l≤r
  · have low : 22≤l+r := by omega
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
  · have low : 22≤l+r := by omega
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
theorem alphaYes11 : AllAt 11 10 true := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply useBlock 11 0 0 5 0 0 (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5])
    · decide +kernel
    all_goals omega
  omega
theorem alphaYes31 : AllAt 31 10 true := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply useBlock 31 0 0 15 0 0 (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 14, 14, 15])
    · decide +kernel
    all_goals omega
  by_cases h1 : p=1
  · subst p
    apply useBlock 31 1 10 5 0 0 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 9, 9, 8, 8, 7, 7, 6, 6, 5])
    · decide +kernel
    all_goals omega
  by_cases h2 : p=2
  · subst p
    apply useBlock 31 2 9 6 0 0 (PathAudit.seq [9, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 12, 14, 15, 13, 14, 10, 11, 12, 13, 9, 10, 8, 8, 7, 7, 6, 6])
    · decide +kernel
    all_goals omega
  by_cases h3 : p=3
  · subst p
    apply useBlock 31 3 6 9 0 0 (PathAudit.seq [6, 7, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 8, 10, 15, 14, 14, 13, 13, 11, 10, 12, 11, 9, 7, 8, 9])
    · decide +kernel
    all_goals omega
  by_cases h4 : p=4
  · subst p
    apply useBlock 31 4 7 8 0 0 (PathAudit.seq [7, 9, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 7, 12, 13, 15, 14, 13, 11, 11, 10, 10, 8, 9, 6, 8])
    · decide +kernel
    all_goals omega
  by_cases h5 : p=5
  · subst p
    apply useBlock 31 5 6 9 0 0 (PathAudit.seq [6, 7, 7, 8, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 10, 14, 15, 13, 14, 12, 13, 10, 11, 11, 8, 9, 9])
    · decide +kernel
    all_goals omega
  by_cases h6 : p=6
  · subst p
    apply useBlock 31 6 7 8 0 0 (PathAudit.seq [7, 7, 10, 10, 13, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 9, 12, 12, 15, 14, 14, 11, 11, 8, 8])
    · decide +kernel
    all_goals omega
  by_cases h7 : p=7
  · subst p
    apply useBlock 31 7 8 7 0 0 (PathAudit.seq [8, 9, 11, 12, 15, 14, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 9, 10, 12, 13, 13, 11, 10, 8, 7])
    · decide +kernel
    all_goals omega
  by_cases h8 : p=8
  · subst p
    apply useBlock 31 8 6 9 0 0 (PathAudit.seq [6, 6, 11, 13, 14, 14, 15, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 12, 13, 10, 12, 9, 10, 8, 7, 7, 9])
    · decide +kernel
    all_goals omega
  by_cases h9 : p=9
  · subst p
    apply useBlock 31 9 8 7 0 0 (PathAudit.seq [8, 9, 11, 13, 13, 12, 15, 14, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 9, 10, 12, 11, 10, 8, 7])
    · decide +kernel
    all_goals omega
  by_cases h10 : p=10
  · subst p
    apply useBlock 31 10 7 8 0 0 (PathAudit.seq [7, 7, 10, 10, 14, 12, 13, 14, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 9, 12, 11, 11, 8, 8])
    · decide +kernel
    all_goals omega
  by_cases h11 : p=11
  · subst p
    apply useBlock 31 11 7 8 0 0 (PathAudit.seq [7, 8, 10, 12, 13, 11, 12, 14, 15, 13, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 9, 10, 11, 9, 8])
    · decide +kernel
    all_goals omega
  by_cases h12 : p=12
  · subst p
    apply useBlock 31 12 7 8 0 0 (PathAudit.seq [7, 7, 10, 11, 12, 10, 14, 12, 13, 14, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 9, 11, 8, 8])
    · decide +kernel
    all_goals omega
  by_cases h13 : p=13
  · subst p
    apply useBlock 31 13 7 8 0 0 (PathAudit.seq [7, 8, 11, 11, 10, 10, 13, 13, 12, 12, 15, 14, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 9, 9, 8])
    · decide +kernel
    all_goals omega
  by_cases h14 : p=14
  · subst p
    apply useBlock 31 14 7 8 0 0 (PathAudit.seq [7, 7, 11, 9, 10, 11, 12, 10, 14, 12, 13, 14, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 8, 8])
    · decide +kernel
    all_goals omega
  by_cases h15 : p=15
  · subst p
    apply useBlock 31 15 6 9 0 0 (PathAudit.seq [6, 7, 7, 8, 8, 10, 10, 9, 13, 11, 14, 13, 15, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 11, 12, 9])
    · decide +kernel
    all_goals omega
  by_cases h16 : p=16
  · subst p
    apply useBlock 31 16 7 8 0 0 (PathAudit.seq [7, 8, 9, 7, 11, 9, 10, 11, 12, 10, 14, 12, 13, 14, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8])
    · decide +kernel
    all_goals omega
  by_cases h17 : p=17
  · subst p
    apply useBlock 31 17 6 9 0 0 (PathAudit.seq [6, 7, 7, 12, 10, 8, 8, 9, 11, 10, 13, 11, 14, 13, 15, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 9])
    · decide +kernel
    all_goals omega
  by_cases h18 : p=18
  · subst p
    apply useBlock 31 18 7 8 0 0 (PathAudit.seq [7, 8, 6, 6, 13, 9, 9, 7, 10, 10, 11, 12, 12, 13, 14, 14, 15, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8])
    · decide +kernel
    all_goals omega
  by_cases h19 : p=19
  · subst p
    apply useBlock 31 19 6 9 0 0 (PathAudit.seq [6, 11, 7, 6, 5, 7, 8, 8, 11, 9, 12, 10, 13, 12, 14, 13, 15, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9])
    · decide +kernel
    all_goals omega
  by_cases h20 : p=20
  · subst p
    apply useBlock 31 20 10 5 0 0 (PathAudit.seq [10, 12, 6, 5, 7, 6, 8, 7, 9, 8, 11, 9, 12, 11, 13, 13, 14, 14, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5])
    · decide +kernel
    all_goals omega
  omega
theorem alpha (n : Nat) (hn : 11≤n) : AllAt n 10 true ↔ n=11 ∨ n=31 ∨ 33≤n := by
  constructor
  · intro H
    by_cases h : n=11
    · exact Or.inl h
    have e := secondEdge (s:=10) (by decide) (by omega : 1+10<n) (H 1 (by omega))
    have lower := e.1
    have evenBound := e.2
    omega
  · intro h
    by_cases e11 : n=11
    · subst n; exact alphaYes11
    by_cases e31 : n=31
    · subst n; exact alphaYes31
    exact large n (by omega)
theorem ordinaryYes11 : AllAt 11 10 false := by
  intro p hp
  exact weaken (alphaYes11 p hp)
theorem oNo12 : ¬AllAt 12 10 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (8, 7), (9, 8), (10, 9), (11, 10), (0, 1)] <;> decide +kernel
theorem oNo13 : ¬AllAt 13 10 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (8, 7), (9, 8), (10, 9), (11, 10), (0, 1), (12, 11)] <;> decide +kernel
theorem oNo14 : ¬AllAt 14 10 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (8, 7), (9, 8), (10, 9), (11, 10), (0, 1), (12, 11), (13, 12)] <;> decide +kernel
theorem oNo15 : ¬AllAt 15 10 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (8, 7), (9, 8), (10, 9), (11, 10), (0, 1), (12, 11), (13, 12), (14, 13)] <;> decide +kernel
theorem oNo16 : ¬AllAt 16 10 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (8, 7), (9, 8), (10, 9), (11, 10), (0, 1), (12, 11), (13, 12), (14, 13), (15, 14)] <;> decide +kernel
theorem ordinaryYes17 : AllAt 17 10 false := by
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
    apply plain (PathAudit.seq [10, 9, 7, 11, 6, 0, 16, 1, 15, 2, 14, 3, 13, 4, 12, 5, 8])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [9, 8, 10, 7, 11, 6, 0, 16, 1, 15, 2, 14, 3, 13, 4, 12, 5])
    decide +kernel
  omega
theorem ordinaryYes18 : AllAt 18 10 false := by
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
    apply plain (PathAudit.seq [10, 6, 12, 7, 0, 17, 1, 16, 2, 15, 3, 14, 4, 13, 5, 8, 9, 11])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [10, 12, 6, 11, 7, 0, 17, 1, 16, 2, 15, 3, 14, 4, 13, 5, 8, 9])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [9, 10, 12, 6, 11, 7, 0, 17, 1, 16, 2, 15, 3, 14, 4, 13, 5, 8])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [8, 12, 6, 11, 9, 10, 7, 0, 17, 1, 16, 2, 15, 3, 14, 4, 13, 5])
    decide +kernel
  omega
theorem ordinaryYes19 : AllAt 19 10 false := by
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
    apply plain (PathAudit.seq [9, 12, 6, 13, 8, 0, 18, 1, 17, 2, 16, 3, 15, 4, 14, 5, 7, 11, 10])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [10, 9, 12, 6, 13, 8, 0, 18, 1, 17, 2, 16, 3, 15, 4, 14, 5, 7, 11])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [12, 11, 6, 13, 7, 10, 8, 0, 18, 1, 17, 2, 16, 3, 15, 4, 14, 5, 9])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [10, 13, 6, 12, 7, 11, 9, 8, 0, 18, 1, 17, 2, 16, 3, 15, 4, 14, 5])
    decide +kernel
  omega
theorem ordinaryYes20 : AllAt 20 10 false := by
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
    apply plain (PathAudit.seq [10, 11, 8, 13, 9, 0, 19, 1, 18, 2, 17, 3, 16, 4, 15, 5, 7, 14, 6, 12])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [7, 14, 6, 12, 13, 9, 0, 19, 1, 18, 2, 17, 3, 16, 4, 15, 5, 10, 8, 11])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [10, 11, 8, 14, 6, 13, 9, 0, 19, 1, 18, 2, 17, 3, 16, 4, 15, 5, 7, 12])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [12, 7, 13, 6, 14, 10, 11, 9, 0, 19, 1, 18, 2, 17, 3, 16, 4, 15, 5, 8])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [11, 10, 12, 8, 13, 7, 14, 6, 9, 0, 19, 1, 18, 2, 17, 3, 16, 4, 15, 5])
    decide +kernel
  omega
theorem ordinaryYes21 : AllAt 21 10 false := by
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
    apply plain (PathAudit.seq [13, 7, 14, 6, 15, 10, 0, 20, 1, 19, 2, 18, 3, 17, 4, 16, 5, 8, 12, 11, 9])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [13, 6, 15, 7, 11, 12, 10, 0, 20, 1, 19, 2, 18, 3, 17, 4, 16, 5, 8, 14, 9])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [9, 15, 6, 14, 7, 11, 12, 10, 0, 20, 1, 19, 2, 18, 3, 17, 4, 16, 5, 8, 13])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [12, 6, 15, 7, 14, 9, 13, 11, 10, 0, 20, 1, 19, 2, 18, 3, 17, 4, 16, 5, 8])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [9, 12, 11, 13, 8, 14, 7, 15, 6, 10, 0, 20, 1, 19, 2, 18, 3, 17, 4, 16, 5])
    decide +kernel
  omega
theorem ordinaryYes22 : AllAt 22 10 false := by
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
    apply plain (PathAudit.seq [13, 8, 15, 9, 12, 11, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17, 5, 7, 16, 6, 14, 10])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [14, 6, 16, 7, 12, 10, 11, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17, 5, 8, 15, 9, 13])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [13, 8, 16, 6, 15, 9, 12, 11, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17, 5, 7, 14, 10])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [13, 9, 16, 6, 15, 7, 12, 10, 11, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17, 5, 8, 14])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [13, 6, 16, 7, 15, 9, 14, 10, 12, 11, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17, 5, 8])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [10, 12, 9, 13, 14, 8, 15, 7, 16, 6, 11, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17, 5])
    decide +kernel
  omega
theorem ordinaryYes23 : AllAt 23 10 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 22, 1, 21, 2, 20, 3, 19, 4, 18, 5, 17, 6, 16, 7, 15, 8, 14, 9, 13, 10, 12, 11])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [8, 0, 22, 1, 21, 2, 20, 3, 19, 4, 18, 5, 17, 6, 16, 7, 14, 9, 15, 11, 12, 10, 13])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [11, 8, 0, 22, 1, 21, 2, 20, 3, 19, 4, 18, 5, 17, 6, 16, 7, 14, 12, 13, 9, 15, 10])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [13, 10, 8, 0, 22, 1, 21, 2, 20, 3, 19, 4, 18, 5, 17, 6, 16, 7, 14, 9, 15, 11, 12])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [12, 13, 10, 8, 0, 22, 1, 21, 2, 20, 3, 19, 4, 18, 5, 17, 6, 16, 7, 14, 9, 15, 11])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [13, 9, 15, 10, 8, 0, 22, 1, 21, 2, 20, 3, 19, 4, 18, 5, 17, 6, 16, 7, 14, 11, 12])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [12, 13, 9, 15, 10, 8, 0, 22, 1, 21, 2, 20, 3, 19, 4, 18, 5, 17, 6, 16, 7, 14, 11])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [13, 9, 16, 8, 14, 11, 12, 0, 22, 1, 21, 2, 20, 3, 19, 4, 18, 5, 7, 17, 6, 15, 10])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [14, 6, 17, 7, 16, 11, 10, 12, 0, 22, 1, 21, 2, 20, 3, 19, 4, 18, 5, 8, 15, 9, 13])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [13, 9, 16, 6, 17, 8, 14, 11, 12, 0, 22, 1, 21, 2, 20, 3, 19, 4, 18, 5, 7, 15, 10])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [14, 6, 17, 7, 16, 9, 15, 11, 10, 12, 0, 22, 1, 21, 2, 20, 3, 19, 4, 18, 5, 8, 13])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [16, 8, 14, 7, 17, 6, 15, 10, 13, 11, 12, 0, 22, 1, 21, 2, 20, 3, 19, 4, 18, 5, 9])
    decide +kernel
  by_cases h12 : p=12
  · subst p
    apply plain (PathAudit.seq [14, 11, 13, 9, 10, 15, 8, 16, 7, 17, 6, 12, 0, 22, 1, 21, 2, 20, 3, 19, 4, 18, 5])
    decide +kernel
  omega
theorem ordinaryYes24 : AllAt 24 10 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 18, 6, 17, 7, 16, 8, 15, 9, 14, 10, 13, 11, 12])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [8, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 18, 6, 17, 7, 16, 9, 15, 10, 14, 11, 13, 12])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [11, 8, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 18, 6, 17, 7, 16, 9, 15, 10, 14, 12, 13])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [10, 13, 8, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 18, 6, 17, 7, 16, 9, 15, 11, 12, 14])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [12, 13, 11, 8, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 18, 6, 17, 7, 16, 9, 15, 10, 14])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [14, 11, 13, 12, 8, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 18, 6, 17, 7, 16, 9, 15, 10])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [11, 12, 14, 10, 13, 8, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 18, 6, 17, 7, 16, 9, 15])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [12, 11, 15, 8, 16, 10, 13, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 7, 17, 6, 18, 9, 14])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [12, 11, 17, 7, 18, 6, 15, 13, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 8, 16, 9, 14, 10])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [15, 10, 18, 6, 17, 7, 16, 9, 13, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 8, 14, 12, 11])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [12, 11, 16, 9, 17, 7, 18, 6, 15, 13, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 8, 14, 10])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [12, 16, 9, 17, 7, 18, 6, 15, 10, 11, 13, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 8, 14])
    decide +kernel
  by_cases h12 : p=12
  · subst p
    apply plain (PathAudit.seq [15, 8, 17, 7, 18, 6, 14, 12, 11, 16, 10, 13, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 9])
    decide +kernel
  by_cases h13 : p=13
  · subst p
    apply plain (PathAudit.seq [11, 15, 12, 14, 9, 10, 16, 8, 17, 7, 18, 6, 13, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5])
    decide +kernel
  omega
theorem ordinaryYes25 : AllAt 25 10 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 19, 6, 18, 7, 17, 8, 16, 9, 15, 10, 14, 11, 13, 12])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [9, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 19, 6, 18, 7, 17, 10, 12, 15, 11, 16, 8, 14, 13])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [11, 9, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 19, 6, 18, 7, 17, 10, 15, 12, 16, 8, 14, 13])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [10, 13, 9, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 19, 6, 18, 7, 17, 11, 16, 8, 15, 14, 12])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [12, 15, 11, 9, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 19, 6, 18, 7, 17, 10, 16, 8, 13, 14])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [13, 14, 10, 12, 9, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 19, 6, 18, 7, 17, 11, 16, 8, 15])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [10, 15, 8, 16, 12, 9, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 19, 6, 18, 7, 17, 11, 13, 14])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [13, 12, 16, 8, 14, 11, 9, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 19, 6, 18, 7, 17, 10, 15])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [13, 15, 7, 18, 6, 19, 9, 14, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 8, 17, 10, 16, 12, 11])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [16, 10, 19, 6, 18, 7, 17, 9, 14, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 8, 15, 11, 13, 12])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [15, 10, 19, 6, 18, 7, 17, 11, 12, 14, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 8, 16, 9, 13])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [12, 16, 6, 19, 7, 18, 9, 17, 11, 13, 14, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 8, 15, 10])
    decide +kernel
  by_cases h12 : p=12
  · subst p
    apply plain (PathAudit.seq [13, 11, 12, 16, 10, 19, 6, 18, 7, 17, 9, 14, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 8, 15])
    decide +kernel
  by_cases h13 : p=13
  · subst p
    apply plain (PathAudit.seq [13, 15, 12, 11, 16, 10, 17, 8, 18, 7, 19, 6, 14, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5, 9])
    decide +kernel
  by_cases h14 : p=14
  · subst p
    apply plain (PathAudit.seq [13, 11, 16, 12, 15, 9, 10, 17, 8, 18, 7, 19, 6, 14, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20, 5])
    decide +kernel
  omega
theorem ordinaryYes26 : AllAt 26 10 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 20, 6, 19, 7, 18, 8, 17, 9, 16, 10, 15, 11, 14, 12, 13])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [9, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 20, 6, 19, 7, 18, 8, 16, 10, 17, 12, 13, 15, 11, 14])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [12, 9, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 20, 6, 19, 7, 18, 8, 16, 11, 17, 10, 14, 13, 15])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [11, 13, 9, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 20, 6, 19, 7, 18, 8, 16, 10, 17, 12, 15, 14])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [15, 13, 12, 9, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 20, 6, 19, 7, 18, 8, 16, 11, 17, 10, 14])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [15, 14, 11, 13, 9, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 20, 6, 19, 7, 18, 8, 16, 10, 17, 12])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [12, 11, 17, 10, 14, 9, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 20, 6, 19, 7, 18, 8, 16, 13, 15])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [11, 17, 10, 15, 12, 13, 9, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 20, 6, 19, 7, 18, 8, 16, 14])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [13, 14, 11, 17, 8, 18, 10, 15, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 7, 19, 6, 20, 9, 16, 12])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [16, 10, 20, 6, 19, 7, 18, 11, 15, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 8, 17, 9, 14, 12, 13])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [13, 17, 10, 20, 6, 19, 7, 18, 9, 15, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 8, 16, 11, 12, 14])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [11, 18, 9, 19, 7, 20, 6, 17, 12, 13, 15, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 8, 16, 10, 14])
    decide +kernel
  by_cases h12 : p=12
  · subst p
    apply plain (PathAudit.seq [13, 14, 12, 17, 6, 20, 7, 19, 9, 18, 11, 15, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 8, 16, 10])
    decide +kernel
  by_cases h13 : p=13
  · subst p
    apply plain (PathAudit.seq [13, 12, 14, 9, 18, 7, 19, 6, 20, 10, 17, 11, 15, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 8, 16])
    decide +kernel
  by_cases h14 : p=14
  · subst p
    apply plain (PathAudit.seq [14, 12, 13, 16, 11, 17, 10, 18, 8, 19, 7, 20, 6, 15, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 9])
    decide +kernel
  by_cases h15 : p=15
  · subst p
    apply plain (PathAudit.seq [12, 14, 9, 16, 13, 17, 11, 10, 18, 8, 19, 7, 20, 6, 15, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5])
    decide +kernel
  omega
theorem ordinaryYes27 : AllAt 27 10 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 21, 6, 20, 7, 19, 8, 18, 9, 17, 10, 16, 11, 15, 12, 14, 13])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [9, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 21, 6, 20, 7, 19, 8, 18, 10, 17, 11, 16, 12, 15, 13, 14])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [13, 9, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 21, 6, 20, 7, 19, 8, 18, 10, 17, 11, 16, 14, 15, 12])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [12, 14, 9, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 21, 6, 20, 7, 19, 8, 18, 10, 17, 11, 15, 16, 13])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [15, 12, 13, 9, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 21, 6, 20, 7, 19, 8, 18, 10, 17, 11, 16, 14])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [15, 12, 14, 13, 9, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 21, 6, 20, 7, 19, 8, 18, 10, 17, 11, 16])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [16, 12, 15, 13, 14, 9, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 21, 6, 20, 7, 19, 8, 18, 10, 17, 11])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [14, 12, 13, 16, 11, 15, 9, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 21, 6, 20, 7, 19, 8, 18, 10, 17])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [15, 12, 14, 13, 17, 11, 16, 9, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 21, 6, 20, 7, 19, 8, 18, 10])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [15, 10, 21, 6, 20, 7, 19, 12, 16, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 8, 18, 9, 17, 11, 13, 14])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [12, 18, 6, 21, 7, 20, 9, 19, 11, 16, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 8, 17, 10, 14, 13, 15])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [13, 11, 19, 9, 20, 7, 21, 6, 18, 12, 16, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 8, 17, 10, 15, 14])
    decide +kernel
  by_cases h12 : p=12
  · subst p
    apply plain (PathAudit.seq [15, 13, 12, 18, 6, 21, 7, 20, 9, 19, 11, 16, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 8, 17, 10, 14])
    decide +kernel
  by_cases h13 : p=13
  · subst p
    apply plain (PathAudit.seq [14, 13, 15, 10, 18, 6, 21, 7, 20, 9, 19, 12, 16, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 8, 17, 11])
    decide +kernel
  by_cases h14 : p=14
  · subst p
    apply plain (PathAudit.seq [13, 12, 15, 17, 11, 18, 10, 19, 8, 20, 7, 21, 6, 16, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 9, 14])
    decide +kernel
  by_cases h15 : p=15
  · subst p
    apply plain (PathAudit.seq [14, 13, 15, 12, 17, 11, 18, 10, 19, 8, 20, 7, 21, 6, 16, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5, 9])
    decide +kernel
  by_cases h16 : p=16
  · subst p
    apply plain (PathAudit.seq [14, 9, 17, 13, 15, 12, 18, 11, 10, 19, 8, 20, 7, 21, 6, 16, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22, 5])
    decide +kernel
  omega
theorem ordinaryYes28 : AllAt 28 10 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 22, 6, 21, 7, 20, 8, 19, 9, 18, 10, 17, 11, 16, 12, 15, 13, 14])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [10, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 22, 6, 21, 7, 20, 8, 19, 11, 14, 15, 13, 17, 12, 18, 9, 16])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [13, 10, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 22, 6, 21, 7, 20, 8, 19, 11, 15, 14, 16, 9, 18, 12, 17])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [14, 13, 10, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 22, 6, 21, 7, 20, 8, 19, 11, 15, 17, 12, 18, 9, 16])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [14, 15, 12, 10, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 22, 6, 21, 7, 20, 8, 19, 11, 17, 13, 18, 9, 16])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [16, 13, 17, 12, 10, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 22, 6, 21, 7, 20, 8, 19, 11, 18, 9, 15, 14])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [13, 18, 9, 16, 12, 10, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 22, 6, 21, 7, 20, 8, 19, 11, 17, 14, 15])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [16, 9, 18, 14, 15, 13, 10, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 22, 6, 21, 7, 20, 8, 19, 11, 17, 12])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [14, 15, 11, 18, 9, 17, 12, 10, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 22, 6, 21, 7, 20, 8, 19, 13, 16])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [14, 13, 15, 11, 20, 10, 18, 12, 17, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 8, 19, 6, 22, 7, 21, 9, 16])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [13, 19, 10, 22, 6, 21, 7, 20, 9, 17, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 8, 18, 11, 16, 12, 14, 15])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [16, 12, 19, 6, 22, 7, 21, 9, 20, 11, 17, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 8, 18, 10, 15, 13, 14])
    decide +kernel
  by_cases h12 : p=12
  · subst p
    apply plain (PathAudit.seq [14, 15, 13, 19, 10, 22, 6, 21, 7, 20, 9, 17, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 8, 18, 11, 16, 12])
    decide +kernel
  by_cases h13 : p=13
  · subst p
    apply plain (PathAudit.seq [13, 14, 16, 12, 19, 6, 22, 7, 21, 9, 20, 11, 17, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 8, 18, 10, 15])
    decide +kernel
  by_cases h14 : p=14
  · subst p
    apply plain (PathAudit.seq [15, 14, 12, 16, 9, 20, 7, 21, 6, 22, 10, 19, 11, 17, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 8, 18, 13])
    decide +kernel
  by_cases h15 : p=15
  · subst p
    apply plain (PathAudit.seq [13, 12, 20, 10, 19, 8, 21, 7, 22, 6, 18, 11, 16, 14, 17, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 9, 15])
    decide +kernel
  by_cases h16 : p=16
  · subst p
    apply plain (PathAudit.seq [14, 13, 15, 18, 12, 16, 9, 19, 11, 20, 8, 21, 7, 22, 6, 17, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 10])
    decide +kernel
  by_cases h17 : p=17
  · subst p
    apply plain (PathAudit.seq [13, 19, 11, 16, 9, 18, 14, 15, 12, 10, 20, 8, 21, 7, 22, 6, 17, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5])
    decide +kernel
  omega
theorem ordinaryYes29 : AllAt 29 10 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 23, 6, 22, 7, 21, 8, 20, 9, 19, 10, 18, 11, 17, 12, 16, 13, 15, 14])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [10, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 23, 6, 22, 7, 21, 8, 20, 9, 18, 11, 19, 13, 15, 14, 17, 12, 16])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [14, 10, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 23, 6, 22, 7, 21, 8, 20, 9, 18, 11, 19, 13, 15, 12, 17, 16])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [17, 13, 10, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 23, 6, 22, 7, 21, 8, 20, 9, 18, 12, 19, 11, 16, 14, 15])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [17, 12, 14, 10, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 23, 6, 22, 7, 21, 8, 20, 9, 18, 11, 19, 13, 16, 15])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [14, 15, 17, 13, 10, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 23, 6, 22, 7, 21, 8, 20, 9, 18, 12, 19, 11, 16])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [17, 11, 19, 12, 14, 10, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 23, 6, 22, 7, 21, 8, 20, 9, 18, 13, 16, 15])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [12, 19, 11, 17, 15, 14, 10, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 23, 6, 22, 7, 21, 8, 20, 9, 18, 13, 16])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [17, 11, 19, 12, 15, 16, 14, 10, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 23, 6, 22, 7, 21, 8, 20, 9, 18, 13])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [16, 14, 13, 17, 11, 19, 12, 15, 10, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 23, 6, 22, 7, 21, 8, 20, 9, 18])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [13, 20, 10, 23, 6, 22, 7, 21, 9, 18, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 8, 19, 11, 17, 12, 16, 14, 15])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [16, 11, 21, 9, 22, 7, 23, 6, 20, 12, 18, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 8, 19, 10, 17, 13, 15, 14])
    decide +kernel
  by_cases h12 : p=12
  · subst p
    apply plain (PathAudit.seq [13, 17, 12, 20, 6, 23, 7, 22, 9, 21, 11, 18, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 8, 19, 10, 16, 14, 15])
    decide +kernel
  by_cases h13 : p=13
  · subst p
    apply plain (PathAudit.seq [15, 14, 16, 11, 21, 9, 22, 7, 23, 6, 20, 12, 18, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 8, 19, 10, 17, 13])
    decide +kernel
  by_cases h14 : p=14
  · subst p
    apply plain (PathAudit.seq [14, 15, 13, 17, 12, 20, 6, 23, 7, 22, 9, 21, 11, 18, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 8, 19, 10, 16])
    decide +kernel
  by_cases h15 : p=15
  · subst p
    apply plain (PathAudit.seq [15, 14, 16, 12, 17, 9, 21, 7, 22, 6, 23, 10, 20, 11, 18, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 8, 19, 13])
    decide +kernel
  by_cases h16 : p=16
  · subst p
    apply plain (PathAudit.seq [12, 17, 14, 15, 13, 19, 11, 20, 10, 21, 8, 22, 7, 23, 6, 18, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 9, 16])
    decide +kernel
  by_cases h17 : p=17
  · subst p
    apply plain (PathAudit.seq [16, 14, 15, 12, 19, 13, 17, 9, 20, 11, 21, 8, 22, 7, 23, 6, 18, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5, 10])
    decide +kernel
  by_cases h18 : p=18
  · subst p
    apply plain (PathAudit.seq [15, 14, 17, 9, 19, 13, 20, 11, 16, 12, 10, 21, 8, 22, 7, 23, 6, 18, 0, 28, 1, 27, 2, 26, 3, 25, 4, 24, 5])
    decide +kernel
  omega
theorem ordinaryYes30 : AllAt 30 10 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 24, 6, 23, 7, 22, 8, 21, 9, 20, 10, 19, 11, 18, 12, 17, 13, 16, 14, 15])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [10, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 24, 6, 23, 7, 22, 8, 21, 9, 20, 11, 19, 12, 18, 13, 17, 14, 16, 15])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [14, 10, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 24, 6, 23, 7, 22, 8, 21, 9, 20, 11, 19, 12, 18, 13, 16, 15, 17])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [17, 14, 10, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 24, 6, 23, 7, 22, 8, 21, 9, 20, 11, 19, 12, 18, 13, 15, 16])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [17, 15, 14, 10, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 24, 6, 23, 7, 22, 8, 21, 9, 20, 11, 19, 12, 18, 13, 16])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [16, 15, 17, 14, 10, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 24, 6, 23, 7, 22, 8, 21, 9, 20, 11, 19, 12, 18, 13])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [17, 13, 16, 14, 15, 10, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 24, 6, 23, 7, 22, 8, 21, 9, 20, 11, 19, 12, 18])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [17, 15, 14, 18, 13, 16, 10, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 24, 6, 23, 7, 22, 8, 21, 9, 20, 11, 19, 12])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [16, 13, 15, 14, 18, 12, 17, 10, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 24, 6, 23, 7, 22, 8, 21, 9, 20, 11, 19])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [16, 13, 17, 15, 14, 19, 12, 18, 10, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 24, 6, 23, 7, 22, 8, 21, 9, 20, 11])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [16, 14, 15, 18, 11, 17, 12, 22, 10, 19, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 9, 20, 6, 24, 7, 23, 8, 21, 13])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [16, 11, 21, 10, 22, 8, 23, 7, 24, 6, 19, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 9, 18, 12, 20, 13, 14, 17, 15])
    decide +kernel
  by_cases h12 : p=12
  · subst p
    apply plain (PathAudit.seq [13, 20, 11, 21, 10, 22, 8, 23, 7, 24, 6, 19, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 9, 17, 12, 18, 15, 14, 16])
    decide +kernel
  by_cases h13 : p=13
  · subst p
    apply plain (PathAudit.seq [14, 17, 16, 11, 21, 10, 22, 8, 23, 7, 24, 6, 19, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 9, 18, 12, 20, 13, 15])
    decide +kernel
  by_cases h14 : p=14
  · subst p
    apply plain (PathAudit.seq [13, 18, 12, 20, 11, 21, 10, 22, 8, 23, 7, 24, 6, 19, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 9, 16, 15, 17, 14])
    decide +kernel
  by_cases h15 : p=15
  · subst p
    apply plain (PathAudit.seq [15, 13, 18, 12, 20, 11, 21, 10, 22, 8, 23, 7, 24, 6, 19, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 9, 16, 17, 14])
    decide +kernel
  by_cases h16 : p=16
  · subst p
    apply plain (PathAudit.seq [14, 17, 15, 16, 10, 22, 11, 21, 8, 23, 7, 24, 6, 20, 12, 19, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 9, 18, 13])
    decide +kernel
  by_cases h17 : p=17
  · subst p
    apply plain (PathAudit.seq [15, 17, 14, 13, 18, 12, 20, 11, 21, 10, 22, 8, 23, 7, 24, 6, 19, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 9, 16])
    decide +kernel
  by_cases h18 : p=18
  · subst p
    apply plain (PathAudit.seq [15, 16, 14, 17, 13, 20, 12, 18, 9, 21, 11, 22, 8, 23, 7, 24, 6, 19, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5, 10])
    decide +kernel
  by_cases h19 : p=19
  · subst p
    apply plain (PathAudit.seq [16, 14, 15, 21, 11, 18, 9, 20, 12, 17, 13, 10, 22, 8, 23, 7, 24, 6, 19, 0, 29, 1, 28, 2, 27, 3, 26, 4, 25, 5])
    decide +kernel
  omega
theorem ordinaryYes31 : AllAt 31 10 false := by
  intro p hp
  exact weaken (alphaYes31 p hp)
theorem ordinaryYes32 : AllAt 32 10 false := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply plain (PathAudit.seq [0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 26, 6, 25, 7, 24, 8, 23, 9, 22, 10, 21, 11, 20, 12, 19, 13, 18, 14, 17, 15, 16])
    decide +kernel
  by_cases h1 : p=1
  · subst p
    apply plain (PathAudit.seq [18, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 26, 6, 25, 13, 11, 24, 7, 23, 8, 22, 15, 12, 20, 14, 9, 19, 10, 21, 17, 16])
    decide +kernel
  by_cases h2 : p=2
  · subst p
    apply plain (PathAudit.seq [21, 12, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 26, 6, 25, 7, 24, 8, 23, 9, 22, 11, 16, 19, 13, 20, 10, 18, 14, 15, 17])
    decide +kernel
  by_cases h3 : p=3
  · subst p
    apply plain (PathAudit.seq [21, 15, 16, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 26, 6, 25, 7, 24, 12, 14, 22, 9, 23, 8, 19, 10, 20, 17, 13, 18, 11])
    decide +kernel
  by_cases h4 : p=4
  · subst p
    apply plain (PathAudit.seq [18, 11, 17, 14, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 26, 6, 25, 7, 24, 8, 23, 10, 22, 13, 21, 19, 9, 20, 15, 16, 12])
    decide +kernel
  by_cases h5 : p=5
  · subst p
    apply plain (PathAudit.seq [13, 19, 10, 14, 16, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 26, 6, 25, 7, 24, 17, 18, 15, 20, 12, 23, 8, 22, 9, 21, 11])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [21, 9, 17, 11, 18, 15, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 26, 6, 25, 7, 24, 8, 22, 13, 12, 23, 10, 20, 16, 14, 19])
    decide +kernel
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [17, 22, 9, 23, 12, 21, 18, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 26, 6, 25, 10, 20, 8, 24, 7, 14, 16, 15, 11, 19, 13])
    decide +kernel
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [12, 21, 8, 19, 24, 9, 16, 20, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 26, 7, 25, 11, 17, 14, 15, 13, 23, 6, 22, 10, 18])
    decide +kernel
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [15, 10, 20, 21, 7, 19, 17, 11, 18, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 26, 6, 25, 8, 24, 9, 22, 14, 23, 12, 16, 13])
    decide +kernel
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [14, 17, 21, 7, 23, 15, 13, 18, 8, 20, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 26, 9, 24, 6, 25, 12, 19, 10, 11, 22, 16])
    decide +kernel
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [21, 10, 18, 9, 22, 6, 25, 7, 24, 14, 20, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 26, 12, 17, 16, 19, 15, 8, 23, 11, 13])
    decide +kernel
  by_cases h12 : p=12
  · subst p
    apply plain (PathAudit.seq [16, 7, 24, 11, 15, 22, 10, 20, 14, 13, 18, 21, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 19, 17, 9, 25, 6, 26, 8, 23, 12])
    decide +kernel
  by_cases h13 : p=13
  · subst p
    apply plain (PathAudit.seq [16, 19, 12, 17, 13, 15, 9, 18, 10, 23, 11, 22, 21, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 20, 6, 26, 7, 25, 8, 24, 14])
    decide +kernel
  by_cases h14 : p=14
  · subst p
    apply plain (PathAudit.seq [18, 11, 26, 6, 25, 7, 24, 8, 12, 23, 9, 22, 13, 21, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 17, 19, 16, 15, 10, 20, 14])
    decide +kernel
  by_cases h15 : p=15
  · subst p
    apply plain (PathAudit.seq [18, 15, 19, 9, 23, 8, 24, 7, 25, 6, 26, 13, 20, 12, 21, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 10, 22, 11, 17, 16, 14])
    decide +kernel
  by_cases h16 : p=16
  · subst p
    apply plain (PathAudit.seq [13, 18, 9, 20, 14, 16, 17, 7, 26, 8, 23, 6, 22, 10, 24, 21, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 25, 12, 19, 11, 15])
    decide +kernel
  by_cases h17 : p=17
  · subst p
    apply plain (PathAudit.seq [15, 18, 9, 17, 13, 12, 22, 11, 16, 10, 23, 8, 24, 7, 25, 6, 20, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 26, 14, 21, 19])
    decide +kernel
  by_cases h18 : p=18
  · subst p
    apply plain (PathAudit.seq [13, 20, 17, 16, 18, 12, 23, 14, 9, 22, 10, 24, 8, 25, 7, 26, 6, 21, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 15, 11, 19])
    decide +kernel
  by_cases h19 : p=19
  · subst p
    apply plain (PathAudit.seq [16, 11, 18, 12, 10, 19, 15, 14, 22, 9, 23, 13, 24, 8, 25, 7, 26, 6, 21, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 17, 20])
    decide +kernel
  by_cases h20 : p=20
  · subst p
    apply plain (PathAudit.seq [18, 9, 23, 8, 15, 13, 19, 14, 11, 24, 12, 20, 16, 17, 7, 25, 6, 26, 10, 21, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5, 22])
    decide +kernel
  by_cases h21 : p=21
  · subst p
    apply plain (PathAudit.seq [15, 12, 22, 10, 23, 9, 20, 11, 19, 13, 18, 14, 16, 17, 24, 8, 25, 7, 26, 6, 21, 0, 31, 1, 30, 2, 29, 3, 28, 4, 27, 5])
    decide +kernel
  omega
theorem ordinary (n : Nat) (hn : 11≤n) : AllAt n 10 false ↔ n=11 ∨ 17≤n := by
  constructor
  · intro H
    have ne12 : n≠12 := by intro he; subst n; exact oNo12 H
    have ne13 : n≠13 := by intro he; subst n; exact oNo13 H
    have ne14 : n≠14 := by intro he; subst n; exact oNo14 H
    have ne15 : n≠15 := by intro he; subst n; exact oNo15 H
    have ne16 : n≠16 := by intro he; subst n; exact oNo16 H
    omega
  · intro h
    by_cases e11 : n=11
    · subst n; exact ordinaryYes11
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
    by_cases e23 : n=23
    · subst n; exact ordinaryYes23
    by_cases e24 : n=24
    · subst n; exact ordinaryYes24
    by_cases e25 : n=25
    · subst n; exact ordinaryYes25
    by_cases e26 : n=26
    · subst n; exact ordinaryYes26
    by_cases e27 : n=27
    · subst n; exact ordinaryYes27
    by_cases e28 : n=28
    · subst n; exact ordinaryYes28
    by_cases e29 : n=29
    · subst n; exact ordinaryYes29
    by_cases e30 : n=30
    · subst n; exact ordinaryYes30
    by_cases e31 : n=31
    · subst n; exact ordinaryYes31
    by_cases e32 : n=32
    · subst n; exact ordinaryYes32
    exact fun p hp => weaken (large n (by omega) p hp)
#check alpha
#print axioms alpha
#check ordinary
#print axioms ordinary
end Runs10
