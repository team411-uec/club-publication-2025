// team411 Record 2026 - 部誌
// 制作: team411 経営企画本部

#set document(
  title: "team411 Record 2026",
  author: "team411",
)

#set page(
  paper: "a4",
  margin: (x: 2cm, y: 2.5cm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 9pt, fill: gray)
      team411 Record 2026
      #h(1fr)
      #counter(page).display()
    ]
  },
)

#set text(
  font: ("Noto Sans JP", "Hiragino Kaku Gothic Pro", "Yu Gothic"),
  size: 10pt,
  lang: "ja",
)

#set heading(numbering: "1.1")
#set par(justify: true, leading: 0.8em)

#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  set text(size: 18pt, weight: "bold")
  let num = counter(heading).get().first()
  block(above: 2em, below: 1em)[
    #if num < 10 [0]#num #it.body
  ]
}

#show heading.where(level: 2): it => {
  set text(size: 14pt, weight: "bold")
  block(above: 1.5em, below: 0.8em)[#it]
}

#show heading.where(level: 3): it => {
  set text(size: 12pt, weight: "bold")
  block(above: 1em, below: 0.5em)[#it]
}

// リンクスタイル
#show link: it => {
  set text(fill: rgb("#0066cc"))
  underline(it)
}

// ========================================
// 表紙
// ========================================
#page(header: none, footer: none)[
  #set align(center + horizon)
  #block(width: 100%)[
    #text(size: 48pt, weight: "bold")[team411]
    #v(0.5em)
    #text(size: 28pt)[Record 2026]
    #v(3em)
    #text(size: 14pt, fill: gray)[
      活動記録・知見共有・引継ぎのための部誌
    ]
    #v(5em)
    #text(size: 12pt)[
      電気通信大学 公認学生団体\
      team411
    ]
    #v(2em)
    #text(size: 11pt, fill: gray)[2026年3月発行]
  ]
]

// ========================================
// 目次
// ========================================
#page(header: none)[
  #set align(left)
  #text(size: 18pt, weight: "bold")[目次]
  #v(1em)
  #outline(
    title: none,
    indent: 1.5em,
    depth: 2,
  )
]

// ========================================
// 00 はじめに
// ========================================
= はじめに

== 発行目的

本誌「team411 Record 2026」は、team411の2025年度の活動を記録し、知見を共有するために発行されました。
主な目的は以下の通りです：

- *活動記録の保存* — 各プロジェクト・イベントの成果を文書として残す
- *知見の共有* — 技術的な学びや運営ノウハウを後輩に伝える
- *引継ぎの強化* — 次年度への円滑な引継ぎを支援する

おしゃれさより*検索性・参照性・引継ぎやすさ*を優先した構成としています。

== team411概要

#table(
  columns: (auto, 1fr),
  stroke: none,
  row-gutter: 0.5em,
  [*正式名称*], [team411],
  [*区分*], [電気通信大学 公認学生団体],
  [*設立*], [2016年],
  [*活動拠点*], [電気通信大学 調布キャンパス],
  [*部員数*], [約80名（2025年度）],
  [*活動内容*], [ソフトウェア開発、LT会、ハッカソン参加、新入部員研修など],
)

#v(1em)

team411は、ソフトウェア開発を中心に活動する学生団体です。
プロダクト開発、受託開発、技術イベントの開催など、幅広い活動を行っています。

== 本誌の構成

#table(
  columns: (auto, 1fr),
  stroke: (x, y) => if y == 0 { (bottom: 1pt) },
  inset: 8pt,
  [*章*], [*内容*],
  [00 はじめに], [発行目的・team411概要・本誌の構成],
  [01 Operations], [組織構成・運営課題と施策・Decision Log],
  [02 Archive], [LT資料・ハッカソン・UPoC・研修・調布祭],
  [03 Projects], [各PJ概要・進捗・技術スタック・課題・次フェーズ],
  [— 奥付], [クレジット・引継ぎメモ・連絡先],
)

#text(size: 9pt, fill: gray)[
  ※ 04 Columns（技術コラム・失敗談）は今回は省略しています。
]

// ========================================
// 01 Operations
// ========================================
= Operations

== 組織構成

team411は4つの本部とLab部門で構成されています。

=== 経営企画本部

サークル全体の運営・企画を担当する本部です。

