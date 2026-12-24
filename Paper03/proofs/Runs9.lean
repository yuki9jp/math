import Endpoint
open PathAudit
namespace Runs9
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000
theorem seed0 : SeedOK 10 9 0 0 4 (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) = true := by decide +kernel
theorem seed1 : SeedOK 11 9 0 0 5 (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) = true := by decide +kernel
theorem seed2 : SeedOK 29 9 1 9 5 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 13, 14, 12, 13, 11, 12, 10, 11, 9, 10, 8, 8, 7, 7, 6, 6, 5, 5]) = true := by decide +kernel
theorem seed3 : SeedOK 31 9 1 9 6 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 10, 7, 7, 8, 8, 5, 5, 6, 6]) = true := by decide +kernel
theorem seed4 : SeedOK 33 9 1 9 7 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 8, 8, 10, 5, 5, 6, 6, 7, 7]) = true := by decide +kernel
theorem seed5 : SeedOK 35 9 1 9 8 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 8, 10, 7, 7, 9, 6, 6, 5, 5, 8]) = true := by decide +kernel
theorem seed6 : SeedOK 37 9 1 10 8 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 10, 11, 9, 9, 8, 7, 7, 6, 6, 5, 11, 8]) = true := by decide +kernel
theorem seed7 : SeedOK 39 9 1 9 10 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 9, 11, 8, 8, 10, 7, 7, 6, 6, 5, 5, 10]) = true := by decide +kernel
theorem seed8 : SeedOK 41 9 1 9 11 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 19, 20, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 11, 10, 10, 12, 6, 7, 9, 8, 7, 5, 5, 6, 8, 11]) = true := by decide +kernel
theorem seed9 : SeedOK 43 9 1 9 12 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 20, 21, 19, 20, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 10, 11, 11, 8, 9, 7, 7, 6, 6, 5, 5, 10, 8, 12]) = true := by decide +kernel
theorem seed10 : SeedOK 45 9 1 9 13 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 21, 22, 20, 21, 19, 20, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 6, 6, 5, 5, 13]) = true := by decide +kernel
theorem seed11 : SeedOK 47 9 1 9 14 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 21, 23, 22, 21, 20, 22, 18, 20, 19, 18, 17, 19, 15, 17, 16, 15, 14, 16, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 6, 6, 5, 5, 13, 13, 14]) = true := by decide +kernel
theorem seed12 : SeedOK 30 9 1 9 5 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 6, 6, 5, 5]) = true := by decide +kernel
theorem seed13 : SeedOK 32 9 1 9 6 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 8, 8, 9, 6, 7, 7, 5, 5, 6]) = true := by decide +kernel
theorem seed14 : SeedOK 34 9 1 9 7 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 8, 9, 10, 6, 7, 8, 6, 5, 5, 7]) = true := by decide +kernel
theorem seed15 : SeedOK 36 9 1 9 8 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 9, 10, 7, 7, 6, 6, 5, 5, 10, 8, 8]) = true := by decide +kernel
theorem seed16 : SeedOK 38 9 1 9 9 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 10, 10, 8, 8, 11, 6, 7, 7, 5, 5, 6, 9]) = true := by decide +kernel
theorem seed17 : SeedOK 40 9 1 9 10 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 9, 11, 11, 8, 8, 10, 7, 7, 6, 6, 5, 5, 10]) = true := by decide +kernel
theorem seed18 : SeedOK 42 9 1 9 11 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 11, 10, 12, 8, 10, 9, 8, 7, 7, 6, 6, 5, 5, 11]) = true := by decide +kernel
theorem seed19 : SeedOK 44 9 1 9 12 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 11, 12, 10, 11, 9, 10, 8, 8, 7, 7, 6, 6, 5, 5, 12]) = true := by decide +kernel
theorem seed20 : SeedOK 46 9 1 9 13 (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 21, 22, 22, 20, 20, 21, 18, 19, 19, 17, 17, 18, 15, 16, 16, 14, 14, 15, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 6, 6, 5, 5, 13, 13]) = true := by decide +kernel
theorem seed21 : SeedOK 48 9 1 10 13 (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 23, 23, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 12, 13, 14, 9, 11, 8, 10, 12, 9, 7, 8, 6, 7, 5, 6, 11, 13]) = true := by decide +kernel
theorem seed22 : SeedOK 30 9 2 6 8 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 14, 14, 13, 13, 12, 12, 10, 11, 9, 10, 8]) = true := by decide +kernel
theorem seed23 : SeedOK 32 9 2 5 10 (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 8, 7, 9, 8, 10, 10]) = true := by decide +kernel
theorem seed24 : SeedOK 34 9 2 5 11 (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 10, 10, 8, 9, 7, 8, 11]) = true := by decide +kernel
theorem seed25 : SeedOK 36 9 2 5 12 (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 16, 17, 17, 15, 15, 16, 13, 13, 14, 14, 11, 10, 10, 8, 9, 7, 8, 11, 12, 12]) = true := by decide +kernel
theorem seed26 : SeedOK 24 9 2 6 5 (PathAudit.seq [6, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 11, 11, 10, 10, 8, 9, 7, 7, 6, 5, 5]) = true := by decide +kernel
theorem seed27 : SeedOK 29 9 2 5 9 (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 13, 13, 14, 11, 12, 12, 10, 10, 11, 7, 8, 8, 9]) = true := by decide +kernel
theorem seed28 : SeedOK 31 9 2 5 10 (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 15, 14, 14, 13, 13, 12, 12, 11, 11, 8, 9, 7, 8, 10, 10]) = true := by decide +kernel
theorem seed29 : SeedOK 33 9 2 5 11 (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 10, 10, 9, 8, 8, 7, 11]) = true := by decide +kernel
theorem seed30 : SeedOK 35 9 2 5 12 (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 16, 16, 17, 14, 15, 15, 13, 13, 14, 11, 10, 10, 9, 8, 8, 7, 11, 12, 12]) = true := by decide +kernel
theorem seed31 : SeedOK 37 9 2 6 12 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 10, 13, 12, 10, 8, 11, 9, 12]) = true := by decide +kernel
theorem seed32 : SeedOK 27 9 2 5 8 (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 13, 12, 12, 11, 11, 10, 10, 8, 9, 7, 8]) = true := by decide +kernel
theorem seed33 : SeedOK 29 9 3 5 9 (PathAudit.seq [5, 6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 13, 14, 12, 13, 11, 12, 10, 11, 8, 6, 7, 8, 9, 9]) = true := by decide +kernel
theorem seed34 : SeedOK 31 9 3 5 10 (PathAudit.seq [5, 5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 15, 14, 14, 13, 13, 12, 12, 11, 8, 9, 11, 10, 6, 6, 7, 8, 10]) = true := by decide +kernel
theorem seed35 : SeedOK 33 9 3 5 11 (PathAudit.seq [5, 6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 8, 6, 7, 8, 9, 9, 10, 11]) = true := by decide +kernel
theorem seed36 : SeedOK 23 9 3 5 6 (PathAudit.seq [5, 5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 11, 10, 10, 9, 8, 8, 7, 6, 6]) = true := by decide +kernel
theorem seed37 : SeedOK 30 9 3 5 9 (PathAudit.seq [5, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 12, 11, 14, 14, 13, 13, 11, 10, 9, 9]) = true := by decide +kernel
theorem seed38 : SeedOK 32 9 3 5 10 (PathAudit.seq [5, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 13, 15, 15, 14, 12, 11, 14, 13, 11, 9, 9, 10]) = true := by decide +kernel
theorem seed39 : SeedOK 34 9 3 5 11 (PathAudit.seq [5, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 10, 16, 16, 15, 15, 14, 14, 13, 12, 12, 9, 11, 11]) = true := by decide +kernel
theorem seed40 : SeedOK 36 9 3 5 12 (PathAudit.seq [5, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 9, 11, 10, 12, 11, 17, 17, 16, 16, 15, 15, 14, 13, 13, 12]) = true := by decide +kernel
theorem seed41 : SeedOK 24 9 3 6 5 (PathAudit.seq [6, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 10, 11, 11, 9, 8, 7, 7, 6, 5, 5]) = true := by decide +kernel
theorem seed42 : SeedOK 30 9 4 6 8 (PathAudit.seq [6, 10, 12, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 11, 9, 10, 14, 14, 13, 13, 12, 9, 8]) = true := by decide +kernel
theorem seed43 : SeedOK 32 9 4 5 10 (PathAudit.seq [5, 13, 13, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 8, 7, 9, 8, 11, 14, 14, 15, 15, 12, 12, 11, 10, 10]) = true := by decide +kernel
theorem seed44 : SeedOK 22 9 4 5 5 (PathAudit.seq [5, 6, 8, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 7, 9, 10, 10, 8, 7, 5]) = true := by decide +kernel
theorem seed45 : SeedOK 29 9 4 5 9 (PathAudit.seq [5, 11, 13, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 8, 7, 12, 13, 14, 12, 11, 10, 10, 8, 9]) = true := by decide +kernel
theorem seed46 : SeedOK 31 9 4 7 8 (PathAudit.seq [7, 9, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 7, 12, 13, 15, 14, 13, 11, 11, 10, 10, 8, 9, 6, 8]) = true := by decide +kernel
theorem seed47 : SeedOK 33 9 4 7 9 (PathAudit.seq [7, 9, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 12, 14, 15, 15, 16, 12, 13, 11, 11, 10, 10, 8, 9]) = true := by decide +kernel
theorem seed48 : SeedOK 35 9 4 6 11 (PathAudit.seq [6, 14, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 8, 10, 9, 14, 15, 17, 16, 15, 13, 13, 12, 12, 10, 11]) = true := by decide +kernel
theorem seed49 : SeedOK 23 9 4 6 5 (PathAudit.seq [6, 6, 9, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 7, 10, 10, 11, 8, 8, 5, 5]) = true := by decide +kernel
theorem seed50 : SeedOK 29 9 5 5 9 (PathAudit.seq [5, 6, 6, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 10, 12, 12, 13, 13, 14, 9, 11, 8, 7, 7, 9]) = true := by decide +kernel
theorem seed51 : SeedOK 31 9 5 6 9 (PathAudit.seq [6, 7, 7, 8, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 10, 14, 15, 13, 14, 12, 13, 10, 11, 11, 8, 9, 9]) = true := by decide +kernel
theorem seed52 : SeedOK 33 9 5 7 9 (PathAudit.seq [7, 8, 8, 11, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 10, 13, 13, 15, 16, 14, 15, 12, 12, 10, 11, 9, 9]) = true := by decide +kernel
theorem seed53 : SeedOK 23 9 5 5 6 (PathAudit.seq [5, 5, 7, 6, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 11, 10, 10, 9, 8, 8, 6]) = true := by decide +kernel
theorem seed54 : SeedOK 30 9 5 5 9 (PathAudit.seq [5, 8, 12, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 11, 11, 13, 14, 14, 12, 9, 10, 8, 7, 7, 9]) = true := by decide +kernel
theorem seed55 : SeedOK 32 9 5 5 10 (PathAudit.seq [5, 9, 13, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 12, 14, 15, 15, 13, 12, 11, 9, 8, 8, 7, 11, 10]) = true := by decide +kernel
theorem seed56 : SeedOK 34 9 5 5 11 (PathAudit.seq [5, 12, 14, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 13, 14, 16, 16, 15, 13, 11, 9, 9, 10, 12, 11]) = true := by decide +kernel
theorem seed57 : SeedOK 24 9 5 5 6 (PathAudit.seq [5, 5, 6, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 10, 11, 11, 9, 8, 7, 7, 6]) = true := by decide +kernel
theorem seed58 : SeedOK 30 9 6 6 8 (PathAudit.seq [6, 10, 11, 12, 13, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 10, 9, 9, 13, 14, 14, 12, 8]) = true := by decide +kernel
theorem seed59 : SeedOK 32 9 6 5 10 (PathAudit.seq [5, 11, 11, 13, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 8, 7, 12, 14, 15, 15, 13, 12, 9, 8, 10, 10]) = true := by decide +kernel
theorem seed60 : SeedOK 22 9 6 5 5 (PathAudit.seq [5, 6, 8, 10, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 7, 9, 8, 7, 5]) = true := by decide +kernel
theorem seed61 : SeedOK 29 9 6 6 8 (PathAudit.seq [6, 8, 13, 13, 14, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 11, 12, 12, 10, 10, 9, 9, 7, 8]) = true := by decide +kernel
theorem seed62 : SeedOK 31 9 6 7 8 (PathAudit.seq [7, 7, 10, 10, 13, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 9, 12, 12, 15, 14, 14, 11, 11, 8, 8]) = true := by decide +kernel
theorem seed63 : SeedOK 33 9 6 7 9 (PathAudit.seq [7, 7, 8, 10, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 10, 12, 14, 15, 16, 14, 13, 11, 12, 9, 11, 8, 9]) = true := by decide +kernel
theorem seed64 : SeedOK 35 9 6 6 11 (PathAudit.seq [6, 6, 7, 14, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 9, 9, 14, 15, 17, 16, 15, 13, 13, 12, 12, 10, 10, 7, 8, 8, 11]) = true := by decide +kernel
theorem seed65 : SeedOK 23 9 6 6 5 (PathAudit.seq [6, 6, 9, 10, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 7, 10, 8, 8, 5, 5]) = true := by decide +kernel
theorem seed66 : SeedOK 29 9 7 6 8 (PathAudit.seq [6, 7, 7, 8, 9, 12, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 10, 9, 11, 11, 14, 13, 13, 10, 8]) = true := by decide +kernel
theorem seed67 : SeedOK 31 9 7 8 7 (PathAudit.seq [8, 9, 11, 12, 15, 14, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 9, 10, 12, 13, 13, 11, 10, 8, 7]) = true := by decide +kernel
theorem seed68 : SeedOK 33 9 7 6 10 (PathAudit.seq [6, 7, 7, 8, 8, 13, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 11, 12, 14, 14, 15, 15, 16, 11, 13, 9, 9, 10, 10]) = true := by decide +kernel
theorem seed69 : SeedOK 23 9 7 5 6 (PathAudit.seq [5, 6, 8, 10, 11, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 8, 9, 7, 6]) = true := by decide +kernel
theorem seed70 : SeedOK 30 9 7 5 9 (PathAudit.seq [5, 12, 13, 13, 14, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 12, 11, 11, 10, 9, 9]) = true := by decide +kernel
theorem seed71 : SeedOK 32 9 7 7 8 (PathAudit.seq [7, 7, 10, 14, 15, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 12, 13, 14, 12, 11, 11, 9, 10, 8, 8]) = true := by decide +kernel
theorem seed72 : SeedOK 34 9 7 7 9 (PathAudit.seq [7, 11, 13, 15, 16, 16, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 8, 8, 9, 13, 12, 14, 15, 12, 11, 10, 10, 9]) = true := by decide +kernel
theorem seed73 : SeedOK 24 9 7 5 6 (PathAudit.seq [5, 7, 8, 11, 11, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 9, 9, 7, 6]) = true := by decide +kernel
theorem seed74 : SeedOK 30 9 8 7 7 (PathAudit.seq [7, 8, 10, 11, 14, 14, 13, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 9, 11, 12, 12, 10, 9, 7]) = true := by decide +kernel
theorem seed75 : SeedOK 32 9 8 5 10 (PathAudit.seq [5, 11, 11, 13, 15, 15, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 8, 7, 12, 14, 13, 12, 9, 8, 10, 10]) = true := by decide +kernel
theorem seed76 : SeedOK 22 9 8 5 5 (PathAudit.seq [5, 6, 9, 8, 8, 10, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 7, 7, 5]) = true := by decide +kernel
theorem seed77 : SeedOK 29 9 8 5 9 (PathAudit.seq [5, 5, 12, 12, 13, 13, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 8, 11, 11, 10, 10, 8, 6, 6, 7, 9]) = true := by decide +kernel
theorem seed78 : SeedOK 31 9 8 6 9 (PathAudit.seq [6, 6, 11, 13, 14, 14, 15, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 12, 13, 10, 12, 9, 10, 8, 7, 7, 9]) = true := by decide +kernel
theorem seed79 : SeedOK 33 9 8 6 10 (PathAudit.seq [6, 6, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 9, 13, 13, 12, 12, 11, 10, 9, 7, 7, 8, 10]) = true := by decide +kernel
theorem seed80 : SeedOK 35 9 8 9 8 (PathAudit.seq [9, 9, 12, 12, 15, 16, 17, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 10, 13, 13, 16, 14, 14, 11, 11, 8, 8]) = true := by decide +kernel
theorem seed81 : SeedOK 23 9 8 6 5 (PathAudit.seq [6, 6, 10, 8, 9, 10, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 7, 8, 5, 5]) = true := by decide +kernel
theorem seed82 : SeedOK 29 9 9 5 9 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 13, 12, 14, 13, 11, 10, 12, 11, 9]) = true := by decide +kernel
theorem seed83 : SeedOK 19 9 9 5 4 (PathAudit.seq [5, 5, 6, 6, 7, 7, 8, 8, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) = true := by decide +kernel
theorem seed84 : SeedOK 30 9 9 6 8 (PathAudit.seq [6, 9, 13, 12, 11, 13, 14, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 7, 7, 10, 11, 9, 10, 8, 8]) = true := by decide +kernel
theorem seed85 : SeedOK 32 9 9 10 5 (PathAudit.seq [10, 12, 13, 13, 14, 14, 15, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 11, 12, 9, 11, 8, 8, 10, 7, 7, 6, 6, 5, 5]) = true := by decide +kernel
theorem seed86 : SeedOK 22 9 9 5 5 (PathAudit.seq [5, 8, 8, 7, 7, 10, 10, 9, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 6, 5]) = true := by decide +kernel
theorem seed87 : SeedOK 30 9 10 7 7 (PathAudit.seq [7, 8, 10, 12, 13, 11, 12, 14, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 9, 11, 10, 9, 7]) = true := by decide +kernel
theorem seed88 : SeedOK 31 9 10 7 8 (PathAudit.seq [7, 7, 10, 10, 14, 12, 13, 14, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 9, 12, 11, 11, 8, 8]) = true := by decide +kernel
theorem seed89 : SeedOK 33 9 10 6 10 (PathAudit.seq [6, 6, 7, 12, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 9, 9, 13, 10, 11, 13, 12, 8, 8, 7, 10]) = true := by decide +kernel
theorem seed90 : SeedOK 23 9 10 5 6 (PathAudit.seq [5, 5, 9, 8, 8, 7, 11, 10, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 6, 6]) = true := by decide +kernel
theorem seed91 : SeedOK 33 9 11 5 11 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11]) = true := by decide +kernel
theorem seed92 : SeedOK 21 9 11 6 4 (PathAudit.seq [6, 6, 5, 5, 8, 8, 7, 7, 10, 9, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) = true := by decide +kernel
theorem seed93 : SeedOK 32 9 11 7 8 (PathAudit.seq [7, 9, 10, 13, 13, 12, 12, 15, 15, 14, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 8, 10, 11, 11, 9, 8]) = true := by decide +kernel
theorem seed94 : SeedOK 22 9 11 5 5 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) = true := by decide +kernel
theorem seed95 : SeedOK 34 9 12 5 11 (PathAudit.seq [5, 12, 11, 13, 13, 14, 14, 15, 15, 16, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 8, 7, 9, 10, 12, 8, 10, 11]) = true := by decide +kernel
theorem seed96 : SeedOK 23 9 12 5 6 (PathAudit.seq [5, 6, 8, 5, 7, 8, 10, 7, 9, 10, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) = true := by decide +kernel
theorem seed97 : SeedOK 25 9 13 5 7 (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) = true := by decide +kernel
theorem seed98 : SeedOK 24 9 13 5 6 (PathAudit.seq [5, 9, 10, 7, 6, 5, 7, 8, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) = true := by decide +kernel
theorem seed99 : SeedOK 26 9 14 5 7 (PathAudit.seq [5, 5, 6, 6, 7, 8, 8, 10, 9, 11, 11, 12, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 7]) = true := by decide +kernel
theorem seed100 : SeedOK 25 9 14 5 7 (PathAudit.seq [5, 5, 10, 10, 8, 6, 6, 7, 9, 8, 11, 11, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7]) = true := by decide +kernel
theorem seed101 : SeedOK 27 9 15 5 8 (PathAudit.seq [5, 6, 6, 8, 7, 10, 9, 7, 11, 9, 12, 11, 13, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8]) = true := by decide +kernel
theorem seed102 : SeedOK 26 9 15 5 7 (PathAudit.seq [5, 5, 8, 6, 6, 10, 7, 8, 10, 9, 11, 11, 12, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7]) = true := by decide +kernel
theorem seed103 : SeedOK 28 9 16 5 8 (PathAudit.seq [5, 6, 10, 7, 8, 5, 7, 11, 9, 10, 11, 12, 12, 13, 13, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 8]) = true := by decide +kernel
theorem seed104 : SeedOK 27 9 16 5 8 (PathAudit.seq [5, 5, 6, 8, 7, 6, 11, 7, 9, 10, 10, 11, 12, 12, 13, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8]) = true := by decide +kernel
theorem seed105 : SeedOK 29 9 17 5 9 (PathAudit.seq [5, 6, 6, 7, 12, 8, 7, 9, 8, 10, 11, 11, 13, 12, 14, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9]) = true := by decide +kernel
theorem seed106 : SeedOK 28 9 17 5 8 (PathAudit.seq [5, 5, 6, 10, 7, 6, 8, 7, 11, 9, 10, 11, 12, 12, 13, 13, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8]) = true := by decide +kernel
theorem seed107 : SeedOK 30 9 18 6 8 (PathAudit.seq [6, 5, 7, 7, 8, 12, 9, 9, 10, 6, 11, 11, 12, 13, 13, 14, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8]) = true := by decide +kernel
theorem seed108 : SeedOK 29 9 18 5 9 (PathAudit.seq [5, 5, 6, 6, 11, 7, 7, 8, 8, 11, 10, 10, 12, 12, 13, 13, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9]) = true := by decide +kernel
theorem seed109 : SeedOK 31 9 19 6 9 (PathAudit.seq [6, 11, 7, 6, 5, 7, 8, 8, 11, 9, 12, 10, 13, 12, 14, 13, 15, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9]) = true := by decide +kernel
theorem seed110 : SeedOK 30 9 19 5 9 (PathAudit.seq [5, 5, 6, 6, 11, 7, 7, 8, 8, 11, 10, 10, 12, 12, 13, 13, 14, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9]) = true := by decide +kernel
theorem seed111 : SeedOK 32 9 20 5 10 (PathAudit.seq [5, 6, 7, 5, 9, 12, 8, 7, 10, 8, 11, 11, 12, 13, 13, 14, 14, 15, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 10]) = true := by decide +kernel
theorem seed112 : SeedOK 31 9 20 5 10 (PathAudit.seq [5, 5, 6, 6, 7, 11, 8, 7, 9, 8, 12, 10, 11, 12, 13, 13, 14, 14, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10]) = true := by decide +kernel
theorem seed113 : SeedOK 33 9 21 5 11 (PathAudit.seq [5, 6, 6, 7, 7, 8, 13, 9, 8, 10, 9, 11, 12, 12, 14, 13, 15, 14, 16, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 11]) = true := by decide +kernel
theorem seed114 : SeedOK 32 9 21 5 10 (PathAudit.seq [5, 5, 6, 6, 7, 9, 8, 7, 12, 8, 10, 11, 11, 12, 13, 13, 14, 14, 15, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10]) = true := by decide +kernel
theorem seed115 : SeedOK 34 9 22 5 11 (PathAudit.seq [5, 5, 10, 7, 6, 6, 8, 8, 12, 10, 9, 12, 11, 13, 13, 14, 14, 15, 15, 16, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 11]) = true := by decide +kernel
theorem seed116 : SeedOK 33 9 22 5 11 (PathAudit.seq [5, 5, 6, 6, 7, 7, 10, 8, 8, 12, 9, 10, 12, 11, 13, 13, 14, 14, 15, 15, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 11]) = true := by decide +kernel
theorem seed117 : SeedOK 35 9 23 5 12 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 10, 9, 12, 11, 9, 13, 11, 14, 13, 15, 14, 16, 15, 17, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12]) = true := by decide +kernel
theorem seed118 : SeedOK 34 9 23 5 11 (PathAudit.seq [5, 5, 6, 6, 7, 7, 12, 12, 10, 8, 8, 9, 11, 10, 13, 13, 14, 14, 15, 15, 16, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 11]) = true := by decide +kernel
theorem seed119 : SeedOK 36 9 24 5 12 (PathAudit.seq [5, 5, 6, 8, 7, 6, 10, 7, 11, 10, 9, 13, 12, 11, 13, 14, 14, 15, 15, 16, 16, 17, 17, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 12]) = true := by decide +kernel
theorem seed120 : SeedOK 35 9 24 5 12 (PathAudit.seq [5, 5, 6, 6, 7, 7, 8, 12, 13, 10, 9, 8, 10, 11, 11, 13, 14, 14, 15, 15, 16, 16, 17, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 12]) = true := by decide +kernel
theorem seed121 : SeedOK 37 9 25 5 13 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 12, 10, 9, 11, 14, 12, 11, 13, 15, 14, 16, 15, 17, 16, 18, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 13]) = true := by decide +kernel
theorem seed122 : SeedOK 36 9 25 5 12 (PathAudit.seq [5, 5, 6, 6, 7, 7, 8, 9, 11, 8, 10, 11, 13, 10, 12, 13, 14, 14, 15, 15, 16, 16, 17, 17, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 12]) = true := by decide +kernel
theorem seed123 : SeedOK 38 9 26 5 13 (PathAudit.seq [5, 6, 8, 5, 7, 8, 10, 7, 9, 11, 11, 10, 13, 12, 12, 14, 14, 15, 15, 16, 16, 17, 17, 18, 18, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 13]) = true := by decide +kernel
theorem seed124 : SeedOK 39 9 27 5 14 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 11, 12, 10, 11, 13, 13, 12, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 14]) = true := by decide +kernel
theorem seed125 : SeedOK 40 9 28 5 14 (PathAudit.seq [5, 6, 8, 5, 7, 8, 10, 7, 9, 10, 11, 11, 12, 12, 13, 13, 14, 15, 15, 16, 16, 17, 17, 18, 18, 19, 19, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 14]) = true := by decide +kernel
theorem seed126 : SeedOK 23 9 11 6 5 (PathAudit.seq [6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]) = true := by decide +kernel
theorem seed127 : SeedOK 30 9 17 5 9 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 10, 9, 11, 11, 12, 13, 13, 14, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12, 9]) = true := by decide +kernel
theorem seed128 : SeedOK 32 9 19 10 5 (PathAudit.seq [10, 7, 7, 9, 12, 8, 5, 10, 8, 11, 11, 12, 13, 13, 14, 14, 15, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 6, 5]) = true := by decide +kernel
theorem seed129 : SeedOK 29 9 15 5 9 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 11, 11, 12, 13, 13, 14, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12, 9, 9]) = true := by decide +kernel
theorem seed130 : SeedOK 31 9 17 6 9 (PathAudit.seq [6, 7, 7, 12, 10, 8, 8, 9, 11, 10, 13, 11, 14, 13, 15, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 9]) = true := by decide +kernel
theorem seed131 : SeedOK 33 9 19 6 10 (PathAudit.seq [6, 7, 7, 8, 9, 9, 14, 10, 11, 11, 8, 12, 13, 13, 15, 14, 16, 15, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 10]) = true := by decide +kernel
theorem seed132 : SeedOK 23 9 9 6 5 (PathAudit.seq [6, 8, 9, 7, 8, 10, 11, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 6, 5]) = true := by decide +kernel
theorem seed133 : SeedOK 29 9 14 5 9 (PathAudit.seq [5, 5, 6, 7, 7, 11, 10, 10, 12, 12, 13, 13, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 8, 11, 6, 9]) = true := by decide +kernel
theorem seed134 : SeedOK 30 9 15 7 7 (PathAudit.seq [7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 14, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7]) = true := by decide +kernel
theorem seed135 : SeedOK 32 9 17 7 8 (PathAudit.seq [7, 11, 9, 7, 8, 9, 10, 12, 11, 10, 14, 13, 12, 14, 15, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8]) = true := by decide +kernel
theorem seed136 : SeedOK 34 9 19 11 5 (PathAudit.seq [11, 6, 6, 10, 8, 12, 10, 9, 12, 11, 13, 13, 14, 14, 15, 15, 16, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 7, 8, 5, 5]) = true := by decide +kernel
theorem seed137 : SeedOK 24 9 9 6 5 (PathAudit.seq [6, 6, 10, 9, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 7, 8, 5, 5]) = true := by decide +kernel
theorem seed138 : SeedOK 30 9 14 7 7 (PathAudit.seq [7, 9, 10, 8, 9, 11, 11, 10, 13, 12, 12, 14, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7]) = true := by decide +kernel
theorem seed139 : SeedOK 29 9 13 5 9 (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 11, 13, 12, 14, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12, 10, 11, 9, 9]) = true := by decide +kernel
theorem seed140 : SeedOK 31 9 15 6 9 (PathAudit.seq [6, 7, 7, 8, 8, 10, 10, 9, 13, 11, 14, 13, 15, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 11, 12, 9]) = true := by decide +kernel
theorem seed141 : SeedOK 33 9 17 7 9 (PathAudit.seq [7, 8, 10, 11, 8, 9, 11, 12, 12, 10, 15, 13, 13, 14, 16, 15, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 9]) = true := by decide +kernel
theorem seed142 : SeedOK 23 9 7 6 5 (PathAudit.seq [6, 10, 11, 9, 10, 8, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 8, 6, 7, 5, 5]) = true := by decide +kernel
theorem seed143 : SeedOK 29 9 12 5 9 (PathAudit.seq [5, 5, 6, 6, 7, 7, 12, 12, 13, 13, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 11, 11, 10, 10, 8, 8, 9]) = true := by decide +kernel
theorem seed144 : SeedOK 31 9 14 5 10 (PathAudit.seq [5, 5, 6, 6, 7, 7, 8, 12, 13, 13, 14, 14, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 12, 11, 11, 10, 9, 8, 10]) = true := by decide +kernel
theorem seed145 : SeedOK 33 9 16 5 11 (PathAudit.seq [5, 5, 6, 6, 7, 7, 8, 10, 13, 13, 14, 14, 15, 15, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 12, 12, 10, 11, 9, 8, 11]) = true := by decide +kernel
theorem seed146 : SeedOK 30 9 13 7 7 (PathAudit.seq [7, 10, 9, 9, 11, 11, 10, 13, 12, 12, 14, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 8, 7]) = true := by decide +kernel
theorem seed147 : SeedOK 32 9 15 7 8 (PathAudit.seq [7, 10, 10, 9, 9, 12, 12, 11, 11, 14, 13, 13, 15, 15, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 8, 8]) = true := by decide +kernel
theorem seed148 : SeedOK 34 9 17 8 8 (PathAudit.seq [8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 14, 14, 15, 15, 16, 16, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8]) = true := by decide +kernel
theorem seed149 : SeedOK 24 9 7 6 5 (PathAudit.seq [6, 6, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 10, 9, 7, 8, 5, 5]) = true := by decide +kernel
theorem seed150 : SeedOK 30 9 12 7 7 (PathAudit.seq [7, 8, 11, 11, 10, 10, 13, 12, 12, 14, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 9, 9, 7]) = true := by decide +kernel
theorem seed151 : SeedOK 32 9 14 5 10 (PathAudit.seq [5, 6, 10, 8, 11, 11, 12, 13, 13, 14, 14, 15, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 7, 8, 12, 9, 5, 7, 10]) = true := by decide +kernel
theorem seed152 : SeedOK 29 9 11 6 8 (PathAudit.seq [6, 7, 7, 8, 13, 11, 11, 12, 14, 13, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 10, 10, 9, 9, 8]) = true := by decide +kernel
theorem seed153 : SeedOK 31 9 13 7 8 (PathAudit.seq [7, 8, 11, 11, 10, 10, 13, 13, 12, 12, 15, 14, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 9, 9, 8]) = true := by decide +kernel
theorem seed154 : SeedOK 33 9 15 6 10 (PathAudit.seq [6, 7, 7, 8, 8, 9, 9, 10, 13, 12, 16, 15, 15, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 14, 13, 11, 11, 10]) = true := by decide +kernel
theorem seed155 : SeedOK 23 9 5 6 5 (PathAudit.seq [6, 9, 11, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 10, 8, 8, 6, 7, 5, 5]) = true := by decide +kernel
theorem seed156 : SeedOK 29 9 10 5 9 (PathAudit.seq [5, 5, 6, 10, 12, 12, 13, 13, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 7, 7, 6, 11, 8, 10, 11, 9]) = true := by decide +kernel
theorem seed157 : SeedOK 31 9 12 7 8 (PathAudit.seq [7, 7, 10, 11, 12, 10, 14, 12, 13, 14, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 9, 11, 8, 8]) = true := by decide +kernel
theorem seed158 : SeedOK 33 9 14 5 11 (PathAudit.seq [5, 5, 6, 6, 7, 11, 13, 13, 14, 14, 15, 15, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 10, 12, 7, 8, 8, 9, 12, 11]) = true := by decide +kernel
theorem seed159 : SeedOK 30 9 11 7 7 (PathAudit.seq [7, 9, 11, 11, 10, 13, 12, 12, 14, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 9, 10, 8, 7]) = true := by decide +kernel
theorem seed160 : SeedOK 32 9 13 7 8 (PathAudit.seq [7, 9, 11, 12, 10, 11, 13, 14, 12, 13, 15, 15, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 8, 10, 9, 8]) = true := by decide +kernel
theorem seed161 : SeedOK 34 9 15 8 8 (PathAudit.seq [8, 11, 11, 10, 10, 13, 13, 12, 12, 15, 14, 14, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 9, 8]) = true := by decide +kernel
theorem seed162 : SeedOK 24 9 5 6 5 (PathAudit.seq [6, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 10, 9, 8, 7, 7, 6, 5, 5]) = true := by decide +kernel
theorem seed163 : SeedOK 32 9 12 5 10 (PathAudit.seq [5, 8, 11, 11, 12, 13, 13, 14, 14, 15, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 7, 10, 6, 9, 12, 8, 10]) = true := by decide +kernel
theorem seed164 : SeedOK 34 9 14 5 11 (PathAudit.seq [5, 7, 9, 12, 11, 13, 13, 14, 14, 15, 15, 16, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 12, 10, 10, 8, 7, 6, 8, 11]) = true := by decide +kernel
theorem seed165 : SeedOK 24 9 4 6 5 (PathAudit.seq [6, 7, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 9, 11, 11, 10, 8, 7, 5]) = true := by decide +kernel
theorem seed166 : SeedOK 31 9 11 7 8 (PathAudit.seq [7, 8, 10, 12, 13, 11, 12, 14, 15, 13, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 9, 10, 11, 9, 8]) = true := by decide +kernel
theorem seed167 : SeedOK 33 9 13 6 10 (PathAudit.seq [6, 7, 7, 8, 8, 9, 9, 10, 13, 13, 15, 12, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 14, 15, 16, 14, 11, 11, 10]) = true := by decide +kernel
theorem seed168 : SeedOK 23 9 3 6 5 (PathAudit.seq [6, 9, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 10, 10, 11, 8, 8, 6, 7, 5, 5]) = true := by decide +kernel
theorem seed169 : SeedOK 33 9 12 6 10 (PathAudit.seq [6, 6, 7, 7, 8, 12, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 11, 13, 12, 10, 13, 8, 9, 9, 10]) = true := by decide +kernel
theorem seed170 : SeedOK 35 9 14 8 9 (PathAudit.seq [8, 8, 11, 12, 14, 11, 13, 14, 16, 13, 15, 16, 17, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 10, 12, 9, 9]) = true := by decide +kernel
theorem seed171 : SeedOK 25 9 4 7 5 (PathAudit.seq [7, 8, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 7, 10, 11, 12, 10, 8, 6, 6, 5, 5]) = true := by decide +kernel
theorem seed172 : SeedOK 34 9 13 8 8 (PathAudit.seq [8, 10, 12, 13, 11, 12, 14, 15, 13, 14, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 10, 11, 9, 8]) = true := by decide +kernel
theorem seed173 : SeedOK 35 9 13 6 11 (PathAudit.seq [6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 13, 13, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 16, 16, 17, 14, 14, 15, 15, 12, 11]) = true := by decide +kernel
theorem seed174 : SeedOK 25 9 3 7 5 (PathAudit.seq [7, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 9, 12, 11, 11, 8, 8, 7, 6, 6, 5]) = true := by decide +kernel
theorem seed175 : SeedOK 25 9 2 7 5 (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 11, 12, 10, 11, 8, 10, 7, 8, 6, 6, 5, 5]) = true := by decide +kernel
theorem seed176 : SeedOK 26 9 3 7 5 (PathAudit.seq [7, 9, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 11, 12, 12, 10, 10, 11, 6, 7, 8, 6, 5, 5]) = true := by decide +kernel
theorem seed177 : SeedOK 26 9 2 7 5 (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) = true := by decide +kernel
theorem seed178 : SeedOK 27 9 3 8 5 (PathAudit.seq [8, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 11, 13, 12, 11, 10, 12, 8, 6, 7, 9, 6, 5]) = true := by decide +kernel
theorem seed179 : SeedOK 27 9 2 7 6 (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 12, 13, 11, 12, 8, 9, 10, 11, 7, 8, 5, 5, 6, 6]) = true := by decide +kernel
theorem seed180 : SeedOK 28 9 3 8 5 (PathAudit.seq [8, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 11, 12, 12, 13, 13, 9, 7, 8, 10, 7, 6, 6, 5, 5]) = true := by decide +kernel
theorem seed181 : SeedOK 28 9 2 7 6 (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 13, 13, 12, 12, 11, 8, 10, 11, 9, 7, 8, 5, 6, 6]) = true := by decide +kernel
theorem seed182 : SeedOK 29 9 3 8 6 (PathAudit.seq [8, 11, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 10, 12, 13, 13, 14, 10, 11, 9, 9, 8, 7, 7, 6]) = true := by decide +kernel
theorem seed183 : SeedOK 29 9 2 8 6 (PathAudit.seq [8, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 14, 13, 13, 12, 12, 8, 11, 11, 10, 7, 9, 6, 7, 5, 6]) = true := by decide +kernel
theorem seed184 : SeedOK 30 9 3 8 6 (PathAudit.seq [8, 11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 10, 13, 14, 14, 12, 12, 13, 8, 9, 9, 7, 7, 6, 6]) = true := by decide +kernel
theorem seed185 : SeedOK 30 9 2 7 7 (PathAudit.seq [7, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 14, 14, 13, 13, 12, 11, 9, 12, 10, 9, 8, 8, 6, 6, 7]) = true := by decide +kernel
theorem seed186 : SeedOK 31 9 2 9 6 (PathAudit.seq [9, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 12, 14, 15, 13, 14, 10, 11, 12, 13, 9, 10, 8, 8, 7, 7, 6, 6]) = true := by decide +kernel
theorem seed187 : SeedOK 32 9 2 7 8 (PathAudit.seq [7, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 7, 10, 15, 15, 14, 14, 13, 13, 11, 12, 10, 11, 9, 9, 6, 8, 8]) = true := by decide +kernel
theorem seed188 : SeedOK 33 9 2 6 10 (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 15, 16, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 10]) = true := by decide +kernel
theorem seed189 : SeedOK 34 9 2 11 5 (PathAudit.seq [11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 15, 16, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 9, 8, 8, 7, 7, 6, 6, 5]) = true := by decide +kernel
theorem seed190 : SeedOK 35 9 2 11 6 (PathAudit.seq [11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 16, 16, 17, 14, 14, 15, 15, 12, 12, 13, 13, 10, 10, 9, 9, 8, 8, 7, 7, 6, 6]) = true := by decide +kernel
theorem seed191 : SeedOK 36 9 2 7 10 (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 17, 17, 16, 16, 15, 15, 14, 14, 13, 12, 12, 11, 11, 10]) = true := by decide +kernel
theorem seed192 : SeedOK 37 9 2 7 11 (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 18, 17, 17, 16, 16, 15, 15, 14, 14, 12, 13, 11, 12, 10, 11]) = true := by decide +kernel
theorem seed193 : SeedOK 38 9 2 7 11 (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 12, 12, 13, 10, 11, 11]) = true := by decide +kernel
theorem seed194 : SeedOK 39 9 2 7 12 (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 13, 12, 14, 10, 11, 11, 12]) = true := by decide +kernel
theorem seed195 : SeedOK 40 9 2 7 12 (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 11, 13, 14, 12, 10, 11, 12]) = true := by decide +kernel
theorem row0_0 (l r : Nat) (h : l=0) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 10 0 0 4 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed1 <;> omega
theorem row0_1 (l r : Nat) (h : l=1) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h18 : r=l+17
    · apply useBlock 29 1 9 5 ((l-1)/2) ((r-18)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 13, 14, 12, 13, 11, 12, 10, 11, 9, 10, 8, 8, 7, 7, 6, 6, 5, 5]) seed2 <;> omega
    by_cases h20 : r=l+19
    · apply useBlock 31 1 9 6 ((l-1)/2) ((r-20)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 10, 7, 7, 8, 8, 5, 5, 6, 6]) seed3 <;> omega
    by_cases h22 : r=l+21
    · apply useBlock 33 1 9 7 ((l-1)/2) ((r-22)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 8, 8, 10, 5, 5, 6, 6, 7, 7]) seed4 <;> omega
    by_cases h24 : r=l+23
    · apply useBlock 35 1 9 8 ((l-1)/2) ((r-24)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 8, 10, 7, 7, 9, 6, 6, 5, 5, 8]) seed5 <;> omega
    by_cases h26 : r=l+25
    · apply useBlock 37 1 10 8 ((l-1)/2) ((r-26)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 10, 11, 9, 9, 8, 7, 7, 6, 6, 5, 11, 8]) seed6 <;> omega
    by_cases h28 : r=l+27
    · apply useBlock 39 1 9 10 ((l-1)/2) ((r-28)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 9, 11, 8, 8, 10, 7, 7, 6, 6, 5, 5, 10]) seed7 <;> omega
    by_cases h30 : r=l+29
    · apply useBlock 41 1 9 11 ((l-1)/2) ((r-30)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 19, 20, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 11, 10, 10, 12, 6, 7, 9, 8, 7, 5, 5, 6, 8, 11]) seed8 <;> omega
    by_cases h32 : r=l+31
    · apply useBlock 43 1 9 12 ((l-1)/2) ((r-32)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 20, 21, 19, 20, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 10, 11, 11, 8, 9, 7, 7, 6, 6, 5, 5, 10, 8, 12]) seed9 <;> omega
    by_cases h34 : r=l+33
    · apply useBlock 45 1 9 13 ((l-1)/2) ((r-34)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 21, 22, 20, 21, 19, 20, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 6, 6, 5, 5, 13]) seed10 <;> omega
    by_cases h36 : r=l+35
    · apply useBlock 47 1 9 14 ((l-1)/2) ((r-36)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 21, 23, 22, 21, 20, 22, 18, 20, 19, 18, 17, 19, 15, 17, 16, 15, 14, 16, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 6, 6, 5, 5, 13, 13, 14]) seed11 <;> omega
    apply useBlock 29 1 9 5 ((l-1)/2) ((r-18)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 13, 14, 12, 13, 11, 12, 10, 11, 9, 10, 8, 8, 7, 7, 6, 6, 5, 5]) seed2 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h19 : r=l+18
    · apply useBlock 30 1 9 5 ((l-1)/2) ((r-19)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 6, 6, 5, 5]) seed12 <;> omega
    by_cases h21 : r=l+20
    · apply useBlock 32 1 9 6 ((l-1)/2) ((r-21)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 8, 8, 9, 6, 7, 7, 5, 5, 6]) seed13 <;> omega
    by_cases h23 : r=l+22
    · apply useBlock 34 1 9 7 ((l-1)/2) ((r-23)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 8, 9, 10, 6, 7, 8, 6, 5, 5, 7]) seed14 <;> omega
    by_cases h25 : r=l+24
    · apply useBlock 36 1 9 8 ((l-1)/2) ((r-25)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 9, 10, 7, 7, 6, 6, 5, 5, 10, 8, 8]) seed15 <;> omega
    by_cases h27 : r=l+26
    · apply useBlock 38 1 9 9 ((l-1)/2) ((r-27)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 10, 10, 8, 8, 11, 6, 7, 7, 5, 5, 6, 9]) seed16 <;> omega
    by_cases h29 : r=l+28
    · apply useBlock 40 1 9 10 ((l-1)/2) ((r-29)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 9, 11, 11, 8, 8, 10, 7, 7, 6, 6, 5, 5, 10]) seed17 <;> omega
    by_cases h31 : r=l+30
    · apply useBlock 42 1 9 11 ((l-1)/2) ((r-31)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 11, 10, 12, 8, 10, 9, 8, 7, 7, 6, 6, 5, 5, 11]) seed18 <;> omega
    by_cases h33 : r=l+32
    · apply useBlock 44 1 9 12 ((l-1)/2) ((r-33)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 11, 12, 10, 11, 9, 10, 8, 8, 7, 7, 6, 6, 5, 5, 12]) seed19 <;> omega
    by_cases h35 : r=l+34
    · apply useBlock 46 1 9 13 ((l-1)/2) ((r-35)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 21, 22, 22, 20, 20, 21, 18, 19, 19, 17, 17, 18, 15, 16, 16, 14, 14, 15, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 6, 6, 5, 5, 13, 13]) seed20 <;> omega
    by_cases h37 : r=l+36
    · apply useBlock 48 1 10 13 ((l-1)/2) ((r-37)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 23, 23, 22, 22, 21, 21, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 12, 13, 14, 9, 11, 8, 10, 12, 9, 7, 8, 6, 7, 5, 6, 11, 13]) seed21 <;> omega
    apply useBlock 30 1 9 5 ((l-1)/2) ((r-19)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 6, 6, 5, 5]) seed12 <;> omega
