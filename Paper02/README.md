# 正則クモの木における隣接 2 辺の重み指定

**先行研究との関係**　著者の調査した範囲では、正則クモの木の任意の順序付き隣接 2 辺に最大・第 2 最大重みを同時に指定できるという定理 1 と同一の結果は確認されていない。

2026 年 12 月 24 日 改訂稿・査読前。生成 AI を主体とした研究であり、利用範囲を論文末尾に記載した。

[日本語版 PDF](manuscript/Paper02_JA.pdf) ｜ [XeLaTeX 原稿](manuscript/Paper02_JA.tex) ｜ [検査方法](proofs/README.md) ｜ [Lean 主検査記録](proofs/main.log)

脚数 k ≥ 3、共通の脚長 L ≥ 2 の正則クモの木において、指定した順序付き隣接 2 辺に重み kL と kL−1 を与えるグレースフルラベリングを構成する。指定する辺の組ごとに異なるラベリングを用いてよい。

## 本文と証明の対応

| 本文 | 対応する宣言または資料 |
| --- | --- |
| 定理 1 | Spider.ordered_adjacent_edges、[Spider.ordered_bijections](proofs/main/Audit.lean) |
| 系 6 | Spider.tripleLabels、oneAt、zeroAt、edgeEnds |
| 系 7 | Spider.OrbitBound.many。自己同型と相補の扱いは本文を参照 |
| 第 10 節 | ThreeArms.localSwitch |
| 第 11 節 | [脚長列別の検査記録一覧](proofs/index.tsv)、[SiteException.exactSites](proofs/Exception.lean) |

Lean 4.19.0 での主検査は 36 ファイル。本文の構成と形式化には手順の違いがある。第 11 節は 0 の位置だけを指定する有限検査であり、不等長の木一般について順序付き 2 辺の指定や Patterson 予想を証明するものではない。

## 検証データの展開

主証明の全 36 ファイルは [proofs/main](proofs/main/) で閲覧できる。第 11 節の証明書と分割検査記録は [FiniteData.tar.xz](FiniteData.tar.xz) に収録した。再検査の前に、リポジトリをダウンロードし、Paper02 ディレクトリ内で以下を実行する。主検査も原本照合のため展開が必要となる。

```sh
tar -xf FiniteData.tar.xz
```

## 再現方法

このフォルダを起点として Python 3 で次のコマンドを実行する。最初は第 5、6 節の TeX 表の照合、次は保存した Lean 出力の照合、最後は実現例と例外の独立検査である。

```sh
python3 checks/tables.py
python3 proofs/audit_results.py
(cd proofs && python3 audit_finite.py)
```

Lean の再実行には elan で Lean 4.19.0 を用意する。第 11 節の再検証には PATH 上でも同じ版を指定する。大規模な検査の分割実行は [詳細手順](proofs/README.md) を参照。

```sh
cd proofs
python3 recheck.py
python3 replay.py --jobs 2
```

原稿の組版には XeLaTeX、Noto Serif CJK JP、Noto Sans CJK JP、TikZ を使用。配布状態ではこの README のあるディレクトリで shasum -a 256 -c SHA256SUMS を実行して全ファイルを照合できる。
