# dev-writing

開発で書く日本語の文章を、構成と文の 2 段で書く・直す Claude Code のプラグイン。

対象は、判断の依頼（質問、方針の相談、未決事項）、PR の本文、レビューの指摘と返信、issue と手順のコメント、設計書と仕様書、調査や進捗の報告、Slack とメール。

| 段 | 見ること | 担当 |
| --- | --- | --- |
| 1. 構成 | 何を書き、何を書かないか。どの順に並べるか。どの粒度で示すか | `dev-writing` skill |
| 2. 文 | 主語と述語、つながり、語の選び方、装飾 | `yomiyasu` skill（[nanaism/yomiyasu](https://github.com/nanaism/yomiyasu) の写し） |

構成の原則は、AI が書いた開発の文章に読み手から返ってきた指摘から組み立てた。

| 読み手の指摘 | 原則 |
| --- | --- |
| 「前提がわからないから判断できない」 | 1. 前提を先に書く |
| 「どう実装を変えるのかわからない」「具体的に」 | 2. 実物で示す |
| 「端的に」「書きすぎ」 | 3. 読み手がすることと、判断に要ることだけを書く |
| 「〜ってなに？」 | 4. 番号、記号、ID、「〜と同じ」で略さない |
| 「混ざっていてわかりづらい」 | 5. 1 つの節に 1 つの役割を持たせる |
| 「結局何を言いたいの？」 | 6. 読み手が最初に知りたいことから並べる |
| 「複雑すぎる」 | 7. 図と表は 1 枚で見渡せるようにする |

## 入れ方

```
/plugin marketplace add cb-21-kenta-miyamoto/dev-writing
/plugin install dev-writing@dev-writing
```

## 使い方

- 新しく書く: `/dev-writing` に、書く文章の種類、読み手、材料（調べた結果、コード、issue）を渡す
- 直す: `/dev-writing` に、原文と、読み手から返ってきた言葉（あれば）を渡す

構成を決めた後、`yomiyasu` を起動して文を推敲する。

## 中身

```
skills/
  dev-writing/            構成の skill
    SKILL.md
    references/
      principles.md       構成の原則 7 つと例
      checklist.md        出す前の通読
      doc-types/          種類ごとの型（判断の依頼、PR、レビュー、issue と手順、設計書、報告、Slack とメール）
  yomiyasu/               nanaism/yomiyasu の skills/yomiyasu の写し。直さない
scripts/
  update-yomiyasu.sh      yomiyasu の写しを upstream から入れ替える
```

## yomiyasu の写し

- いまの版: v3.4.1（upstream の `3979c750`）
- 中身は直さない。不備は upstream の issue へ回す
- 入れ替えは `scripts/update-yomiyasu.sh [タグかコミット]`

## ライセンス

MIT（[LICENSE](./LICENSE)）。`skills/yomiyasu/` は nanaism/yomiyasu（MIT）の写しで、同じフォルダの `LICENSE` と `UNICODE-LICENSE.txt` に従う。