theorem row0_2 (l r : Nat) (h : l=2) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h18 : r=l+16
    · apply useBlock 30 2 6 8 ((l-2)/2) ((r-18)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 14, 14, 13, 13, 12, 12, 10, 11, 9, 10, 8]) seed22 <;> omega
    by_cases h20 : r=l+18
    · apply useBlock 32 2 5 10 ((l-2)/2) ((r-20)/2) (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 8, 7, 9, 8, 10, 10]) seed23 <;> omega
    by_cases h22 : r=l+20
    · apply useBlock 34 2 5 11 ((l-2)/2) ((r-22)/2) (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 10, 10, 8, 9, 7, 8, 11]) seed24 <;> omega
    by_cases h24 : r=l+22
    · apply useBlock 36 2 5 12 ((l-2)/2) ((r-24)/2) (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 16, 17, 17, 15, 15, 16, 13, 13, 14, 14, 11, 10, 10, 8, 9, 7, 8, 11, 12, 12]) seed25 <;> omega
    apply useBlock 24 2 6 5 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 11, 11, 10, 10, 8, 9, 7, 7, 6, 5, 5]) seed26 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h17 : r=l+15
    · apply useBlock 29 2 5 9 ((l-2)/2) ((r-17)/2) (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 13, 13, 14, 11, 12, 12, 10, 10, 11, 7, 8, 8, 9]) seed27 <;> omega
    by_cases h19 : r=l+17
    · apply useBlock 31 2 5 10 ((l-2)/2) ((r-19)/2) (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 15, 14, 14, 13, 13, 12, 12, 11, 11, 8, 9, 7, 8, 10, 10]) seed28 <;> omega
    by_cases h21 : r=l+19
    · apply useBlock 33 2 5 11 ((l-2)/2) ((r-21)/2) (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 10, 10, 9, 8, 8, 7, 11]) seed29 <;> omega
    by_cases h23 : r=l+21
    · apply useBlock 35 2 5 12 ((l-2)/2) ((r-23)/2) (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 16, 16, 17, 14, 15, 15, 13, 13, 14, 11, 10, 10, 9, 8, 8, 7, 11, 12, 12]) seed30 <;> omega
    by_cases h25 : r=l+23
    · apply useBlock 37 2 6 12 ((l-2)/2) ((r-25)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 10, 13, 12, 10, 8, 11, 9, 12]) seed31 <;> omega
    apply useBlock 27 2 5 8 ((l-2)/2) ((r-15)/2) (PathAudit.seq [5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 13, 12, 12, 11, 11, 10, 10, 8, 9, 7, 8]) seed32 <;> omega
