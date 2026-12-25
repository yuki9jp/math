# 検査記録の要約

2026年12月24日に研究者が実行した LeanRepair12 の端末出力に基づく抜粋。生ログ、第三者による追試記録、査読結果ではない。個人の端末名、作業場所、ログの保存先を除外した。

- Lean 4.38.0-rc2, arm64-apple-darwin24.6.0, Release
- Lean commit f0762daa887268d43a6198ba4c4eed7f8e3ad59b
- 14モジュール、37件の公理出力。指定した宣言で確認された依存公理は propext、Classical.choice、Quot.sound の範囲内。sorryAx は検出されなかった。
- 工程 B では Batteries.Data.List.Basic を一時領域で再構築し、ExtensionBase の一括 import を22件の個別 import に置き換えた。Mathlib の正確なリビジョンは未記録。

```text
A OK : SixStd.treeExactSix
B1 OK : PathFive.sameGrow / originalSix / graphModel
B2 OK : PathFive.exactSix (元の Six.lean)
B3 OK : PathFive.treeExactAll
LEAN12 OK
```

主定理が対象とするのはラベル付き木のモデルでの実現可能性とその最小値。本文第8節も参照。
