# 既存ラベルを固定したグレースフル木の拡張

**先行研究との関係**　著者の調査した範囲では、既存ラベルを固定した拡張について、定理 1 と同一の結果は確認されていない。

[日本語研究稿（PDF、7頁）](manuscript/Paper01_JA.pdf) · [XeLaTeX 原稿](manuscript/Paper01_JA.tex) · [検査記録の要約](results/verification.md)

**2026年12月24日改訂・査読前**　命題の具体化、証明探索、形式化、計算と原稿作成は主に OpenAI ChatGPT が担当した。研究課題の選択と手元の Lean 検査は研究者本人が行った。

## 主結果

グレースフルな木の元の辺とラベルをすべて保ち、ラベル 0 の頂点から新頂点だけを通る長さ k の道を伸ばす。道からの分岐を許す。元の木の辺数を m とし、必要な新頂点の総数の最小値を R(m,k) とする。

$$
T=\lfloor 3(k-3)/2\rfloor,\quad k\ge5,\quad m+1\ge T
\quad\Longrightarrow\quad R(m,k)=2m+3+T.
$$

例として m=5, k=7 なら最小値は19。指定した道は 0, 24, 6, 15, 7, 14, 8, 18 の順で、補助葉は12個となる。

## 証明を読む順序

| 本文 | 宣言 | ファイル |
|---|---|---|
| 定理1の最終形 | PathFive.treeExactAll | [PaperMain](LeanRepair12/original/PaperMain.lean) |
| 木、到達性、道の定義 | SixStd.Tree, SixStd.Route | [TreeBridge](LeanRepair12/src/TreeBridge.lean) |
| 旧辺の保存、定理6の長さ6 | SixStd.Preserved, SixStd.treeExactSix | [TreeSix](LeanRepair12/src/TreeSix.lean) |
| 補題2に基づく存在の同値 | PathFive.graphModel | [OriginalBridge](LeanRepair12/original/OriginalBridge.lean) |
| 補題4の下界 | PathFive.spacing, PathFive.longLower | [Spacing](LeanRepair12/original/Spacing.lean) |
| 構成と最適性 | PathFive.AllDepth.exactAll | [AllDepth](LeanRepair12/original/AllDepth.lean) |

木の頂点はラベルで識別し、辺は 0 に向けて表す。任意の頂点型の SimpleGraph からの変換、定理6の長さ6以外、定理7の全証明は本パッケージの検査範囲に含めていない。第7節の問題は未解決の範囲を述べる。

## Lean の再検査

このディレクトリで実行する。検査時の環境は macOS arm64、elan 管理下の Lean 4.38.0-rc2、Python 3。一般の主定理には同じ Lean 版でビルド済みの Mathlib プロジェクトが必要。下のパスをそのプロジェクトのルートに置き換える。

```sh
python3 LeanRepair12/recheck.py /path/to/mathlib-project
```

全工程に成功すると `LEAN12 OK` と表示する。引数を省くと標準ライブラリのみで長さ6に関する工程 A を実行する。工程 A だけでは定理1の検査にはならない。

実行時は一時領域で処理し、ホーム直下の Lean12_log_ で始まるディレクトリに report.txt と使用した import 一覧を残す。検査済みの実行用ファイルを原形のまま収録した。詳細は [手順とモデルの範囲](LeanRepair12/README.txt) を参照。Mathlib のコミットは当時の記録から特定できない。互換性のない、または破損したビルドでは読み込みに失敗することがある。依存ライブラリやコンパイル済みバイナリは同梱していない。

## Python による独立検査

Python 3 標準ライブラリのみを使う。assert を有効にして実行する。

```sh
python3 checks/depth.py
python3 checks/lower_audit.py
python3 -B checks/examples.py > regenerated.csv
cmp regenerated.csv results/examples.csv
```

- [実行結果](results/python.txt) は構成2,988例と小規模な最小値6件を記録する。有限検査で一般定理を代替していない。
- [構成例](results/examples.csv) は m, k, T, r, M, path_including_zero の順。最終列は空白区切りのラベル列で先頭の0を含む。a=m+1、ℓ=k−2 とし、道にない新頂点のうち a から a+ℓ−1 までは M、それ以外は 0 に接続する。
- 検査用ファイル全体の照合は macOS で `shasum -a 256 -c SHA256SUMS` を使用する。
- PDF の組版には XeLaTeX と Noto Serif CJK JP、Noto Sans CJK JP、Liberation Serif を使用した。