theorem row0_3 (l r : Nat) (h : l=3) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h16 : r=l+13
    · apply useBlock 29 3 5 9 ((l-3)/2) ((r-16)/2) (PathAudit.seq [5, 6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 13, 14, 12, 13, 11, 12, 10, 11, 8, 6, 7, 8, 9, 9]) seed33 <;> omega
    by_cases h18 : r=l+15
    · apply useBlock 31 3 5 10 ((l-3)/2) ((r-18)/2) (PathAudit.seq [5, 5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 15, 14, 14, 13, 13, 12, 12, 11, 8, 9, 11, 10, 6, 6, 7, 8, 10]) seed34 <;> omega
    by_cases h20 : r=l+17
    · apply useBlock 33 3 5 11 ((l-3)/2) ((r-20)/2) (PathAudit.seq [5, 6, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 8, 6, 7, 8, 9, 9, 10, 11]) seed35 <;> omega
    apply useBlock 23 3 5 6 ((l-3)/2) ((r-10)/2) (PathAudit.seq [5, 5, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 11, 10, 10, 9, 8, 8, 7, 6, 6]) seed36 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h17 : r=l+14
    · apply useBlock 30 3 5 9 ((l-3)/2) ((r-17)/2) (PathAudit.seq [5, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 12, 11, 14, 14, 13, 13, 11, 10, 9, 9]) seed37 <;> omega
    by_cases h19 : r=l+16
    · apply useBlock 32 3 5 10 ((l-3)/2) ((r-19)/2) (PathAudit.seq [5, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 13, 15, 15, 14, 12, 11, 14, 13, 11, 9, 9, 10]) seed38 <;> omega
    by_cases h21 : r=l+18
    · apply useBlock 34 3 5 11 ((l-3)/2) ((r-21)/2) (PathAudit.seq [5, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 10, 16, 16, 15, 15, 14, 14, 13, 12, 12, 9, 11, 11]) seed39 <;> omega
    by_cases h23 : r=l+20
    · apply useBlock 36 3 5 12 ((l-3)/2) ((r-23)/2) (PathAudit.seq [5, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 9, 9, 11, 10, 12, 11, 17, 17, 16, 16, 15, 15, 14, 13, 13, 12]) seed40 <;> omega
    apply useBlock 24 3 6 5 ((l-3)/2) ((r-11)/2) (PathAudit.seq [6, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 10, 11, 11, 9, 8, 7, 7, 6, 5, 5]) seed41 <;> omega
