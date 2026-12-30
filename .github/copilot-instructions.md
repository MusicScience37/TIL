# Copilot 向けの指示

## Python パッケージのアップデート

Python パッケージのアップデートは以下のようにします。

1. コンソールでリポジトリのルートディレクトリに移動しておきます。
2. コマンド `uv sync --upgrade` を実行します。
3. コマンド `uv tree --outdated --depth 1` を実行し、`(latest: ...)` と表示されたパッケージについて、
   コマンド `uv add --group <group> "<package>>=<latest>,<<next major>"` を実行します。
   （`[project]` の `dependencies` に記載されているパッケージの場合は `--group <group>` を付けません。）
4. 再度 `uv sync --upgrade` を実行します。
5. ビルドを確認します。

## ビルド

ビルドは以下のようにします。

1. コンソールでリポジトリのルートディレクトリに移動しておきます。
2. コマンド `uv run ./build.sh` を実行し、ビルドを行います。
   このときに警告やエラーがないかどうかチェックしておきます。
