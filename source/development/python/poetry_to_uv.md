# Poetry から uv への移行

Poetry から uv への移行についてまとめる。

## uv のインストール

uv がインストールされていない環境の場合、以下のようにインストールする。

```bash
apt-get update
apt-get install pipx
pipx install uv
```

## pyproject.toml の設定

### メイン以外の依存パッケージの記載

poetry で `[tool.poetry.group.xxx.dependencies]` （`xxx` にグループ名が入る）に記載していたメイン以外の依存パッケージは `[dependency-groups]` に移す。

`[dependency-groups]` のパッケージまでインストールするために、以下の設定を追加する。
デフォルトでは `dev` グループのみになっている。

```toml
[tool.uv]
default-groups = "all"
```

### ビルドバックエンド

poetry ではビルドバックエンドとして `poetry-core` を使用していたが、uv 用のものに切り替えて以下のようにする。
（バージョンは適宜見直す。上限を指定しないと `uv build` の実行時に警告が出る。）

```toml
[build-system]
requires = ["uv_build>=0.14.0,<0.15"]
build-backend = "uv_build"
```

### ライセンスファイルの表記

uv でライセンスのファイルをパッケージに含めるには、以下の記載が必要。

```toml
[project]
license-files = ["LICENSE.txt"]
```

### クールダウンの設定

poetry では `poetry.toml` で行っていたクールダウンの設定を `pyproject.toml` に以下のように記載する。
（ここでは 3 日間のクールダウン。）

```toml
[tool.uv]
exclude-newer = "3 days"
```

## 環境の設定（Docker コンテナ用）

Docker コンテナ内で uv を使用する場合、環境変数 `UV_LINK_MODE="copy"` を設定する。
マウントしているディレクトリにあるファイルを参照するようなインストールになる場合にこの設定がないとエラーになる。

## ロックファイルの更新

以下のようにロックファイルを uv 用に作り直す。

```bash
uv lock
rm -r .venv
uv sync --python 3.13
rm poetry.lock poetry.toml
```

## コマンドの移行

以下のようにコマンドを色々移行する。

| poetry                                | uv                      |
| :------------------------------------ | :---------------------- |
| `poetry install`                      | `uv sync`               |
| `poetry run <cmd>`                    | `uv run <cmd>`          |
| `poetry add <pkg>`                    | `uv add <pkg>`          |
| `poetry add -G doc`                   | `uv add --group doc`    |
| `poetry update`                       | `uv sync --upgrade`     |
| `poetry lock`                         | `uv lock`               |
| `poetry env use 3.13` + `poetry sync` | `uv sync --python 3.13` |
| `poetry build`                        | `uv build`              |
| `poetry publish`                      | `uv publish`            |

## その他

- Python のバージョンは `UV_PYTHON` 環境変数で指定することが可能。
- CI において Python パッケージのキャッシュを用意する場合は、 `uv cache prune --ci` というコマンドを実行してからキャッシュを作成すると良い
  ([参考](https://docs.astral.sh/uv/concepts/cache/#caching-in-continuous-integration))。
  キャッシュのディレクトリは `UV_CACHE_DIR` 環境変数で指定することが可能。