theorem row0_4 (l r : Nat) (h : l=4) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h16 : r=l+12
    · apply useBlock 30 4 6 8 ((l-4)/2) ((r-16)/2) (PathAudit.seq [6, 10, 12, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 11, 9, 10, 14, 14, 13, 13, 12, 9, 8]) seed42 <;> omega
    by_cases h18 : r=l+14
    · apply useBlock 32 4 5 10 ((l-4)/2) ((r-18)/2) (PathAudit.seq [5, 13, 13, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 8, 7, 9, 8, 11, 14, 14, 15, 15, 12, 12, 11, 10, 10]) seed43 <;> omega
    apply useBlock 22 4 5 5 ((l-4)/2) ((r-8)/2) (PathAudit.seq [5, 6, 8, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 7, 9, 10, 10, 8, 7, 5]) seed44 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h15 : r=l+11
    · apply useBlock 29 4 5 9 ((l-4)/2) ((r-15)/2) (PathAudit.seq [5, 11, 13, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 8, 7, 12, 13, 14, 12, 11, 10, 10, 8, 9]) seed45 <;> omega
    by_cases h17 : r=l+13
    · apply useBlock 31 4 7 8 ((l-4)/2) ((r-17)/2) (PathAudit.seq [7, 9, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 7, 12, 13, 15, 14, 13, 11, 11, 10, 10, 8, 9, 6, 8]) seed46 <;> omega
    by_cases h19 : r=l+15
    · apply useBlock 33 4 7 9 ((l-4)/2) ((r-19)/2) (PathAudit.seq [7, 9, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 12, 14, 15, 15, 16, 12, 13, 11, 11, 10, 10, 8, 9]) seed47 <;> omega
    by_cases h21 : r=l+17
    · apply useBlock 35 4 6 11 ((l-4)/2) ((r-21)/2) (PathAudit.seq [6, 14, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 8, 10, 9, 14, 15, 17, 16, 15, 13, 13, 12, 12, 10, 11]) seed48 <;> omega
    apply useBlock 23 4 6 5 ((l-4)/2) ((r-9)/2) (PathAudit.seq [6, 6, 9, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 7, 10, 10, 11, 8, 8, 5, 5]) seed49 <;> omega
theorem row0_5 (l r : Nat) (h : l=5) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h14 : r=l+9
    · apply useBlock 29 5 5 9 ((l-5)/2) ((r-14)/2) (PathAudit.seq [5, 6, 6, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 10, 12, 12, 13, 13, 14, 9, 11, 8, 7, 7, 9]) seed50 <;> omega
    by_cases h16 : r=l+11
    · apply useBlock 31 5 6 9 ((l-5)/2) ((r-16)/2) (PathAudit.seq [6, 7, 7, 8, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 10, 14, 15, 13, 14, 12, 13, 10, 11, 11, 8, 9, 9]) seed51 <;> omega
    by_cases h18 : r=l+13
    · apply useBlock 33 5 7 9 ((l-5)/2) ((r-18)/2) (PathAudit.seq [7, 8, 8, 11, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 10, 13, 13, 15, 16, 14, 15, 12, 12, 10, 11, 9, 9]) seed52 <;> omega
    apply useBlock 23 5 5 6 ((l-5)/2) ((r-8)/2) (PathAudit.seq [5, 5, 7, 6, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 11, 10, 10, 9, 8, 8, 6]) seed53 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h15 : r=l+10
    · apply useBlock 30 5 5 9 ((l-5)/2) ((r-15)/2) (PathAudit.seq [5, 8, 12, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 11, 11, 13, 14, 14, 12, 9, 10, 8, 7, 7, 9]) seed54 <;> omega
    by_cases h17 : r=l+12
    · apply useBlock 32 5 5 10 ((l-5)/2) ((r-17)/2) (PathAudit.seq [5, 9, 13, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 12, 14, 15, 15, 13, 12, 11, 9, 8, 8, 7, 11, 10]) seed55 <;> omega
    by_cases h19 : r=l+14
    · apply useBlock 34 5 5 11 ((l-5)/2) ((r-19)/2) (PathAudit.seq [5, 12, 14, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 13, 14, 16, 16, 15, 13, 11, 9, 9, 10, 12, 11]) seed56 <;> omega
    apply useBlock 24 5 5 6 ((l-5)/2) ((r-9)/2) (PathAudit.seq [5, 5, 6, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 10, 11, 11, 9, 8, 7, 7, 6]) seed57 <;> omega
theorem row0_6 (l r : Nat) (h : l=6) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h14 : r=l+8
    · apply useBlock 30 6 6 8 ((l-6)/2) ((r-14)/2) (PathAudit.seq [6, 10, 11, 12, 13, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 10, 9, 9, 13, 14, 14, 12, 8]) seed58 <;> omega
    by_cases h16 : r=l+10
    · apply useBlock 32 6 5 10 ((l-6)/2) ((r-16)/2) (PathAudit.seq [5, 11, 11, 13, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 8, 7, 12, 14, 15, 15, 13, 12, 9, 8, 10, 10]) seed59 <;> omega
    apply useBlock 22 6 5 5 ((l-6)/2) ((r-6)/2) (PathAudit.seq [5, 6, 8, 10, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 7, 9, 8, 7, 5]) seed60 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h13 : r=l+7
    · apply useBlock 29 6 6 8 ((l-6)/2) ((r-13)/2) (PathAudit.seq [6, 8, 13, 13, 14, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 11, 12, 12, 10, 10, 9, 9, 7, 8]) seed61 <;> omega
    by_cases h15 : r=l+9
    · apply useBlock 31 6 7 8 ((l-6)/2) ((r-15)/2) (PathAudit.seq [7, 7, 10, 10, 13, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 9, 12, 12, 15, 14, 14, 11, 11, 8, 8]) seed62 <;> omega
    by_cases h17 : r=l+11
    · apply useBlock 33 6 7 9 ((l-6)/2) ((r-17)/2) (PathAudit.seq [7, 7, 8, 10, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 10, 12, 14, 15, 16, 14, 13, 11, 12, 9, 11, 8, 9]) seed63 <;> omega
    by_cases h19 : r=l+13
    · apply useBlock 35 6 6 11 ((l-6)/2) ((r-19)/2) (PathAudit.seq [6, 6, 7, 14, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 9, 9, 14, 15, 17, 16, 15, 13, 13, 12, 12, 10, 10, 7, 8, 8, 11]) seed64 <;> omega
    apply useBlock 23 6 6 5 ((l-6)/2) ((r-7)/2) (PathAudit.seq [6, 6, 9, 10, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 7, 10, 8, 8, 5, 5]) seed65 <;> omega
