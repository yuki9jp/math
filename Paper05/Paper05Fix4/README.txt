補足の標準ライブラリ版（Mathlib不要）
cd ~/Downloads
python3 Paper05Fix4/recheck.py --std

成功表示 PAPER05 STD OK (10/10) / List formulation only
src/Portable.lean を一時領域で Transfers.lean として単独検査する。
元版との同時 import は不可。有限個の葉の添字をリスト L で列挙し、重みの保存を
List.Perm で表す。cyclic は L.map σ が L の並べ替えであることを仮定する。
signedBalance と evenMoments の総和は L 上で計算する。重複があればその回数だけ数える。
この検査は Mathlib 版のコンパイルや両定式化の同値性の検査を含まない。

以下は元の Mathlib 版。Mathlib から Batteries などにまたがる invalid header に対し
インストール済みソースがそろっていれば一時領域内での再構築を試す。
補足のみ再検査（既定プロジェクト ~/Documents/Research）
cd ~/Downloads
python3 Paper05Fix4/recheck.py --supplement
成功表示 PAPER05 SUPPLEMENT OK (10/10)
本文4ファイルは前版と同一。以下は全体の再検査手順。

第5論文　葉の同時挿入　Lean 4.38.0-rc2 / Mac
Downloads に展開してターミナルで実行
cd ~/Downloads
python3 Paper05Fix4/recheck.py ~/Documents/Research

本文関連のみなら python3 Paper05Fix4/recheck.py --main
Pythonの列挙だけなら python3 Paper05Fix4/recheck.py --python
時間制限なし。Control+C で停止可能。ログは ~/Paper05_log_…/ に保存。
既存の研究プロジェクトには書き込まない。Lake は不使用。補足のみ既存の Mathlib が必要。

本文関連（21宣言）
InsertionTests 8件　単独・二境界検査の増分、任意幅の区間被覆、星の接続に必要なラベルと重みの計算。
SlotState 4件　初期状態、遷移、更新、区間包含の同値条件。
Compression 4件　実際の候補点が区間端点であるという仮定で、更新後の等号と3座標＋1ビットからの復元を確認。
CountBound 5件　第6節の数え上げを受けた漸化式の評価。追加項の比較、全候補を許すときの床関数の等式、条件付き上界。
木の定義からの同時挿入定理全体、最適化の正しさと計算量全体、選択と漸化式の対応、星での達成の証明は紙上の議論を含む。

補足（10宣言）
Transfers　親の変更、重み保存、倍率に関する補助結果。本文の主結果とは独立。

src の原本のハッシュを照合し、一時領域で検査。本文関連は Mathlib の一括読込を避けるため
InsertionTests の import を Std に替え、自然数上の存在一意記号を存在と一意性に展開。
SlotState の自然数記号を Nat と表記する。Transfers は利用可能な Mathlib の個別 import に置換。
実際に使用した各ソースはログにも保存する。各 #print axioms の出力を検査して
propext, Classical.choice, Quot.sound 以外の依存や sorryAx、出力欠落を失敗扱いとする。
PAPER05 MAIN OK (21/21) は本文関連の通過、PAPER05 LEAN OK (31/31) は補足を含む通過。

Mathlib.Tactic.ByContra の直接読込を除外。補足で Mathlib の invalid header が出たときは、対応するローカルソースがあれば一時領域で再構築を試みる。