#table(
  columns: (auto, 1fr),
  stroke: none,
  row-gutter: 0.3em,
  [*2024年度 前期本部長*], [木村慎之介],
  [*2024年度 後期本部長*], [久田友夢],
  [*2025年度 前期本部長*], [斉藤睦望],
  [*2025年度 後期本部長*], [木上雄亮],
)

主な業務：
- 全体ミーティングの運営
- 部費管理・予算策定
- 新入部員勧誘・研修企画
- 調布祭出展統括
- 引継ぎ資料作成

=== プロダクト事業本部

自社プロダクトの開発・運用を担当する本部です。

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*本部長*], [笹倉渉稜],
)

主な業務：
- UPoC（ユーピーオーシー）プロジェクト管理
- 自社プロダクトの開発支援
- プロジェクトリーダーの育成

=== ソリューション事業本部

受託開発・外部案件を担当する本部です。

#table(
  columns: (auto, 1fr),
  stroke: none,
  [*本部長*], [菱山和達],
)

主な業務：
- 外部からの開発案件獲得
- 受託プロジェクトの管理
- クライアント対応

=== 管理本部

総務・人事・広報を担当する本部です。

#table(
  columns: (auto, 1fr),
  stroke: none,
  row-gutter: 0.3em,
  [*2025年度 前期本部長*], [鈴木達也],
  [*2025年度 後期本部長*], [斉藤睦望],
)

主な業務：
- 部員名簿管理
- Webサイト・SNS運用
- 備品管理
- 会議議事録作成

=== Lab部門

技術的な研究・学習活動を行う部門です。

#table(
  columns: (auto, 1fr),
  stroke: none,
  row-gutter: 0.3em,
  [*2025年度 前期代表*], [木上雄亮],
  [*2025年度 後期代表*], [内藤朗磨],
)

主な活動：
- LT会の開催
- 技術勉強会
- 活動報告書の作成

== 運営課題と施策（2025年度）

=== 課題1：情報の分散

*問題*：Notion、Discord、Googleドライブなど複数のツールに情報が分散し、必要な情報へのアクセスが困難。

*施策*：
- Notionをメインの情報ハブとして整備
- 重要リンクのインデックスページ作成
- 定期的な情報整理（アーカイブ運用）

=== 課題2：引継ぎの形骸化

*問題*：代替わり時に暗黙知が失われ、同じ問題を繰り返す。

*施策*：
- 引継ぎドキュメントのテンプレート化
- 引継ぎミーティングの必須化
- 本部誌（本ドキュメント）の定期発行

=== 課題3：新入部員の定着率

*問題*：入部後に活動が見えづらく、モチベーション低下。

*施策*：
- 新入部員研修の充実
- メンター制度の導入
- プロジェクト配属の早期化

== Decision Log（主要な意思決定記録）

2025年度に行われた主要な意思決定を記録します。

#table(
  columns: (1fr, 2fr, auto),
  stroke: (x, y) => if y == 0 { (bottom: 1pt) },
  inset: 8pt,
  [*Decision*], [*概要*], [*Status*],
  [Decision 1], [（詳細はNotionを参照）], [Approved],
  [Decision 2], [（詳細はNotionを参照）], [Approved],
  [Decision 3], [（詳細はNotionを参照）], [In review],
)

#text(size: 9pt, fill: gray)[
  詳細なDecision Logは Notion「Recent Decisions」データベースを参照してください。
]

// ========================================
// 02 Archive
// ========================================
= Archive

== LT会資料

2025年度に開催されたLT会の発表資料一覧です。

=== 調布祭LT会（2025年11月）

調布祭で一般来場者向けに開催したLT会です。

#table(
  columns: (1fr, 1fr),
  stroke: (x, y) => if y == 0 { (bottom: 1pt) },
  inset: 8pt,
  [*発表者*], [*タイトル*],
  [伊藤 啓太], [ウェブサービスで手軽な通知を提供する],
  [斉藤 睦望], [むつみんの開発環境],
  [木上 雄亮], [（タイトル未設定）],
  [宮尾 旺佑], [快適なRemote Desktop環境],
  [内藤 朗磨], [タスク管理のすすめ],
  [山本 慶], [見やすいスライドの作り方],
  [亀谷 友紀], [タスク管理を一周回ってNotionでやっている話],
)

#text(size: 9pt, fill: gray)[
  スライド資料は Notion「LT会資料」データベースに格納されています。
]

=== 部内LT会