theorem row0_7 (l r : Nat) (h : l=7) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h12 : r=l+5
    · apply useBlock 29 7 6 8 ((l-7)/2) ((r-12)/2) (PathAudit.seq [6, 7, 7, 8, 9, 12, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 10, 9, 11, 11, 14, 13, 13, 10, 8]) seed66 <;> omega
    by_cases h14 : r=l+7
    · apply useBlock 31 7 8 7 ((l-7)/2) ((r-14)/2) (PathAudit.seq [8, 9, 11, 12, 15, 14, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 9, 10, 12, 13, 13, 11, 10, 8, 7]) seed67 <;> omega
    by_cases h16 : r=l+9
    · apply useBlock 33 7 6 10 ((l-7)/2) ((r-16)/2) (PathAudit.seq [6, 7, 7, 8, 8, 13, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 11, 12, 14, 14, 15, 15, 16, 11, 13, 9, 9, 10, 10]) seed68 <;> omega
    apply useBlock 23 7 5 6 ((l-7)/2) ((r-6)/2) (PathAudit.seq [5, 6, 8, 10, 11, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 8, 9, 7, 6]) seed69 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h13 : r=l+6
    · apply useBlock 30 7 5 9 ((l-7)/2) ((r-13)/2) (PathAudit.seq [5, 12, 13, 13, 14, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7, 7, 8, 8, 12, 11, 11, 10, 9, 9]) seed70 <;> omega
    by_cases h15 : r=l+8
    · apply useBlock 32 7 7 8 ((l-7)/2) ((r-15)/2) (PathAudit.seq [7, 7, 10, 14, 15, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 12, 13, 14, 12, 11, 11, 9, 10, 8, 8]) seed71 <;> omega
    by_cases h17 : r=l+10
    · apply useBlock 34 7 7 9 ((l-7)/2) ((r-17)/2) (PathAudit.seq [7, 11, 13, 15, 16, 16, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 8, 8, 9, 13, 12, 14, 15, 12, 11, 10, 10, 9]) seed72 <;> omega
    apply useBlock 24 7 5 6 ((l-7)/2) ((r-7)/2) (PathAudit.seq [5, 7, 8, 11, 11, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 9, 9, 7, 6]) seed73 <;> omega
theorem row0_8 (l r : Nat) (h : l=8) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h12 : r=l+4
    · apply useBlock 30 8 7 7 ((l-8)/2) ((r-12)/2) (PathAudit.seq [7, 8, 10, 11, 14, 14, 13, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 9, 11, 12, 12, 10, 9, 7]) seed74 <;> omega
    by_cases h14 : r=l+6
    · apply useBlock 32 8 5 10 ((l-8)/2) ((r-14)/2) (PathAudit.seq [5, 11, 11, 13, 15, 15, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 8, 7, 12, 14, 13, 12, 9, 8, 10, 10]) seed75 <;> omega
    apply useBlock 22 8 5 5 ((l-8)/2) ((r-4)/2) (PathAudit.seq [5, 6, 9, 8, 8, 10, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 7, 7, 5]) seed76 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h11 : r=l+3
    · apply useBlock 29 8 5 9 ((l-8)/2) ((r-11)/2) (PathAudit.seq [5, 5, 12, 12, 13, 13, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 8, 11, 11, 10, 10, 8, 6, 6, 7, 9]) seed77 <;> omega
    by_cases h13 : r=l+5
    · apply useBlock 31 8 6 9 ((l-8)/2) ((r-13)/2) (PathAudit.seq [6, 6, 11, 13, 14, 14, 15, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 12, 13, 10, 12, 9, 10, 8, 7, 7, 9]) seed78 <;> omega
    by_cases h15 : r=l+7
    · apply useBlock 33 8 6 10 ((l-8)/2) ((r-15)/2) (PathAudit.seq [6, 6, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 8, 9, 13, 13, 12, 12, 11, 10, 9, 7, 7, 8, 10]) seed79 <;> omega
    by_cases h17 : r=l+9
    · apply useBlock 35 8 9 8 ((l-8)/2) ((r-17)/2) (PathAudit.seq [9, 9, 12, 12, 15, 16, 17, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 10, 13, 13, 16, 14, 14, 11, 11, 8, 8]) seed80 <;> omega
    apply useBlock 23 8 6 5 ((l-8)/2) ((r-5)/2) (PathAudit.seq [6, 6, 10, 8, 9, 10, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 7, 8, 5, 5]) seed81 <;> omega
