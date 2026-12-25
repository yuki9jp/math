第6版　keepFourStep と uniform の証明を修正。Linux での検査に用いた分割後のファイルと出力を evidence に収録。
第5版　GSmall34 を GSmall3、GKeepFour、GSmall4 に分割。small4 の非実現性を不変条件で証明する構成に変更。
第4版　GBlocks の plain、special、twin の証明を変更。
第3版　GTally.takeOne の書き換えを修正。Mathlib の保存先は前版と共通です。
第2版　GCentral の包含関係2件と neq の引数を修正。Paper04Local の Mathlib を再利用します。
第4論文　対称な変位多重集合をもつ順列の連結閾値
Mac 用・Lean 4.38.0-rc2 と同梱の Lake、Git、Python 3 が必要です。
ダウンロード後、展開して実行します。

cd ~/Downloads
python3 Paper04Local6/recheck.py ~/Documents/Research

初回はネット接続と数GB以上の空き容量を推奨。元の研究フォルダからは
lake-manifest.json の Mathlib のコミット番号を読み、元の .lake は使用しません。
GitHub から公式 mathlib4 の該当コミットを取得し、Lake で依存パッケージと
公式ビルドキャッシュを取得します。研究原稿・証明ファイルの送信は行いません。
保存先は ~/Library/Caches/Paper04Local と ~/.cache/Paper04Local です。
初回の版を固定します。再開は同じコマンドです。時間制限なし。中断は Control+C。
以前の Paper04Fix2 はそのまま残せます。ログは ~/Paper04_log_… に保存します。
取得が失敗したときは、失敗工程名とその直前の出力を確認してください。
キャッシュの再取得は PAPER04_REFETCH=1 を、B の中間検査の再実行は
PAPER04_FULL=1 を上の python3 コマンドの前に付けます。

成功表示は PAPER04 LEAN OK (22/22)。PAPER04 STD OK (6/6) は A のみ。
4原本を照合後、作業コピーの import を絞り、A と B を分割します。
B の central、far、distant では simp_all の適用範囲を限定します。
実行した Lean ファイルは各ログフォルダに残ります。
A DeficitTwoFull   欠損2の連結閾値。標準ライブラリのみ、6宣言。
B DeficitGrowth    定理2 quantitative、上界 M_le、系3の整数評価 subquadratic ほか7宣言。
C Bridge           定理1 exactTwo と実現の定義の対応、4宣言。AとBに依存。
D RatioCheck       系3 ratioLimit、1宣言。Bに依存。
E Primitive        命題7の非実現性、総和、互いに素であること、狭義不等式、4宣言。
M m d は論文の M_d(2m) を表す。実現は行と列の対のリストで表現する。
リストから通常の順列への解釈は本文第9節参照。巡回長の予想6は未証明であり、検査対象外。

Pythonによる構成の確認は任意で別実行できる。Leanの成功には数えない。
python3 Paper04Local6/recheck.py --python