部員向けに定期開催しているLT会です。技術共有・知見の交換の場として活用されています。

#link("https://www.notion.so/LT-2a1b848e733b80c59b73eecbefdb00d5")[→ LT会部内勧誘で話す話（Notion）]

== ハッカソン参加記録

2025年度のハッカソン参加実績：

- 技育展
- 技育CAMPハッカソン
- その他学外ハッカソン

#text(size: 9pt, fill: gray)[
  詳細な参加記録・成果物はNotionを参照してください。
]

== UPoC（University Proof of Concept）

UPoCは、team411独自のプロダクトコンテスト兼インキュベーションプログラムです。

=== 2025年度 プロジェクト一覧

#table(
  columns: (1fr, auto, 1.5fr),
  stroke: (x, y) => if y == 0 { (bottom: 1pt) },
  inset: 8pt,
  [*プロジェクト名*], [*PM*], [*プレゼン資料*],
  [りさナビ], [亀谷], [#link("https://docs.google.com/presentation/d/1lu2nTPLh8NZ2VfdzE3UT5h5mbSid6JVj/edit")[Google Slides]],
  [もしもし], [松永], [—],
  [Douit], [伊藤（秀）], [#link("https://docs.google.com/presentation/d/1zsVkWMUtB26m1htyahLVMb8-GjSWEONqi5XlDWtDU1w/edit")[Google Slides]],
  [e-git], [岡村], [—],
  [自宅4De], [岡村], [—],
  [Air Steno], [久田], [#link("https://drive.google.com/file/d/1Fxwj-rIKyXBy5LVE1FJgthStvZvfY5k7/view")[Google Drive]],
  [SideAssist+], [伊藤], [#link("https://docs.google.com/presentation/d/1LeK4CmJyzyw4svTD1j1Ghm_59CCvuKTX/edit")[Google Slides]],
  [z-time], [中村 百絵], [—],
  [ゆるユニ], [斉藤 睦望], [—],
)

=== 過去のUPoCプロジェクト（参考）

#table(
  columns: (1fr, auto, auto),
  stroke: (x, y) => if y == 0 { (bottom: 1pt) },
  inset: 8pt,
  [*プロジェクト名*], [*年度*], [*PM*],
  [Megully], [2024], [—],
  [Saycret], [2024], [—],
  [Heatlog], [2024], [—],
  [uBoard], [2024], [塩入],
  [SideAssist], [2024], [伊藤(大)],
  [Denly], [2024], [石井],
  [リア広告], [2024], [東],
  [MO], [2023], [伊藤],
  [Osansaku], [2023], [東],
  [りさじゅう], [2023], [岡村],
)

== 新入部員研修

=== 2025新入部員研修

2025年度の新入部員研修は、未経験者・経験者に分かれたカリキュラムで実施されました。

#table(
  columns: (auto, 1fr),
  stroke: none,
  row-gutter: 0.3em,
  [*研修期間*], [2025年4月〜6月],
  [*対象*], [2025年度新入部員],
  [*形式*], [未経験者向け / 経験者向けの2トラック制],
)

==== 研修内容

*未経験者向け*：
- プログラミング基礎（JavaScript/TypeScript）
- Web開発入門
- Git/GitHub使用方法
- チーム開発体験

*経験者向け*：
- 自由テーマでの開発
- メンターによるサポート
- 成果発表会での発表

==== 関連リンク

- #link("https://www.notion.so/2025-1f2b848e733b8034b336f9ba0c696f13")[2025新入部員研修ハブ（Notion）]
- #link("https://www.notion.so/2025-1dab848e733b804aa914e4740b465dab")[2025新入部員研修企画書（Notion）]
- #link("https://www.notion.so/2025-238b848e733b80538071d49a76460bf0")[2025新入部員研修報告書（Notion）]

==== 研修成果発表会

研修の集大成として成果発表会を開催しました。

- 未経験者研修成果発表会
- 経験者研修成果発表会

#text(size: 9pt, fill: gray)[
  発表会の写真・記録はNotionを参照してください。
]

== 調布祭

=== 調布祭2025

2025年11月に開催された調布祭への出展記録です。

#table(
  columns: (auto, 1fr),
  stroke: none,
  row-gutter: 0.3em,
  [*開催日*], [2025年11月],
  [*出展内容*], [LT会、プロダクト展示、技術デモ],
)

==== 実施内容

