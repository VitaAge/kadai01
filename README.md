```markdown
# statsコマンド
![test](https://github.com/VitaAge/robosys2026kadai/actions/workflows/test.yml/badge.svg)

標準入力から読み込んだ数値データの基本統計量（個数・合計・平均・中央値・最小値・最大値・標準偏差）を計算して出力するLinuxコマンドです。

## インストール方法
```bash
$ git clone [https://github.com/VitaAge/robosys2026kadai.git](https://github.com/VitaAge/robosys2026kadai.git)
$cd robosys2026kadai$ chmod +x stats

```

## 使い方

標準入力（パイプやリダイレクト）から1行に1つずつ数値を入力します。出力にはラベルが付かないため、そのまま他のコマンドやシェルスクリプトの変数へ渡して加工できます。

### オプション一覧

* なし : 全統計量を上から順に「個数・合計・平均・中央値・最小値・最大値・標準偏差」の順で出力
* `--count` : データ数
* `--sum` : 合計
* `--mean` : 平均値
* `--median` : 中央値
* `--min` : 最小値
* `--max` : 最大値
* `--std` : 標準偏差

## 実行例

### 基本的な実行（全統計量の出力）

```bash
$ seq 5 | ./stats
5
15
3
3
1
5
1.41421

```

### オプションを指定した実行

```bash
$ seq 10 | ./stats --count
10
$ seq 10 | ./stats --sum
55
$ seq 10 | ./stats --mean
5.5
$ seq 10 | ./stats --median
5.5
$ seq 10 | ./stats --min
1
$ seq 10 | ./stats --max
10
$ seq 10 | ./stats --std
2.87228

```

### 小数や負の数を含むデータの計算

```bash
$ printf -- "-10\n0\n10\n" | ./stats --sum
0
$ printf "1.5\n2.5\n3.5\n" | ./stats --mean
2.5

```

### ファイルや他のコマンドとの連携

```bash
# ファイルからリダイレクトで読み込む場合
$ ./stats --mean < data.txt

# 計算結果を変数に代入する場合
$AVG=$(seq 1 100 | ./stats --mean)
$ echo "$AVG"
50.5

```

### エラー時の動作

数値以外の文字列や空の入力、不明なオプションが渡された場合は、標準エラー出力にメッセージを表示して終了ステータス `1` で終了します。

```bash
$ echo "abc" | ./stats
Error: invalid number 'abc'
$echo$?
1

$ seq 5 | ./stats --unknown
Error: unknown option '--unknown'
$echo$?
1

```

## 必要なソフトウェア

* Python
* テスト済みバージョン: 3.10, 3.11, 3.12, 3.13, 3.14



## テスト環境

* Ubuntu 24.04 LTS

## ライセンス

* このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
* © 2026 VitaAGE
