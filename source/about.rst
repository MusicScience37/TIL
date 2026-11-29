本サイトについて
====================

TIL (Today I Learned) は「今日学んだこと」という名前の通り、
学んだことを書きためていくもので、GitHub 上で広がっているという。

- `Githubのリポジトリ「TIL」を使って小さなアウトプットを習慣化する - Qiita <https://qiita.com/nemui_/items/239335b4ed0c3c797add>`_
- `GithubでTILというリポジトリが流行りつつあるのかもしれない - 生涯未熟 <https://syossan.hateblo.jp/entry/2016/02/16/144305>`_

.. note::

    2021/7/1 時点で「Today I Learned」で GitHub 上を検索したところ、6145 件ヒットした。

TIL を通して自分が困って調べたことをまとめて書いておくことで、
再び同じ問題にぶつかったときに調べ直さなくて良くなる効果がある。

文書の形式としては、比較的簡単に書ける Markdown を使用することが多いようである。

本サイトは 2019/12/6 のコミットから始まり、
Sphinx とその拡張機能を利用してソースコードや図、数式、グラフなどを含ませつつ、
調査したことや実験したことなどをまとめている。
軽い備忘録として書いているページから、他人への説明用を兼ねて書いたページまで、
様々なレベルのやる気で書かれたページが存在するため、
内容の品質はページによって大幅に異なる。

運用
-----------

.. uml::

    !include <logos/docker-icon.puml>
    !include <logos/gitlab.puml>

    cloud "<$docker-icon,color=DodgerBlue>\nDocker Hub" as hub {
        node "musicscience37/sphinx-doxygen image" as ci_image
    }

    cloud "<$gitlab,color=OrangeRed>\nGitLab.com" as gitlab {
        database "TIL repository" as repo
        component "GitLab CI" as ci
        database "GitLab Pages" as pages

        repo --> ci : 読み込み
        ci_image --> ci : 読み込み
        ci --> pages : 出力
    }

    note right of pages : https://musicscience37projects.gitlab.io/documents/til\nでアクセス

    node "DNS\nmusicscience37.com" as dns
    dns -up-> pages : til.musicscience37.com CNAME musicscience37projects.gitlab.io.
    note right of dns : https://til.musicscience37.com/\nで TIL へアクセスできるように設定

リポジトリ
----------------

- `GitLab の TIL リポジトリ <https://gitlab.com/MusicScience37Projects/documents/til>`_
  （作業用）
- `GitHub の TIL リポジトリ <https://github.com/MusicScience37/TIL>`_
  （ミラー）

主なツール
-----------------

- `Sphinx <https://www.sphinx-doc.org/en/master/>`_

  - Restructured Text の形式で書いた文章を HTML, CSS, Javascript によるサイトへ変換する。
  - ただ Markdown を書く場合に比べて環境構築は多少手間がかかるが、
    環境構築後はテキストの文章を書くだけで見た目の整ったページを作ることができ、
    拡張機能を用いて数式や UML などを挿入することもできる。

    .. csv-table:: 使用している拡張機能
        :header-rows: 1
        :widths: auto

        名前, 用途
        sphinx.ext.todo, TODO の記載。
        sphinx.ext.mathjax, 数式の記載。
        myst_nb, Jupyter Notebook と Markdown によるページの追加。主に Plotly ライブラリを用いたグラフの描画に用いている。
        sphinxcontrib.plantuml, PlantUML による UML の描画。
        sphinxext.opengraph, Open Graph 用のメタデータの追加。
        sphinxcontrib.bibtex, BibTeX による参考文献の追加。

  - Sphinx で生成するサイトの見た目を制御するテーマとして、本サイトでは
    `sphinx-book-theme <https://sphinx-book-theme.readthedocs.io/>`_
    をベースに配色と文字サイズを調整したものを使用している。

- `Poetry <https://python-poetry.org/>`_

  - Python の仮想環境を管理するツール。
  - Python パッケージのバージョンを作業環境と CI 環境で揃えるために使用する。

ライセンス
------------------------

.. image:: https://i.creativecommons.org/l/by/4.0/88x31.png
    :alt: クリエイティブ・コモンズ・ライセンス
    :target: http://creativecommons.org/licenses/by/4.0/

本サイトは
`クリエイティブ・コモンズ 表示 4.0 国際 ライセンス <http://creativecommons.org/licenses/by/4.0/>`_
の下に提供している。

なお、本サイトで使用している下記のアイコンは
`KIcon リポジトリ <https://gitlab.com/MusicScience37/kicon>`_
で別に管理しており、別のライセンスになっている。

.. image:: https://kicon.musicscience37.com/KIcon.svg
    :width: 100px
