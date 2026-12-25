# 道のグレースフルラベリングと上位辺重みの指定

**先行研究との関係**　著者の調査した範囲では、上位 2～10 個の辺重みの連続指定について、通常版と α 版の双方で定理 1 と同じ分類を与えた研究は確認されていない。

[日本語論文（9頁）](manuscript/Paper03_JA.pdf) · [XeLaTeX](manuscript/Paper03_JA.tex) · [分類表と宣言名](results/classification.csv) · [検査記録の要約](results/verification.md)

2026年12月24日改訂、査読前。研究課題の選択と手元での検査は研究者本人が行った。問題の具体化、証明探索、形式化、計算、文献調査、原稿作成は主に生成 AI（OpenAI ChatGPT）が担った。

## 結果

n 頂点の道で、任意の開始位置 p から連続する s 本の辺に重み n−1, n−2, …, n−s を順番に置けるかを扱う。開始位置は 0 から n−s−1 までで、位置ごとに別のラベリングを許す。通常版と α 版の両方で s=2,…,10 を分類した。

たとえば α 版で s=2 が成立するのは n=3,10 または n≥12。奇数に限れば n=3 または n≥13 となる。s=6 では n=7,19 または n≥21。第9節の一般予想の十分性は s≥11 で本稿の証明範囲外である。

## 証明とファイル

| 対応 | ファイルと宣言 |
|---|---|
| 定義・延長・定理1の s=2,3 | [PathClassification](proofs/PathClassification.lean) の PathAudit.AllAt、alpha2、ordinary2、alpha3、ordinary3 |
| 定理1の s=4,…,10 | proofs/Runs4.lean から Runs10.lean の Runs4.alpha、Runs4.ordinary 等。例は [Runs6](proofs/Runs6.lean) |
| 補題3・命題4 | [Ordinary](proofs/Ordinary.lean) の forcedBlock、ordinaryLower |
| 補題5・定理6 | [Endpoint](proofs/Endpoint.lean) の rankEnds、secondEdge、thresholdLower |
| 第8節 | [Separation](proofs/Separation.lean) の separation5、separation7 |

[分類CSV](results/classification.csv) は全18命題の記述から生成した。min_n は定義域の下限、isolated_n は連続成立の閾値未満の成立例、continuous_from は連続成立の開始値。true が α 版、false が通常版に対応する。

## Lean の再検査

Lean 4.38.0-rc2 と同じ版でビルド済みの Mathlib プロジェクトが必要。検査時の Mathlib コミットは未記録。書き込み可能なプロジェクトの直下に Paper03 を置き、プロジェクトのルートから実行する。検査器は proofs 内に生成物とログを作る。

```sh
lake env python3 Paper03/proofs/check.py lean
```

最後に Compiled 11 files が表示されることを確認する。エラーがある場合はログを確認する。audit や test は Lean を実行しない。

## Python の再検査

Paper03 フォルダ内で Python 3 の標準ライブラリだけを使う。既存データと照合するため再生成先を別にする。最適化オプション -O は使用しない。

```sh
python3 -B proofs/check.py test
python3 -B checks/tables.py regenerated
python3 -B checks/partial.py
python3 -B checks/crosscheck.py
cmp results/classification.csv regenerated/classification.csv
cmp results/seeds.csv regenerated/seeds.csv
cmp results/domains.csv regenerated/domains.csv
```

- [出発列](results/seeds.csv) と [延長条件](results/domains.csv) は s と seed_id で結合する。ranks は空白区切りの順位列である。p は指定開始位置。
- short_side は短い側（L は左、R は右）。短い側の余白は m+2u、長い側は j+2u+2v である。m<40 なら u=0、all_v=0 なら v=0。その他は非負整数を自由にとれる。extend_first は先に延長する側。a0,b0 は u=v=0 のときの左・右の追加項数の半分である。
- [再集計](results/tables.txt) の冒頭8行は s、出発列数、検査行数、最大 j、最大列長、未解決件数とその一覧の順。[部分列数](results/partial.txt) は第7節の α 版の探索を再現する。
- [検査器の出力](results/python.txt) と proofs/Proof.md は旧検査単位の記録を含む。JSON は s=4,…,10。第6節の集計は s=3 の76列を加えた。s=3 で短い側をまとめる基準は Python では40、Lean では20。
- [照合プログラム](checks/crosscheck.py) は原稿の表、本文の実現例、出発列、延長領域を確認する。有限の数値例を増やすだけで無限範囲の成立を仮定することはない。

配布時の整合性は macOS では Paper03 内で `shasum -a 256 -c SHA256SUMS` を実行して確認できる。PDF の組版は XeLaTeX、Noto Serif CJK JP、Noto Sans CJK JP を使用した。