theorem row0_9 (l r : Nat) (h : l=9) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h10 : r=l+1
    · apply useBlock 29 9 5 9 ((l-9)/2) ((r-10)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 13, 12, 14, 13, 11, 10, 12, 11, 9]) seed82 <;> omega
    apply useBlock 19 9 5 4 ((l-9)/2) ((r-0)/2) (PathAudit.seq [5, 5, 6, 6, 7, 7, 8, 8, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) seed83 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h11 : r=l+2
    · apply useBlock 30 9 6 8 ((l-9)/2) ((r-11)/2) (PathAudit.seq [6, 9, 13, 12, 11, 13, 14, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 7, 7, 10, 11, 9, 10, 8, 8]) seed84 <;> omega
    by_cases h13 : r=l+4
    · apply useBlock 32 9 10 5 ((l-9)/2) ((r-13)/2) (PathAudit.seq [10, 12, 13, 13, 14, 14, 15, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 11, 12, 9, 11, 8, 8, 10, 7, 7, 6, 6, 5, 5]) seed85 <;> omega
    apply useBlock 22 9 5 5 ((l-9)/2) ((r-3)/2) (PathAudit.seq [5, 8, 8, 7, 7, 10, 10, 9, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 6, 5]) seed86 <;> omega
theorem row0_10 (l r : Nat) (h : l=10) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h10 : r=l+0
    · apply useBlock 30 10 7 7 ((l-10)/2) ((r-10)/2) (PathAudit.seq [7, 8, 10, 12, 13, 11, 12, 14, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 9, 11, 10, 9, 7]) seed87 <;> omega
    apply useBlock 10 0 0 4 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h11 : r=l+1
    · apply useBlock 31 10 7 8 ((l-10)/2) ((r-11)/2) (PathAudit.seq [7, 7, 10, 10, 14, 12, 13, 14, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 9, 12, 11, 11, 8, 8]) seed88 <;> omega
    by_cases h13 : r=l+3
    · apply useBlock 33 10 6 10 ((l-10)/2) ((r-13)/2) (PathAudit.seq [6, 6, 7, 12, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 9, 9, 13, 10, 11, 13, 12, 8, 8, 7, 10]) seed89 <;> omega
    apply useBlock 23 10 5 6 ((l-10)/2) ((r-3)/2) (PathAudit.seq [5, 5, 9, 8, 8, 7, 11, 10, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 6, 6]) seed90 <;> omega
theorem row0_11 (l r : Nat) (h : l=11) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h12 : r=l+1
    · apply useBlock 33 11 5 11 ((l-11)/2) ((r-12)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11]) seed91 <;> omega
    apply useBlock 21 11 6 4 ((l-11)/2) ((r-0)/2) (PathAudit.seq [6, 6, 5, 5, 8, 8, 7, 7, 10, 9, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) seed92 <;> omega
  · have hz : r%2=1 := by omega
    by_cases h11 : r=l+0
    · apply useBlock 32 11 7 8 ((l-11)/2) ((r-11)/2) (PathAudit.seq [7, 9, 10, 13, 13, 12, 12, 15, 15, 14, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 8, 10, 11, 11, 9, 8]) seed93 <;> omega
    apply useBlock 22 11 5 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed94 <;> omega
theorem row0_12 (l r : Nat) (h : l=12) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    by_cases h12 : r=l+0
    · apply useBlock 34 12 5 11 ((l-12)/2) ((r-12)/2) (PathAudit.seq [5, 12, 11, 13, 13, 14, 14, 15, 15, 16, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 8, 7, 9, 10, 12, 8, 10, 11]) seed95 <;> omega
    apply useBlock 10 0 0 4 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) seed0 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 23 12 5 6 ((l-12)/2) ((r-1)/2) (PathAudit.seq [5, 6, 8, 5, 7, 8, 10, 7, 9, 10, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed96 <;> omega
theorem row0_13 (l r : Nat) (h : l=13) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-2)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed97 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 24 13 5 6 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 9, 10, 7, 6, 5, 7, 8, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed98 <;> omega
theorem row0_14 (l r : Nat) (h : l=14) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 26 14 5 7 ((l-14)/2) ((r-2)/2) (PathAudit.seq [5, 5, 6, 6, 7, 8, 8, 10, 9, 11, 11, 12, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 7]) seed99 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 25 14 5 7 ((l-14)/2) ((r-1)/2) (PathAudit.seq [5, 5, 10, 10, 8, 6, 6, 7, 9, 8, 11, 11, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7]) seed100 <;> omega
theorem row0_15 (l r : Nat) (h : l=15) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 27 15 5 8 ((l-15)/2) ((r-2)/2) (PathAudit.seq [5, 6, 6, 8, 7, 10, 9, 7, 11, 9, 12, 11, 13, 12, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8]) seed101 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 26 15 5 7 ((l-15)/2) ((r-1)/2) (PathAudit.seq [5, 5, 8, 6, 6, 10, 7, 8, 10, 9, 11, 11, 12, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7]) seed102 <;> omega
theorem row0_16 (l r : Nat) (h : l=16) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 28 16 5 8 ((l-16)/2) ((r-2)/2) (PathAudit.seq [5, 6, 10, 7, 8, 5, 7, 11, 9, 10, 11, 12, 12, 13, 13, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 8]) seed103 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 27 16 5 8 ((l-16)/2) ((r-1)/2) (PathAudit.seq [5, 5, 6, 8, 7, 6, 11, 7, 9, 10, 10, 11, 12, 12, 13, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8]) seed104 <;> omega
theorem row0_17 (l r : Nat) (h : l=17) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 29 17 5 9 ((l-17)/2) ((r-2)/2) (PathAudit.seq [5, 6, 6, 7, 12, 8, 7, 9, 8, 10, 11, 11, 13, 12, 14, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9]) seed105 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 28 17 5 8 ((l-17)/2) ((r-1)/2) (PathAudit.seq [5, 5, 6, 10, 7, 6, 8, 7, 11, 9, 10, 11, 12, 12, 13, 13, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8]) seed106 <;> omega
theorem row0_18 (l r : Nat) (h : l=18) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 30 18 6 8 ((l-18)/2) ((r-2)/2) (PathAudit.seq [6, 5, 7, 7, 8, 12, 9, 9, 10, 6, 11, 11, 12, 13, 13, 14, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8]) seed107 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 29 18 5 9 ((l-18)/2) ((r-1)/2) (PathAudit.seq [5, 5, 6, 6, 11, 7, 7, 8, 8, 11, 10, 10, 12, 12, 13, 13, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9]) seed108 <;> omega
theorem row0_19 (l r : Nat) (h : l=19) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 31 19 6 9 ((l-19)/2) ((r-2)/2) (PathAudit.seq [6, 11, 7, 6, 5, 7, 8, 8, 11, 9, 12, 10, 13, 12, 14, 13, 15, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9]) seed109 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 30 19 5 9 ((l-19)/2) ((r-1)/2) (PathAudit.seq [5, 5, 6, 6, 11, 7, 7, 8, 8, 11, 10, 10, 12, 12, 13, 13, 14, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9]) seed110 <;> omega
theorem row0_20 (l r : Nat) (h : l=20) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 32 20 5 10 ((l-20)/2) ((r-2)/2) (PathAudit.seq [5, 6, 7, 5, 9, 12, 8, 7, 10, 8, 11, 11, 12, 13, 13, 14, 14, 15, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 10]) seed111 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 31 20 5 10 ((l-20)/2) ((r-1)/2) (PathAudit.seq [5, 5, 6, 6, 7, 11, 8, 7, 9, 8, 12, 10, 11, 12, 13, 13, 14, 14, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10]) seed112 <;> omega
theorem row0_21 (l r : Nat) (h : l=21) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 33 21 5 11 ((l-21)/2) ((r-2)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 13, 9, 8, 10, 9, 11, 12, 12, 14, 13, 15, 14, 16, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 11]) seed113 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 32 21 5 10 ((l-21)/2) ((r-1)/2) (PathAudit.seq [5, 5, 6, 6, 7, 9, 8, 7, 12, 8, 10, 11, 11, 12, 13, 13, 14, 14, 15, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10]) seed114 <;> omega
theorem row0_22 (l r : Nat) (h : l=22) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 34 22 5 11 ((l-22)/2) ((r-2)/2) (PathAudit.seq [5, 5, 10, 7, 6, 6, 8, 8, 12, 10, 9, 12, 11, 13, 13, 14, 14, 15, 15, 16, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 11]) seed115 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 33 22 5 11 ((l-22)/2) ((r-1)/2) (PathAudit.seq [5, 5, 6, 6, 7, 7, 10, 8, 8, 12, 9, 10, 12, 11, 13, 13, 14, 14, 15, 15, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 11]) seed116 <;> omega
theorem row0_23 (l r : Nat) (h : l=23) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 35 23 5 12 ((l-23)/2) ((r-2)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 10, 9, 12, 11, 9, 13, 11, 14, 13, 15, 14, 16, 15, 17, 16, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12]) seed117 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 34 23 5 11 ((l-23)/2) ((r-1)/2) (PathAudit.seq [5, 5, 6, 6, 7, 7, 12, 12, 10, 8, 8, 9, 11, 10, 13, 13, 14, 14, 15, 15, 16, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 11]) seed118 <;> omega
theorem row0_24 (l r : Nat) (h : l=24) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 36 24 5 12 ((l-24)/2) ((r-2)/2) (PathAudit.seq [5, 5, 6, 8, 7, 6, 10, 7, 11, 10, 9, 13, 12, 11, 13, 14, 14, 15, 15, 16, 16, 17, 17, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 12]) seed119 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 35 24 5 12 ((l-24)/2) ((r-1)/2) (PathAudit.seq [5, 5, 6, 6, 7, 7, 8, 12, 13, 10, 9, 8, 10, 11, 11, 13, 14, 14, 15, 15, 16, 16, 17, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 12]) seed120 <;> omega
theorem row0_25 (l r : Nat) (h : l=25) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 37 25 5 13 ((l-25)/2) ((r-2)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 12, 10, 9, 11, 14, 12, 11, 13, 15, 14, 16, 15, 17, 16, 18, 17, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 13]) seed121 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 36 25 5 12 ((l-25)/2) ((r-1)/2) (PathAudit.seq [5, 5, 6, 6, 7, 7, 8, 9, 11, 8, 10, 11, 13, 10, 12, 13, 14, 14, 15, 15, 16, 16, 17, 17, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 12]) seed122 <;> omega
theorem row0_26 (l r : Nat) (h : l=26) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 38 26 5 13 ((l-26)/2) ((r-2)/2) (PathAudit.seq [5, 6, 8, 5, 7, 8, 10, 7, 9, 11, 11, 10, 13, 12, 12, 14, 14, 15, 15, 16, 16, 17, 17, 18, 18, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 13]) seed123 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 23 12 5 6 ((l-12)/2) ((r-1)/2) (PathAudit.seq [5, 6, 8, 5, 7, 8, 10, 7, 9, 10, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed96 <;> omega
theorem row0_27 (l r : Nat) (h : l=27) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 39 27 5 14 ((l-27)/2) ((r-2)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 11, 12, 10, 11, 13, 13, 12, 15, 14, 16, 15, 17, 16, 18, 17, 19, 18, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 14]) seed124 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 24 13 5 6 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 9, 10, 7, 6, 5, 7, 8, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed98 <;> omega
theorem row0_28 (l r : Nat) (h : l=28) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 40 28 5 14 ((l-28)/2) ((r-2)/2) (PathAudit.seq [5, 6, 8, 5, 7, 8, 10, 7, 9, 10, 11, 11, 12, 12, 13, 13, 14, 15, 15, 16, 16, 17, 17, 18, 18, 19, 19, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 14]) seed125 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 23 12 5 6 ((l-12)/2) ((r-1)/2) (PathAudit.seq [5, 6, 8, 5, 7, 8, 10, 7, 9, 10, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed96 <;> omega
theorem row0_29 (l r : Nat) (h : l=29) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-2)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed97 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 24 13 5 6 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 9, 10, 7, 6, 5, 7, 8, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed98 <;> omega
theorem row0_30 (l r : Nat) (h : l=30) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 26 14 5 7 ((l-14)/2) ((r-2)/2) (PathAudit.seq [5, 5, 6, 6, 7, 8, 8, 10, 9, 11, 11, 12, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 7]) seed99 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 23 12 5 6 ((l-12)/2) ((r-1)/2) (PathAudit.seq [5, 6, 8, 5, 7, 8, 10, 7, 9, 10, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed96 <;> omega
theorem row0_31 (l r : Nat) (h : l=31) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-2)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed97 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 24 13 5 6 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 9, 10, 7, 6, 5, 7, 8, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed98 <;> omega
theorem row0_32 (l r : Nat) (h : l=32) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 26 14 5 7 ((l-14)/2) ((r-2)/2) (PathAudit.seq [5, 5, 6, 6, 7, 8, 8, 10, 9, 11, 11, 12, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 7]) seed99 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 23 12 5 6 ((l-12)/2) ((r-1)/2) (PathAudit.seq [5, 6, 8, 5, 7, 8, 10, 7, 9, 10, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed96 <;> omega
theorem row0_33 (l r : Nat) (h : l=33) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-2)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed97 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 24 13 5 6 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 9, 10, 7, 6, 5, 7, 8, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed98 <;> omega
theorem row0_34 (l r : Nat) (h : l=34) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 26 14 5 7 ((l-14)/2) ((r-2)/2) (PathAudit.seq [5, 5, 6, 6, 7, 8, 8, 10, 9, 11, 11, 12, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 7]) seed99 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 23 12 5 6 ((l-12)/2) ((r-1)/2) (PathAudit.seq [5, 6, 8, 5, 7, 8, 10, 7, 9, 10, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed96 <;> omega
theorem row0_35 (l r : Nat) (h : l=35) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-2)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed97 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 24 13 5 6 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 9, 10, 7, 6, 5, 7, 8, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed98 <;> omega
theorem row0_36 (l r : Nat) (h : l=36) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 26 14 5 7 ((l-14)/2) ((r-2)/2) (PathAudit.seq [5, 5, 6, 6, 7, 8, 8, 10, 9, 11, 11, 12, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 7]) seed99 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 23 12 5 6 ((l-12)/2) ((r-1)/2) (PathAudit.seq [5, 6, 8, 5, 7, 8, 10, 7, 9, 10, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed96 <;> omega
theorem row0_37 (l r : Nat) (h : l=37) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-2)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed97 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 24 13 5 6 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 9, 10, 7, 6, 5, 7, 8, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed98 <;> omega
theorem row0_38 (l r : Nat) (h : l=38) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 26 14 5 7 ((l-14)/2) ((r-2)/2) (PathAudit.seq [5, 5, 6, 6, 7, 8, 8, 10, 9, 11, 11, 12, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 7]) seed99 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 23 12 5 6 ((l-12)/2) ((r-1)/2) (PathAudit.seq [5, 6, 8, 5, 7, 8, 10, 7, 9, 10, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed96 <;> omega
theorem row0_39 (l r : Nat) (h : l=39) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-2)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed97 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 24 13 5 6 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 9, 10, 7, 6, 5, 7, 8, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed98 <;> omega
theorem row0_40 (l r : Nat) (h : 40≤l ∧ l%2=0) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 26 14 5 7 ((l-14)/2) ((r-2)/2) (PathAudit.seq [5, 5, 6, 6, 7, 8, 8, 10, 9, 11, 11, 12, 12, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 7]) seed99 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 23 12 5 6 ((l-12)/2) ((r-1)/2) (PathAudit.seq [5, 6, 8, 5, 7, 8, 10, 7, 9, 10, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed96 <;> omega
theorem row0_41 (l r : Nat) (h : 40≤l ∧ l%2=1) (le : l≤r) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : r%2=0
  · have hz : r%2=0 := by omega
    apply useBlock 25 13 5 7 ((l-13)/2) ((r-2)/2) (PathAudit.seq [5, 6, 9, 7, 6, 8, 11, 9, 8, 10, 12, 11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7]) seed97 <;> omega
  · have hz : r%2=1 := by omega
    apply useBlock 24 13 5 6 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 9, 10, 7, 6, 5, 7, 8, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed98 <;> omega
theorem row1_0 (l r : Nat) (h : r=0) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 10 0 0 4 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 19 9 5 4 ((l-9)/2) ((r-0)/2) (PathAudit.seq [5, 5, 6, 6, 7, 7, 8, 8, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) seed83 <;> omega
theorem row1_1 (l r : Nat) (h : r=1) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h19 : l=r+18
    · apply useBlock 30 19 5 9 ((l-19)/2) ((r-1)/2) (PathAudit.seq [5, 5, 6, 6, 11, 7, 7, 8, 8, 11, 10, 10, 12, 12, 13, 13, 14, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9]) seed110 <;> omega
    by_cases h21 : l=r+20
    · apply useBlock 32 21 5 10 ((l-21)/2) ((r-1)/2) (PathAudit.seq [5, 5, 6, 6, 7, 9, 8, 7, 12, 8, 10, 11, 11, 12, 13, 13, 14, 14, 15, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10]) seed114 <;> omega
    apply useBlock 22 11 5 5 ((l-11)/2) ((r-1)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed94 <;> omega
theorem row1_2 (l r : Nat) (h : r=2) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 10 0 0 4 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h17 : l=r+15
    · apply useBlock 29 17 5 9 ((l-17)/2) ((r-2)/2) (PathAudit.seq [5, 6, 6, 7, 12, 8, 7, 9, 8, 10, 11, 11, 13, 12, 14, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9]) seed105 <;> omega
    by_cases h19 : l=r+17
    · apply useBlock 31 19 6 9 ((l-19)/2) ((r-2)/2) (PathAudit.seq [6, 11, 7, 6, 5, 7, 8, 8, 11, 9, 12, 10, 13, 12, 14, 13, 15, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9]) seed109 <;> omega
    by_cases h21 : l=r+19
    · apply useBlock 33 21 5 11 ((l-21)/2) ((r-2)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 13, 9, 8, 10, 9, 11, 12, 12, 14, 13, 15, 14, 16, 15, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 11]) seed113 <;> omega
    apply useBlock 23 11 6 5 ((l-11)/2) ((r-2)/2) (PathAudit.seq [6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5]) seed126 <;> omega
theorem row1_3 (l r : Nat) (h : r=3) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h17 : l=r+14
    · apply useBlock 30 17 5 9 ((l-17)/2) ((r-3)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 10, 9, 11, 11, 12, 13, 13, 14, 14, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12, 9]) seed127 <;> omega
    by_cases h19 : l=r+16
    · apply useBlock 32 19 10 5 ((l-19)/2) ((r-3)/2) (PathAudit.seq [10, 7, 7, 9, 12, 8, 5, 10, 8, 11, 11, 12, 13, 13, 14, 14, 15, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 6, 5]) seed128 <;> omega
    apply useBlock 22 9 5 5 ((l-9)/2) ((r-3)/2) (PathAudit.seq [5, 8, 8, 7, 7, 10, 10, 9, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 6, 5]) seed86 <;> omega
theorem row1_4 (l r : Nat) (h : r=4) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 10 0 0 4 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h15 : l=r+11
    · apply useBlock 29 15 5 9 ((l-15)/2) ((r-4)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 11, 11, 12, 13, 13, 14, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12, 9, 9]) seed129 <;> omega
    by_cases h17 : l=r+13
    · apply useBlock 31 17 6 9 ((l-17)/2) ((r-4)/2) (PathAudit.seq [6, 7, 7, 12, 10, 8, 8, 9, 11, 10, 13, 11, 14, 13, 15, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 9]) seed130 <;> omega
    by_cases h19 : l=r+15
    · apply useBlock 33 19 6 10 ((l-19)/2) ((r-4)/2) (PathAudit.seq [6, 7, 7, 8, 9, 9, 14, 10, 11, 11, 8, 12, 13, 13, 15, 14, 16, 15, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 10]) seed131 <;> omega
    apply useBlock 23 9 6 5 ((l-9)/2) ((r-4)/2) (PathAudit.seq [6, 8, 9, 7, 8, 10, 11, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 6, 5]) seed132 <;> omega
theorem row1_5 (l r : Nat) (h : r=5) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h14 : l=r+9
    · apply useBlock 29 14 5 9 ((l-14)/2) ((r-5)/2) (PathAudit.seq [5, 5, 6, 7, 7, 11, 10, 10, 12, 12, 13, 13, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 8, 11, 6, 9]) seed133 <;> omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h15 : l=r+10
    · apply useBlock 30 15 7 7 ((l-15)/2) ((r-5)/2) (PathAudit.seq [7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 14, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7]) seed134 <;> omega
    by_cases h17 : l=r+12
    · apply useBlock 32 17 7 8 ((l-17)/2) ((r-5)/2) (PathAudit.seq [7, 11, 9, 7, 8, 9, 10, 12, 11, 10, 14, 13, 12, 14, 15, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8]) seed135 <;> omega
    by_cases h19 : l=r+14
    · apply useBlock 34 19 11 5 ((l-19)/2) ((r-5)/2) (PathAudit.seq [11, 6, 6, 10, 8, 12, 10, 9, 12, 11, 13, 13, 14, 14, 15, 15, 16, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 7, 8, 5, 5]) seed136 <;> omega
    apply useBlock 24 9 6 5 ((l-9)/2) ((r-5)/2) (PathAudit.seq [6, 6, 10, 9, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 7, 8, 5, 5]) seed137 <;> omega
theorem row1_6 (l r : Nat) (h : r=6) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h14 : l=r+8
    · apply useBlock 30 14 7 7 ((l-14)/2) ((r-6)/2) (PathAudit.seq [7, 9, 10, 8, 9, 11, 11, 10, 13, 12, 12, 14, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7]) seed138 <;> omega
    apply useBlock 10 0 0 4 ((l-0)/2) ((r-0)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4]) seed0 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h13 : l=r+7
    · apply useBlock 29 13 5 9 ((l-13)/2) ((r-6)/2) (PathAudit.seq [5, 6, 6, 7, 7, 8, 8, 11, 13, 12, 14, 13, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 12, 10, 11, 9, 9]) seed139 <;> omega
    by_cases h15 : l=r+9
    · apply useBlock 31 15 6 9 ((l-15)/2) ((r-6)/2) (PathAudit.seq [6, 7, 7, 8, 8, 10, 10, 9, 13, 11, 14, 13, 15, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 11, 12, 9]) seed140 <;> omega
    by_cases h17 : l=r+11
    · apply useBlock 33 17 7 9 ((l-17)/2) ((r-6)/2) (PathAudit.seq [7, 8, 10, 11, 8, 9, 11, 12, 12, 10, 15, 13, 13, 14, 16, 15, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 9]) seed141 <;> omega
    apply useBlock 23 7 6 5 ((l-7)/2) ((r-6)/2) (PathAudit.seq [6, 10, 11, 9, 10, 8, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 8, 6, 7, 5, 5]) seed142 <;> omega
theorem row1_7 (l r : Nat) (h : r=7) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h12 : l=r+5
    · apply useBlock 29 12 5 9 ((l-12)/2) ((r-7)/2) (PathAudit.seq [5, 5, 6, 6, 7, 7, 12, 12, 13, 13, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 11, 11, 10, 10, 8, 8, 9]) seed143 <;> omega
    by_cases h14 : l=r+7
    · apply useBlock 31 14 5 10 ((l-14)/2) ((r-7)/2) (PathAudit.seq [5, 5, 6, 6, 7, 7, 8, 12, 13, 13, 14, 14, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 12, 11, 11, 10, 9, 8, 10]) seed144 <;> omega
    by_cases h16 : l=r+9
    · apply useBlock 33 16 5 11 ((l-16)/2) ((r-7)/2) (PathAudit.seq [5, 5, 6, 6, 7, 7, 8, 10, 13, 13, 14, 14, 15, 15, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 12, 12, 10, 11, 9, 8, 11]) seed145 <;> omega
    apply useBlock 11 0 0 5 ((l-0)/2) ((r-1)/2) (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]) seed1 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h13 : l=r+6
    · apply useBlock 30 13 7 7 ((l-13)/2) ((r-7)/2) (PathAudit.seq [7, 10, 9, 9, 11, 11, 10, 13, 12, 12, 14, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 8, 7]) seed146 <;> omega
    by_cases h15 : l=r+8
    · apply useBlock 32 15 7 8 ((l-15)/2) ((r-7)/2) (PathAudit.seq [7, 10, 10, 9, 9, 12, 12, 11, 11, 14, 13, 13, 15, 15, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 8, 8]) seed147 <;> omega
    by_cases h17 : l=r+10
    · apply useBlock 34 17 8 8 ((l-17)/2) ((r-7)/2) (PathAudit.seq [8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 14, 14, 15, 15, 16, 16, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8]) seed148 <;> omega
    apply useBlock 24 7 6 5 ((l-7)/2) ((r-7)/2) (PathAudit.seq [6, 6, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 10, 9, 7, 8, 5, 5]) seed149 <;> omega
theorem row1_8 (l r : Nat) (h : r=8) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h12 : l=r+4
    · apply useBlock 30 12 7 7 ((l-12)/2) ((r-8)/2) (PathAudit.seq [7, 8, 11, 11, 10, 10, 13, 12, 12, 14, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 9, 9, 7]) seed150 <;> omega
    by_cases h14 : l=r+6
    · apply useBlock 32 14 5 10 ((l-14)/2) ((r-8)/2) (PathAudit.seq [5, 6, 10, 8, 11, 11, 12, 13, 13, 14, 14, 15, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 7, 8, 12, 9, 5, 7, 10]) seed151 <;> omega
    apply useBlock 22 4 5 5 ((l-4)/2) ((r-8)/2) (PathAudit.seq [5, 6, 8, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 7, 9, 10, 10, 8, 7, 5]) seed44 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h11 : l=r+3
    · apply useBlock 29 11 6 8 ((l-11)/2) ((r-8)/2) (PathAudit.seq [6, 7, 7, 8, 13, 11, 11, 12, 14, 13, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 10, 10, 9, 9, 8]) seed152 <;> omega
    by_cases h13 : l=r+5
    · apply useBlock 31 13 7 8 ((l-13)/2) ((r-8)/2) (PathAudit.seq [7, 8, 11, 11, 10, 10, 13, 13, 12, 12, 15, 14, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 9, 9, 8]) seed153 <;> omega
    by_cases h15 : l=r+7
    · apply useBlock 33 15 6 10 ((l-15)/2) ((r-8)/2) (PathAudit.seq [6, 7, 7, 8, 8, 9, 9, 10, 13, 12, 16, 15, 15, 14, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 14, 13, 11, 11, 10]) seed154 <;> omega
    apply useBlock 23 5 6 5 ((l-5)/2) ((r-8)/2) (PathAudit.seq [6, 9, 11, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 10, 8, 8, 6, 7, 5, 5]) seed155 <;> omega
theorem row1_9 (l r : Nat) (h : r=9) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h10 : l=r+1
    · apply useBlock 29 10 5 9 ((l-10)/2) ((r-9)/2) (PathAudit.seq [5, 5, 6, 10, 12, 12, 13, 13, 14, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 7, 7, 6, 11, 8, 10, 11, 9]) seed156 <;> omega
    by_cases h12 : l=r+3
    · apply useBlock 31 12 7 8 ((l-12)/2) ((r-9)/2) (PathAudit.seq [7, 7, 10, 11, 12, 10, 14, 12, 13, 14, 15, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 9, 9, 11, 8, 8]) seed157 <;> omega
    by_cases h14 : l=r+5
    · apply useBlock 33 14 5 11 ((l-14)/2) ((r-9)/2) (PathAudit.seq [5, 5, 6, 6, 7, 11, 13, 13, 14, 14, 15, 15, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 10, 12, 7, 8, 8, 9, 12, 11]) seed158 <;> omega
    apply useBlock 23 4 6 5 ((l-4)/2) ((r-9)/2) (PathAudit.seq [6, 6, 9, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 7, 10, 10, 11, 8, 8, 5, 5]) seed49 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h11 : l=r+2
    · apply useBlock 30 11 7 7 ((l-11)/2) ((r-9)/2) (PathAudit.seq [7, 9, 11, 11, 10, 13, 12, 12, 14, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 9, 10, 8, 7]) seed159 <;> omega
    by_cases h13 : l=r+4
    · apply useBlock 32 13 7 8 ((l-13)/2) ((r-9)/2) (PathAudit.seq [7, 9, 11, 12, 10, 11, 13, 14, 12, 13, 15, 15, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 8, 10, 9, 8]) seed160 <;> omega
    by_cases h15 : l=r+6
    · apply useBlock 34 15 8 8 ((l-15)/2) ((r-9)/2) (PathAudit.seq [8, 11, 11, 10, 10, 13, 13, 12, 12, 15, 14, 14, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 9, 8]) seed161 <;> omega
    apply useBlock 24 5 6 5 ((l-5)/2) ((r-9)/2) (PathAudit.seq [6, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 10, 9, 8, 7, 7, 6, 5, 5]) seed162 <;> omega
theorem row1_10 (l r : Nat) (h : r=10) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h10 : l=r+0
    · apply useBlock 30 10 7 7 ((l-10)/2) ((r-10)/2) (PathAudit.seq [7, 8, 10, 12, 13, 11, 12, 14, 14, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 9, 11, 10, 9, 7]) seed87 <;> omega
    by_cases h12 : l=r+2
    · apply useBlock 32 12 5 10 ((l-12)/2) ((r-10)/2) (PathAudit.seq [5, 8, 11, 11, 12, 13, 13, 14, 14, 15, 15, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 7, 10, 6, 9, 12, 8, 10]) seed163 <;> omega
    by_cases h14 : l=r+4
    · apply useBlock 34 14 5 11 ((l-14)/2) ((r-10)/2) (PathAudit.seq [5, 7, 9, 12, 11, 13, 13, 14, 14, 15, 15, 16, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 12, 10, 10, 8, 7, 6, 8, 11]) seed164 <;> omega
    apply useBlock 24 4 6 5 ((l-4)/2) ((r-10)/2) (PathAudit.seq [6, 7, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 8, 9, 11, 11, 10, 8, 7, 5]) seed165 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h11 : l=r+1
    · apply useBlock 31 11 7 8 ((l-11)/2) ((r-10)/2) (PathAudit.seq [7, 8, 10, 12, 13, 11, 12, 14, 15, 13, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 9, 10, 11, 9, 8]) seed166 <;> omega
    by_cases h13 : l=r+3
    · apply useBlock 33 13 6 10 ((l-13)/2) ((r-10)/2) (PathAudit.seq [6, 7, 7, 8, 8, 9, 9, 10, 13, 13, 15, 12, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 14, 15, 16, 14, 11, 11, 10]) seed167 <;> omega
    apply useBlock 23 3 6 5 ((l-3)/2) ((r-10)/2) (PathAudit.seq [6, 9, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 7, 10, 10, 11, 8, 8, 6, 7, 5, 5]) seed168 <;> omega
theorem row1_11 (l r : Nat) (h : r=11) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h12 : l=r+1
    · apply useBlock 33 12 6 10 ((l-12)/2) ((r-11)/2) (PathAudit.seq [6, 6, 7, 7, 8, 12, 14, 14, 15, 15, 16, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 11, 13, 12, 10, 13, 8, 9, 9, 10]) seed169 <;> omega
    by_cases h14 : l=r+3
    · apply useBlock 35 14 8 9 ((l-14)/2) ((r-11)/2) (PathAudit.seq [8, 8, 11, 12, 14, 11, 13, 14, 16, 13, 15, 16, 17, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 10, 10, 12, 9, 9]) seed170 <;> omega
    apply useBlock 25 4 7 5 ((l-4)/2) ((r-11)/2) (PathAudit.seq [7, 8, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 7, 10, 11, 12, 10, 8, 6, 6, 5, 5]) seed171 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h11 : l=r+0
    · apply useBlock 32 11 7 8 ((l-11)/2) ((r-11)/2) (PathAudit.seq [7, 9, 10, 13, 13, 12, 12, 15, 15, 14, 14, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 8, 10, 11, 11, 9, 8]) seed93 <;> omega
    by_cases h13 : l=r+2
    · apply useBlock 34 13 8 8 ((l-13)/2) ((r-11)/2) (PathAudit.seq [8, 10, 12, 13, 11, 12, 14, 15, 13, 14, 16, 16, 15, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 9, 10, 11, 9, 8]) seed172 <;> omega
    apply useBlock 24 3 6 5 ((l-3)/2) ((r-11)/2) (PathAudit.seq [6, 10, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 10, 11, 11, 9, 8, 7, 7, 6, 5, 5]) seed41 <;> omega
theorem row1_12 (l r : Nat) (h : r=12) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h12 : l=r+0
    · apply useBlock 34 12 5 11 ((l-12)/2) ((r-12)/2) (PathAudit.seq [5, 12, 11, 13, 13, 14, 14, 15, 15, 16, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6, 5, 7, 6, 8, 7, 9, 10, 12, 8, 10, 11]) seed95 <;> omega
    apply useBlock 24 2 6 5 ((l-2)/2) ((r-12)/2) (PathAudit.seq [6, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 11, 11, 10, 10, 8, 9, 7, 7, 6, 5, 5]) seed26 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h13 : l=r+1
    · apply useBlock 35 13 6 11 ((l-13)/2) ((r-12)/2) (PathAudit.seq [6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 13, 13, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 16, 16, 17, 14, 14, 15, 15, 12, 11]) seed173 <;> omega
    apply useBlock 25 3 7 5 ((l-3)/2) ((r-12)/2) (PathAudit.seq [7, 10, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 9, 12, 11, 11, 8, 8, 7, 6, 6, 5]) seed174 <;> omega
theorem row1_13 (l r : Nat) (h : r=13) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 25 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 11, 12, 10, 11, 8, 10, 7, 8, 6, 6, 5, 5]) seed175 <;> omega
  · have hz : l%2=1 := by omega
    by_cases h13 : l=r+0
    · apply useBlock 24 13 5 6 ((l-13)/2) ((r-1)/2) (PathAudit.seq [5, 9, 10, 7, 6, 5, 7, 8, 8, 10, 11, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 6]) seed98 <;> omega
    apply useBlock 26 3 7 5 ((l-3)/2) ((r-13)/2) (PathAudit.seq [7, 9, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 8, 11, 12, 12, 10, 10, 11, 6, 7, 8, 6, 5, 5]) seed176 <;> omega
theorem row1_14 (l r : Nat) (h : r=14) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-14)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed177 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 27 3 8 5 ((l-3)/2) ((r-14)/2) (PathAudit.seq [8, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 11, 13, 12, 11, 10, 12, 8, 6, 7, 9, 6, 5]) seed178 <;> omega
theorem row1_15 (l r : Nat) (h : r=15) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 27 2 7 6 ((l-2)/2) ((r-15)/2) (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 12, 13, 11, 12, 8, 9, 10, 11, 7, 8, 5, 5, 6, 6]) seed179 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 28 3 8 5 ((l-3)/2) ((r-15)/2) (PathAudit.seq [8, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 11, 12, 12, 13, 13, 9, 7, 8, 10, 7, 6, 6, 5, 5]) seed180 <;> omega
theorem row1_16 (l r : Nat) (h : r=16) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 28 2 7 6 ((l-2)/2) ((r-16)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 13, 13, 12, 12, 11, 8, 10, 11, 9, 7, 8, 5, 6, 6]) seed181 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 29 3 8 6 ((l-3)/2) ((r-16)/2) (PathAudit.seq [8, 11, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 10, 12, 13, 13, 14, 10, 11, 9, 9, 8, 7, 7, 6]) seed182 <;> omega
theorem row1_17 (l r : Nat) (h : r=17) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 29 2 8 6 ((l-2)/2) ((r-17)/2) (PathAudit.seq [8, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 9, 14, 13, 13, 12, 12, 8, 11, 11, 10, 7, 9, 6, 7, 5, 6]) seed183 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 30 3 8 6 ((l-3)/2) ((r-17)/2) (PathAudit.seq [8, 11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 10, 13, 14, 14, 12, 12, 13, 8, 9, 9, 7, 7, 6, 6]) seed184 <;> omega
theorem row1_18 (l r : Nat) (h : r=18) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 30 2 7 7 ((l-2)/2) ((r-18)/2) (PathAudit.seq [7, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 10, 14, 14, 13, 13, 12, 11, 9, 12, 10, 9, 8, 8, 6, 6, 7]) seed185 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 29 1 9 5 ((l-1)/2) ((r-18)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 13, 14, 12, 13, 11, 12, 10, 11, 9, 10, 8, 8, 7, 7, 6, 6, 5, 5]) seed2 <;> omega
theorem row1_19 (l r : Nat) (h : r=19) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 31 2 9 6 ((l-2)/2) ((r-19)/2) (PathAudit.seq [9, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 12, 14, 15, 13, 14, 10, 11, 12, 13, 9, 10, 8, 8, 7, 7, 6, 6]) seed186 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 30 1 9 5 ((l-1)/2) ((r-19)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 9, 8, 8, 7, 7, 6, 6, 5, 5]) seed12 <;> omega
theorem row1_20 (l r : Nat) (h : r=20) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 32 2 7 8 ((l-2)/2) ((r-20)/2) (PathAudit.seq [7, 12, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 7, 10, 15, 15, 14, 14, 13, 13, 11, 12, 10, 11, 9, 9, 6, 8, 8]) seed187 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 31 1 9 6 ((l-1)/2) ((r-20)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 10, 7, 7, 8, 8, 5, 5, 6, 6]) seed3 <;> omega
theorem row1_21 (l r : Nat) (h : r=21) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    by_cases h22 : l=r+1
    · apply useBlock 33 22 5 11 ((l-22)/2) ((r-1)/2) (PathAudit.seq [5, 5, 6, 6, 7, 7, 10, 8, 8, 12, 9, 10, 12, 11, 13, 13, 14, 14, 15, 15, 16, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 11]) seed116 <;> omega
    apply useBlock 33 2 6 10 ((l-2)/2) ((r-21)/2) (PathAudit.seq [6, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 7, 6, 8, 7, 9, 15, 16, 14, 15, 13, 14, 12, 13, 10, 12, 9, 11, 8, 10]) seed188 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 32 1 9 6 ((l-1)/2) ((r-21)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 10, 8, 8, 9, 6, 7, 7, 5, 5, 6]) seed13 <;> omega
