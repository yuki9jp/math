# Lean 検査記録の要約

2026年12月24日に研究者の Mac で実行された端末記録を要約した。生ログや第三者による追試記録ではない。

- Lean 4.38.0-rc2, arm64-apple-darwin24.6.0, Release
- Lean commit f0762daa887268d43a6198ba4c4eed7f8e3ad59b
- 公理の検査では propext、Classical.choice、Quot.sound 以外を許可しない。対象の出力に sorryAx は検出されなかった。

| 実行 | 通過した工程 | 表示 |
|---|---|---|
| Paper05Fix | 本文関連4ファイル | PAPER05 MAIN OK (21/21) |
| Paper05Fix4 | Mathlib 版の補足 | PAPER05 SUPPLEMENT OK (10/10) |
| Paper05Fix3 | 補足のリスト版 | PAPER05 STD OK (10/10) / List formulation only |

最初の実行では本文関連が通過し、補足は依存ファイルの読込みで失敗した。その後、補足の復旧と証明修正を経て、Mathlib 版の補足も通過した。本文関連4ファイルとリスト版は、通過した各版と収録版のソースがバイト単位で一致した。31件は本文関連と Mathlib 版の別実行の合計である。リスト版は別の定式化であり、31件に加算しない。

配布時には SHA-256 と Python による有限検査を再実行した。Lean の判定は上記の手元環境での記録に基づく。
