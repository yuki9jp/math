# 対称な変位多重集合をもつ順列の連結閾値

**先行研究との関係**　著者の調査した範囲では、欠損 2 の連結閾値の厳密値を与える定理 1、または正の劣二次欠損での極限を与える系 3 と同一の結果は確認されていない。

2026 年 12 月 24 日改訂・査読前。生成 AI を主体として進めた研究です。利用範囲は本文第 9 節に記載しました。

[日本語論文](manuscript/Paper04_JA.pdf) ｜ [XeLaTeX 原稿](manuscript/Paper04_JA.tex) ｜ [Lean 検査記録](proofs/Paper04Local6/evidence/report.txt) ｜ [依存公理](proofs/Paper04Local6/evidence/axioms.tsv)

## 結果

符号対称な変位多重集合を固定し、順列の間の一回の変更をハミング距離で制限する。欠損 2 では偶数 n ≥ 8 の全域で、最悪の場合、全 n 行を一度に変更する必要がある。正の欠損が o(n²) の場合にも閾値と n の比は 1 に収束する。第 6 節の巡回長に関する予想 6 は未証明。

## 形式化

Lean の M m d は本文の M_d(2m) を表す。リストによるモデルと通常の順列の対応は第 9 節参照。

| 範囲 | 主要宣言 | 検査対象数 |
|---|---|---:|
| A 欠損 2 の構成 | DeficitTwoFull.threshold など |6|
| B 一般評価 | Displacement.quantitative など |7|
| C 定理 1 | Displacement.exactTwo など |4|
| D 系 3 | Displacement.ratioLimit |1|
| E 命題 7 | DisplacementGap.forbidden など |4|

proofs/Paper04Local6/src に分割前の原本、evidence に実際に検査した分割・調整後の Lean ファイルと出力を保存した。Linux x86_64 での完了記録は PAPER04 LEAN OK (22/22)。全ての本文記述を形式化したわけではない。

## 再検査

この README のあるフォルダから実行する。Python 3、Git、elan で導入した Lean 4.38.0-rc2 と Lake を使用。初回はネットワークと Mathlib 用の空き容量が必要。macOS 用の手順は proofs/Paper04Local6/README.txt にも記載。

```sh
PAPER04_REV=3b556f815b813d7d43e156c4ffc2c07abb413ce0 python3 proofs/Paper04Local6/recheck.py
```

既存の ~/Library/Caches/Paper04Local/revision が優先される。出力された Mathlib のコミットを照合すること。A のみの成功表示は全体の完了を意味しない。

## 有限計算

以下は Lean と独立して実行できる。Python では第 9 節の構成を検査する。C++ では第 7 節の表を再計算する。出力の witness は最大値を与える正変位の多重集合である。

```sh
python3 proofs/Paper04Local6/recheck.py --python
g++ -std=c++17 -O3 checks/CycleTest.cpp -o CycleTest
./CycleTest 24 > actual.txt
diff -u checks/expected.txt actual.txt
```

原稿の組版には XeLaTeX、Noto Serif CJK JP、Noto Sans CJK JP、TikZ を用いる。配布時のファイル照合には shasum -a 256 -c SHA256SUMS を使用できる。
