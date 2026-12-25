# グレースフル木のラベル順を保つ葉の同時挿入

**先行研究との関係**　著者の調査した範囲では、葉の挿入枚数を独立に変えられるための必要十分条件を、定理 1 と同じ単独・二か所の検査で与えた研究は確認されていない。

[日本語研究稿（9頁）](manuscript/Paper05_JA.pdf) · [XeLaTeX](manuscript/Paper05_JA.tex) · [集計](results/summary.csv) · [木ごとのデータ](results/trees.csv) · [Lean 検査記録の要約](results/lean.md)

2026年12月24日改訂・査読前。研究者本人が課題を選択し、手元で検査を実施した。問題の具体化、証明探索、形式化、計算用プログラム、文献調査、原稿作成は主に生成 AI（OpenAI ChatGPT）が担った。

## 問題と主結果

元の辺と頂点ラベルの大小関係を保って、ラベル k と k+1 の間に葉を挿入する。各境界には親を一つ指定する。指定したすべての境界で葉の枚数を独立に変えてもグレースフル性が保たれる選択を「適合する」と呼ぶ。

- **定理1**　各境界に単独で1枚ずつ挿入する検査と、各2境界に同時に1枚ずつ挿入する検査で判定できる。
- **定理2**　適合する選択の総数 N(T) と同時に使用できる境界数の最大値 B(T) は、算術演算 O(q⁴) 回、記憶する数 O(q³) 個で求められる。
- **定理3・系4**　全境界を選べる木を辺が横切る区間の包含関係で特徴づける。固定した頂点ラベル上の該当する辺集合は 2^(q−1) 通り。
- **定理5**　q 辺のラベル付きの木における N(T) の最大値は ⌊5·2^q/3⌋。中心のラベルが0の星で達成できる。空選択を含み、枚数の違いは数えない。

## Lean の対象と手順

| 本文 | ファイル | 公理出力を検査した宣言数 |
|---|---|---:|
| 第2、3、7節の増分と区間計算 | [InsertionTests](Paper05Fix4/src/InsertionTests.lean) | 8 |
| 第4、5節の状態遷移と包含 | [SlotState](Paper05Fix4/src/SlotState.lean) | 4 |
| 第4節の状態の圧縮・復元 | [Compression](Paper05Fix4/src/Compression.lean) | 4 |
| 第6節の漸化式と数値評価 | [CountBound](Paper05Fix4/src/CountBound.lean) | 5 |
| 本文から独立した補足 | [Transfers](Paper05Fix4/src/Transfers.lean) | 10 |

[全宣言の一覧](results/declarations.csv)。上の31件は検査対象の宣言数である。木と増分条件の対応、動的計画法の全体と計算量、選択を数える式の導出、星での達成などには紙上の証明を用いた。詳細は本文第9節を参照。

Mac、elan 管理下の Lean 4.38.0-rc2、Python 3 を使用。次のコマンドは Paper05 フォルダ内で実行する。本文関連21件の検査は Mathlib 不要。

```sh
python3 Paper05Fix4/recheck.py --main
```

補足10件だけを検査する場合、次のコマンドは既存の ~/Documents/Research を Mathlib プロジェクトとして読む。

```sh
python3 Paper05Fix4/recheck.py --supplement
```

場所が異なる場合は、同じ Lean 版で Mathlib をビルド済みのプロジェクトのルートを指定して、本文関連と補足の両方を検査する。

```sh
python3 Paper05Fix4/recheck.py /path/to/mathlib-project
```

補足の別定式化を標準ライブラリだけで検査するには次を使用する。元版と別々に読み込む。

```sh
python3 Paper05Fix4/recheck.py --std
```

検査器は一時コピーに対して import 等を調整する。直接ファイルを開く場合と条件が異なる。元の手順と変更点は [実行ガイド](Paper05Fix4/README.txt) に記載。Mathlib のリビジョンは未記録である。

## 第8節の計算結果を再現する

Python 3 の標準ライブラリのみを使用。最適化を無効にし、assert を有効にする。

```sh
python3 -B Paper05Fix4/src/verify5.py
python3 -B checks/enumerate_trees.py regenerated
cmp results/summary.csv regenerated/summary.csv
cmp results/trees.csv regenerated/trees.csv
python3 -B checks/crosscheck.py
```

[検算の実行結果](results/verification.txt) の数値行は q、候補数、木の数、全境界を使える木の数、列挙した選択数、幅の検査数の順。最後の2列は q≤6 のみ集計し、7と8では0を表示する。別に、[選択の再集計](checks/enumerate_trees.py) は q≤8 の全4,995件で、単独・二か所の実挿入で得た適合関係からクリークを数え、動的計画法の総数と最大値を照合する。木の生成には同じ alltrees を使う。

### CSV の読み方

- summary.csv の列は辺数、候補数、木の数、全境界を使える木の数、最大の N(T)、最大値を達成する木の数。
- trees.csv は辺数 q と同じ辺数内の連番 id_within_q で行を識別する。edges_by_weight は重みの昇順に並べた「小さい端点:大きい端点」。N は空選択込みの総数、B は採用可能な境界数の最大値。
- one_maximum_choice は B を実現する「境界:元の親ラベル」の列である。attains_max_N はその木の N が同じ q で最大なら1、それ以外は0。
- 元のラベルを区別して数える。同型な木を一つにまとめていない。

配布時の整合性は macOS で `shasum -a 256 -c SHA256SUMS` を実行して確認できる。PDF は XeLaTeX、Noto Serif CJK JP、Noto Sans CJK JP で組版した。
