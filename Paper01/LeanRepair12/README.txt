第1論文　LeanRepair12　Mac / Lean 4.38.0-rc2
ZIP を ~/Downloads で展開しターミナルで実行します。

cd ~/Downloads
python3 LeanRepair12/recheck.py ~/Documents/Research

A は Std のみで検査します。A だけの場合は末尾のプロジェクト指定を省いてください。
B は指定したプロジェクトの既存 Mathlib を読みます。Lake は呼び出しません。
元の ExtensionBase.lean の import Mathlib の1行だけ一時コピーで限定 import に
変更し、残りの元ソースと定義は保存しています。使用した import はログに記録します。
必要時には Batteries.Data.List.Basic を一時領域に再構築します。
元のプロジェクトに書き込みません。時間制限なし。手動で止める場合は Control+C。
結果はホーム直下の Lean12_log_…/report.txt に残ります。

A OK   SixStd.treeExactSix。旧版9の4ファイルに木と親写像の対応を追加。
B1 OK  PathFive.sameGrow、originalSix、graphModel。元の定義との同値と定理の移送。
B2 OK  元の Six.lean そのものを再コンパイルし PathFive.exactSix を検査。
B3 OK  PathFive.treeExactAll。第1論文の主定理を旧木の全辺を残す条件で記述。
LEAN12 OK はこのパッケージの全工程の成功。論文全体の形式検証を意味しません。

モデルの範囲
頂点を既存ラベルで表し、0に向けた辺の関係を使います。各頂点の0への到達、
親の一意性、辺の端点の範囲、重みの正値・単射・全射を Tree に明記しました。
Preserved では旧辺の保存と新しい道を無向隣接で要求します。
orientOld と outward は向きが強制されることを示す補題です。
m≥1 の場合の実現可能性の同値です。任意の頂点型の Mathlib.SimpleGraph.IsTree
からの変換や、写像そのものの一対一対応、全付随結果の再検査は対象外です。
主定理の検査は宣言型の確認と併せて行ってください。

版12の変更点
Spacing.lean の定数和を自然数の帰納法で証明する補題 rangeConstNat に置換。
定義・定理の主張は変更していません。