theorem row1_22 (l r : Nat) (h : r=22) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 34 2 11 5 ((l-2)/2) ((r-22)/2) (PathAudit.seq [11, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 15, 16, 16, 14, 13, 15, 14, 12, 11, 13, 12, 10, 9, 9, 8, 8, 7, 7, 6, 6, 5]) seed189 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 33 1 9 7 ((l-1)/2) ((r-22)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 9, 8, 8, 10, 5, 5, 6, 6, 7, 7]) seed4 <;> omega
theorem row1_23 (l r : Nat) (h : r=23) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 35 2 11 6 ((l-2)/2) ((r-23)/2) (PathAudit.seq [11, 11, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 16, 16, 17, 14, 14, 15, 15, 12, 12, 13, 13, 10, 10, 9, 9, 8, 8, 7, 7, 6, 6]) seed190 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 34 1 9 7 ((l-1)/2) ((r-23)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 10, 8, 9, 10, 6, 7, 8, 6, 5, 5, 7]) seed14 <;> omega
theorem row1_24 (l r : Nat) (h : r=24) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 36 2 7 10 ((l-2)/2) ((r-24)/2) (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 17, 17, 16, 16, 15, 15, 14, 14, 13, 12, 12, 11, 11, 10]) seed191 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 35 1 9 8 ((l-1)/2) ((r-24)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 10, 11, 8, 10, 7, 7, 9, 6, 6, 5, 5, 8]) seed5 <;> omega
theorem row1_25 (l r : Nat) (h : r=25) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 37 2 7 11 ((l-2)/2) ((r-25)/2) (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 18, 17, 17, 16, 16, 15, 15, 14, 14, 12, 13, 11, 12, 10, 11]) seed192 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 36 1 9 8 ((l-1)/2) ((r-25)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 11, 9, 10, 7, 7, 6, 6, 5, 5, 10, 8, 8]) seed15 <;> omega
theorem row1_26 (l r : Nat) (h : r=26) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 38 2 7 11 ((l-2)/2) ((r-26)/2) (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 12, 12, 13, 10, 11, 11]) seed193 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 37 1 10 8 ((l-1)/2) ((r-26)/2) (PathAudit.seq [10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 10, 11, 9, 9, 8, 7, 7, 6, 6, 5, 11, 8]) seed6 <;> omega
theorem row1_27 (l r : Nat) (h : r=27) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 39 2 7 12 ((l-2)/2) ((r-27)/2) (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 13, 12, 14, 10, 11, 11, 12]) seed194 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 38 1 9 9 ((l-1)/2) ((r-27)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 11, 10, 10, 8, 8, 11, 6, 7, 7, 5, 5, 6, 9]) seed16 <;> omega
theorem row1_28 (l r : Nat) (h : r=28) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 40 2 7 12 ((l-2)/2) ((r-28)/2) (PathAudit.seq [7, 13, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 8, 7, 9, 8, 10, 9, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 11, 13, 14, 12, 10, 11, 12]) seed195 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 39 1 9 10 ((l-1)/2) ((r-28)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 11, 12, 9, 11, 8, 8, 10, 7, 7, 6, 6, 5, 5, 10]) seed7 <;> omega
theorem row1_29 (l r : Nat) (h : r=29) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 25 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 11, 12, 10, 11, 8, 10, 7, 8, 6, 6, 5, 5]) seed175 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 40 1 9 10 ((l-1)/2) ((r-29)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 12, 9, 11, 11, 8, 8, 10, 7, 7, 6, 6, 5, 5, 10]) seed17 <;> omega
theorem row1_30 (l r : Nat) (h : r=30) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-14)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed177 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 41 1 9 11 ((l-1)/2) ((r-30)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 19, 20, 18, 19, 17, 18, 16, 17, 15, 16, 14, 15, 13, 14, 12, 13, 11, 10, 10, 12, 6, 7, 9, 8, 7, 5, 5, 6, 8, 11]) seed8 <;> omega
theorem row1_31 (l r : Nat) (h : r=31) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 25 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 11, 12, 10, 11, 8, 10, 7, 8, 6, 6, 5, 5]) seed175 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 42 1 9 11 ((l-1)/2) ((r-31)/2) (PathAudit.seq [9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 20, 20, 19, 19, 18, 18, 17, 17, 16, 16, 15, 15, 14, 14, 13, 13, 12, 11, 10, 12, 8, 10, 9, 8, 7, 7, 6, 6, 5, 5, 11]) seed18 <;> omega
theorem row1_32 (l r : Nat) (h : r=32) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-14)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed177 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 27 3 8 5 ((l-3)/2) ((r-14)/2) (PathAudit.seq [8, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 11, 13, 12, 11, 10, 12, 8, 6, 7, 9, 6, 5]) seed178 <;> omega
theorem row1_33 (l r : Nat) (h : r=33) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 25 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 11, 12, 10, 11, 8, 10, 7, 8, 6, 6, 5, 5]) seed175 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 28 3 8 5 ((l-3)/2) ((r-15)/2) (PathAudit.seq [8, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 11, 12, 12, 13, 13, 9, 7, 8, 10, 7, 6, 6, 5, 5]) seed180 <;> omega
theorem row1_34 (l r : Nat) (h : r=34) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-14)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed177 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 27 3 8 5 ((l-3)/2) ((r-14)/2) (PathAudit.seq [8, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 11, 13, 12, 11, 10, 12, 8, 6, 7, 9, 6, 5]) seed178 <;> omega
theorem row1_35 (l r : Nat) (h : r=35) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 25 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 11, 12, 10, 11, 8, 10, 7, 8, 6, 6, 5, 5]) seed175 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 28 3 8 5 ((l-3)/2) ((r-15)/2) (PathAudit.seq [8, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 11, 12, 12, 13, 13, 9, 7, 8, 10, 7, 6, 6, 5, 5]) seed180 <;> omega
theorem row1_36 (l r : Nat) (h : r=36) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-14)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed177 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 27 3 8 5 ((l-3)/2) ((r-14)/2) (PathAudit.seq [8, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 11, 13, 12, 11, 10, 12, 8, 6, 7, 9, 6, 5]) seed178 <;> omega
theorem row1_37 (l r : Nat) (h : r=37) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 25 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 11, 12, 10, 11, 8, 10, 7, 8, 6, 6, 5, 5]) seed175 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 28 3 8 5 ((l-3)/2) ((r-15)/2) (PathAudit.seq [8, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 11, 12, 12, 13, 13, 9, 7, 8, 10, 7, 6, 6, 5, 5]) seed180 <;> omega
theorem row1_38 (l r : Nat) (h : r=38) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-14)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed177 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 27 3 8 5 ((l-3)/2) ((r-14)/2) (PathAudit.seq [8, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 11, 13, 12, 11, 10, 12, 8, 6, 7, 9, 6, 5]) seed178 <;> omega
theorem row1_39 (l r : Nat) (h : r=39) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 25 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 11, 12, 10, 11, 8, 10, 7, 8, 6, 6, 5, 5]) seed175 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 28 3 8 5 ((l-3)/2) ((r-15)/2) (PathAudit.seq [8, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 11, 12, 12, 13, 13, 9, 7, 8, 10, 7, 6, 6, 5, 5]) seed180 <;> omega
theorem row1_40 (l r : Nat) (h : 40≤r ∧ r%2=0) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 26 2 7 5 ((l-2)/2) ((r-14)/2) (PathAudit.seq [7, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 8, 12, 12, 11, 11, 10, 9, 9, 7, 8, 6, 6, 5]) seed177 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 27 3 8 5 ((l-3)/2) ((r-14)/2) (PathAudit.seq [8, 9, 10, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 11, 13, 12, 11, 10, 12, 8, 6, 7, 9, 6, 5]) seed178 <;> omega
theorem row1_41 (l r : Nat) (h : 40≤r ∧ r%2=1) (le : r≤l) (lo : 19≤l+r) : Fits (l+r+10) 9 l true := by
  by_cases z : l%2=0
  · have hz : l%2=0 := by omega
    apply useBlock 25 2 7 5 ((l-2)/2) ((r-13)/2) (PathAudit.seq [7, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 9, 11, 12, 10, 11, 8, 10, 7, 8, 6, 6, 5, 5]) seed175 <;> omega
  · have hz : l%2=1 := by omega
    apply useBlock 28 3 8 5 ((l-3)/2) ((r-15)/2) (PathAudit.seq [8, 11, 9, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 10, 11, 12, 12, 13, 13, 9, 7, 8, 10, 7, 6, 6, 5, 5]) seed180 <;> omega
