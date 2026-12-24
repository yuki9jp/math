# 検査記録の要約

2026年12月24日、研究者の Mac で実行された LeanRepair3 の端末記録より、第3論文の 03_Paths 部分を抜粋した。生ログや第三者による追試結果ではない。

- Lean 4.38.0-rc2、arm64-apple-darwin24.6.0、Release
- Lean commit f0762daa887268d43a6198ba4c4eed7f8e3ad59b
- 11ファイル、29か所の公理出力指定。検査器は sorryAx と、propext、Classical.choice、Quot.sound 以外の公理を検出した場合に失敗する。

```text
Passed: PathClassification
Passed: Endpoint
Passed: Ordinary
Passed: Separation
Passed: Runs4
Passed: Runs5
Passed: Runs6
Passed: Runs7
Passed: Runs8
Passed: Runs9
Passed: Runs10
03_Paths OK
```

同一実行に含まれた別論文のグループの失敗は上の独立した検査結果には含めない。配布時にはチェックサムを照合し、Python の再検査を実施した。Lean の通過判定は上記実行による。