- *LT会*：一般来場者向けの技術発表
- *プロダクト展示*：team411で開発したプロダクトのデモ
- *部員勧誘*：新入部員獲得のための説明会

==== 関連リンク

- #link("https://www.notion.so/2025-2ecb848e733b801486a2c53f51691962")[調布祭引継ぎ資料(2025)（Notion）]
- #link("https://www.notion.so/LT-2b9b848e733b801fa6a9cb69c087eb15")[調布祭LT会資料（Notion）]

==== 議事録一覧

調布祭準備の議事録は以下にアーカイブされています：

#text(size: 9pt)[
  - 2025調布祭議事録（2025年11月22日）
  - 2025調布祭議事録（2025年12月26日）
  - 2025調布祭議事録（2026年1月18日）
  - その他の議事録はNotionを参照
]

// ========================================
// 03 Projects
// ========================================
= Projects

== プロジェクト概要

team411では、UPoC以外にも様々なプロジェクトが進行しています。

=== プロジェクト配属の流れ

1. プロジェクト配属希望フォームに回答
2. PMとの面談
3. プロジェクトへの配属決定
4. 開発開始

#link("https://www.notion.so/1fab848e733b80d2a4f1cef24a3928a0")[→ プロジェクト配属希望フォーム（Notion）]

=== プロジェクトリーダーになるには

プロジェクトを立ち上げたい方は、以下を参照してください：

- #link("https://www.notion.so/94ac7404620d4700bed8f9d90fe0dd1e")[新規プロジェクトの申請について（Notion）]
- #link("https://www.notion.so/dadf485fc09e4e21920d1addef827957")[プロジェクトリーダーになりたい人へ（Notion）]

=== プロジェクト終了の手続き

プロジェクトを終了する際は、終了報告を行ってください：

#link("https://www.notion.so/1acb848e733b80da9fdbf86018fca4cb")[→ プロジェクトの終了について（Notion）]

== 2025年度 主要プロジェクト

=== UPoCプロジェクト（再掲）

UPoCプロジェクトについては「02 Archive → UPoC」を参照してください。

=== 受託プロジェクト

ソリューション事業本部管轄の受託案件は、守秘義務の関係上、詳細を本誌には記載していません。
関係者は直接ソリューション事業本部に問い合わせてください。

== 技術スタック傾向（2025年度）

2025年度のプロジェクトで使用された主な技術：

=== フロントエンド

- *フレームワーク*：React, Next.js, Vue.js
- *言語*：TypeScript
- *スタイリング*：Tailwind CSS

=== バックエンド

- *言語*：TypeScript (Node.js), Python, Go
- *フレームワーク*：Express, FastAPI, Hono
- *データベース*：PostgreSQL, MySQL, MongoDB

=== インフラ・その他

- *クラウド*：AWS, GCP, Vercel, Cloudflare
- *CI/CD*：GitHub Actions
- *コミュニケーション*：Discord, Notion

// ========================================
// 奥付
// ========================================
#pagebreak()

#set heading(numbering: none)

= 奥付

== クレジット

#table(
  columns: (auto, 1fr),
  stroke: none,
  row-gutter: 0.5em,
  [*発行*], [team411],
  [*発行日*], [2026年3月],
  [*制作*], [経営企画本部],
  [*制作ツール*], [Typst],
)

== 引継ぎメモ

=== 本誌の更新について

本誌は年度末に更新・発行することを想定しています。
更新時は以下の点に注意してください：

1. Notionの最新情報を反映する
2. 各本部長・代表に内容確認を依頼する
3. PDFとしてエクスポートし、適切な場所に保存する

=== Typstについて

本誌はTypstで制作されています。Typstは新しい組版システムで、LaTeXより簡潔に記述できます。

- 公式サイト：#link("https://typst.app/")[typst.app]
- ソースファイル：`main.typ`

== 連絡先

#table(
  columns: (auto, 1fr),
  stroke: none,
  row-gutter: 0.3em,
  [*公式サイト*], [https://team411.net/],
  [*Twitter/X*], [\@team411_uec],
  [*Discord*], [部員向け Discord サーバー],
  [*Notion*], [部員向け Notion ワークスペース],
)

#v(2em)

#align(center)[
  #text(size: 9pt, fill: gray)[
    © 2026 team411. All rights reserved.\
    本誌の内容は team411 部員への情報提供を目的としています。
  ]
]