theorem large (n : Nat) (hn : 29≤n) : AllAt n 9 true := by
  intro l hl
  let r := n-l-10
  have e : n=l+r+10 := by unfold r; omega
  rw [e]
  by_cases le : l≤r
  · have low : 19≤l+r := by omega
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
  · have low : 19≤l+r := by omega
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
theorem alphaYes10 : AllAt 10 9 true := by
  intro p hp
  by_cases h0 : p=0
  · subst p
    apply useBlock 10 0 0 4 0 0 (PathAudit.seq [0, 0, 1, 1, 2, 2, 3, 3, 4, 4])
    · decide +kernel
    all_goals omega
  omega
theorem alpha (n : Nat) (hn : 10≤n) : AllAt n 9 true ↔ n=10 ∨ 29≤n := by
  constructor
  · intro H
    by_cases h : n=10
    · exact Or.inl h
    have e := secondEdge (s:=9) (by decide) (by omega : 1+9<n) (H 1 (by omega))
    have lower := e.1
    have evenBound := e.2
    omega
  · intro h
    by_cases e10 : n=10
    · subst n; exact alphaYes10
    exact large n (by omega)
theorem ordinaryYes10 : AllAt 10 9 false := by
  intro p hp
  exact weaken (alphaYes10 p hp)
theorem oNo11 : ¬AllAt 11 9 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (8, 7), (9, 8), (10, 9), (0, 1)] <;> decide +kernel
theorem oNo12 : ¬AllAt 12 9 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (8, 7), (9, 8), (10, 9), (0, 1), (11, 10)] <;> decide +kernel
theorem oNo13 : ¬AllAt 13 9 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (8, 7), (9, 8), (10, 9), (0, 1), (11, 10), (12, 11)] <;> decide +kernel
theorem oNo14 : ¬AllAt 14 9 false := by
  apply obstruct 1 [(2, 1), (3, 2), (4, 3), (5, 4), (6, 5), (7, 6), (8, 7), (9, 8), (10, 9), (0, 1), (11, 10), (12, 11), (13, 12)] <;> decide +kernel
theorem ordinaryYes15 : AllAt 15 9 false := by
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
    apply plain (PathAudit.seq [7, 8, 6, 9, 5, 0, 14, 1, 13, 2, 12, 3, 11, 4, 10])
    decide +kernel
  omega
theorem ordinaryYes16 : AllAt 16 9 false := by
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
    apply plain (PathAudit.seq [9, 10, 5, 8, 6, 0, 15, 1, 14, 2, 13, 3, 12, 4, 11, 7])
    decide +kernel
  by_cases h6 : p=6
  · subst p
    apply plain (PathAudit.seq [9, 5, 10, 7, 8, 6, 0, 15, 1, 14, 2, 13, 3, 12, 4, 11])
    decide +kernel
  omega
theorem ordinaryYes17 : AllAt 17 9 false := by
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
  by_cases h7 : p=7
  · subst p
    apply plain (PathAudit.seq [10, 6, 11, 5, 8, 9, 7, 0, 16, 1, 15, 2, 14, 3, 13, 4, 12])
    decide +kernel
  omega
theorem ordinaryYes18 : AllAt 18 9 false := by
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
  by_cases h8 : p=8
  · subst p
    apply plain (PathAudit.seq [10, 9, 7, 11, 6, 12, 5, 8, 0, 17, 1, 16, 2, 15, 3, 14, 4, 13])
    decide +kernel
  omega
theorem ordinaryYes19 : AllAt 19 9 false := by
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
  by_cases h9 : p=9
  · subst p
    apply plain (PathAudit.seq [7, 13, 5, 12, 8, 10, 11, 6, 9, 0, 18, 1, 17, 2, 16, 3, 15, 4, 14])
    decide +kernel
  omega
theorem ordinaryYes20 : AllAt 20 9 false := by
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
  by_cases h10 : p=10
  · subst p
    apply plain (PathAudit.seq [11, 9, 12, 8, 7, 13, 6, 14, 5, 10, 0, 19, 1, 18, 2, 17, 3, 16, 4, 15])
    decide +kernel
  omega
theorem ordinaryYes21 : AllAt 21 9 false := by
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
  by_cases h11 : p=11
  · subst p
    apply plain (PathAudit.seq [10, 12, 9, 13, 8, 7, 14, 6, 15, 5, 11, 0, 20, 1, 19, 2, 18, 3, 17, 4, 16])
    decide +kernel
  omega
theorem ordinaryYes22 : AllAt 22 9 false := by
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
  by_cases h12 : p=12
  · subst p
    apply plain (PathAudit.seq [10, 11, 14, 8, 13, 9, 7, 15, 6, 16, 5, 12, 0, 21, 1, 20, 2, 19, 3, 18, 4, 17])
    decide +kernel
  omega
theorem ordinaryYes23 : AllAt 23 9 false := by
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
  by_cases h13 : p=13
  · subst p
    apply plain (PathAudit.seq [9, 14, 8, 15, 11, 12, 10, 7, 16, 6, 17, 5, 13, 0, 22, 1, 21, 2, 20, 3, 19, 4, 18])
    decide +kernel
  omega
theorem ordinaryYes24 : AllAt 24 9 false := by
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
    apply plain (PathAudit.seq [13, 11, 12, 15, 10, 14, 8, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19, 5, 18, 6, 17, 7, 16, 9])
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
  by_cases h14 : p=14
  · subst p
    apply plain (PathAudit.seq [13, 8, 16, 9, 15, 11, 12, 10, 7, 17, 6, 18, 5, 14, 0, 23, 1, 22, 2, 21, 3, 20, 4, 19])
    decide +kernel
  omega
theorem ordinaryYes25 : AllAt 25 9 false := by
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
  by_cases h15 : p=15
  · subst p
    apply plain (PathAudit.seq [12, 13, 11, 16, 9, 17, 8, 14, 10, 7, 18, 6, 19, 5, 15, 0, 24, 1, 23, 2, 22, 3, 21, 4, 20])
    decide +kernel
  omega
theorem ordinaryYes26 : AllAt 26 9 false := by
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
    apply plain (PathAudit.seq [15, 10, 17, 11, 14, 12, 13, 9, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21, 5, 20, 6, 19, 7, 18, 8, 16])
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
  by_cases h16 : p=16
  · subst p
    apply plain (PathAudit.seq [14, 8, 18, 9, 17, 10, 15, 12, 13, 11, 7, 19, 6, 20, 5, 16, 0, 25, 1, 24, 2, 23, 3, 22, 4, 21])
    decide +kernel
  omega
theorem ordinaryYes27 : AllAt 27 9 false := by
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
  by_cases h17 : p=17
  · subst p
    apply plain (PathAudit.seq [13, 14, 12, 15, 8, 19, 9, 18, 10, 16, 11, 7, 20, 6, 21, 5, 17, 0, 26, 1, 25, 2, 24, 3, 23, 4, 22])
    decide +kernel
  omega
theorem ordinaryYes28 : AllAt 28 9 false := by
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
    apply plain (PathAudit.seq [15, 14, 17, 9, 18, 11, 16, 12, 10, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23, 5, 22, 6, 21, 7, 20, 8, 19, 13])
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
  by_cases h18 : p=18
  · subst p
    apply plain (PathAudit.seq [15, 11, 17, 10, 19, 9, 20, 8, 16, 13, 14, 12, 7, 21, 6, 22, 5, 18, 0, 27, 1, 26, 2, 25, 3, 24, 4, 23])
    decide +kernel
  omega
theorem ordinary (n : Nat) (hn : 10≤n) : AllAt n 9 false ↔ n=10 ∨ 15≤n := by
  constructor
  · intro H
    have ne11 : n≠11 := by intro he; subst n; exact oNo11 H
    have ne12 : n≠12 := by intro he; subst n; exact oNo12 H
    have ne13 : n≠13 := by intro he; subst n; exact oNo13 H
    have ne14 : n≠14 := by intro he; subst n; exact oNo14 H
    omega
  · intro h
    by_cases e10 : n=10
    · subst n; exact ordinaryYes10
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
    exact fun p hp => weaken (large n (by omega) p hp)
#check alpha
#print axioms alpha
#check ordinary
#print axioms ordinary
end Runs9
