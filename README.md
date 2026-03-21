# team411 部誌 2025

team411の活動記録・知見共有・引継ぎを目的とした部誌プロジェクトです。

## 概要

- **目的**: 活動記録の保存、知見共有、引継ぎの効率化
- **形式**: PDF（電子配布）
- **制作ツール**: [Typst](https://typst.app/)

## セットアップ

### 必要なツール

1. **Typst のインストール**
   ```powershell
   winget install Typst.Typst
   ```

2. **Node.js** (変換スクリプト使用時)
   - [Node.js](https://nodejs.org/) をインストール

### ファイル構成

```
club-publication-2025/
├── main.typ          # Typst ソースファイル（部誌本文）
├── main.pdf          # 生成される PDF ファイル
├── convert.js        # PDF 生成スクリプト
├── package.json      # プロジェクト設定
└── README.md         # このファイル
```

## 使い方

### PDF の生成

#### 方法1: Typst コマンド直接実行（推奨）

```powershell
typst compile main.typ main.pdf
```

#### 方法2: Node.js スクリプト経由

```powershell
node convert.js
```

または npm スクリプトを使用:

```powershell
npm run build
```

### 編集方法

1. `main.typ` をテキストエディタで開く
2. 内容を編集（Typst 記法を使用）
3. PDF を生成して確認

## Typst 記法の基本

```typst
= 見出し1
== 見出し2
=== 見出し3

- 箇条書き項目1
- 箇条書き項目2

*太字* _イタリック_

#link("https://example.com")[リンク文字列]

#pagebreak()  // 改ページ
```

詳細は [Typst Documentation](https://typst.app/docs/) を参照してください。

## 部誌の構成

- **00 はじめに**: 発行目的、team411概要、本誌の構成
- **01 Operations**: 組織構成、運営課題、Decision Log
- **02 ArchiveLT**: 資料アーカイブ、編集方針、参照先
- **03 Projects**: プロジェクト概要と進捗
- **04 Columns**: （初版は省略）
- **05 終わり**: 奥付、引継ぎメモ、連絡先

## Notion との連携

詳細な企画案や議事録は Notion で管理されています:
- 議事録DB: [Notion Link](https://www.notion.so/23fb848e733b800198d7cc3e94e6f32c)
- Wiki DB: [Notion Link](https://www.notion.so/23fb848e733b800387efea0d26f6cb0b)

## トラブルシューティング

### 文字化けが発生する場合

- ファイルのエンコーディングが UTF-8 (BOM なし) であることを確認
- Typst で直接コンパイルすることを推奨（`typst compile main.typ`）

### アンダースコアでエラーが出る場合

Typst では `_` は特殊文字として扱われます。テキスト中で使用する場合はエスケープが必要です:

```typst
YYYYMMDD\_イベント名\_作成者  // OK
YYYYMMDD_イベント名_作成者    // エラー
```

### Typst が見つからない場合

1. Typst が正しくインストールされているか確認:
   ```powershell
   typst --version
   ```

2. PowerShell を再起動して PATH を更新

3. それでも動作しない場合は、直接実行:
   ```powershell
   & "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\Typst.Typst_Microsoft.Winget.Source_8wekyb3d8bbwe\typst-x86_64-pc-windows-msvc\typst.exe" compile main.typ main.pdf
   ```

## 更新手順

1. `main.typ` を編集
2. 内容を確認
3. PDF を生成
4. Git にコミット:
   ```powershell
   git add main.typ main.pdf
   git commit -m "部誌を更新"
   git push
   ```

## ライセンス

ISC License

## 連絡先

- GitHub: [team411-uec/club-publication-2025](https://github.com/team411-uec/club-publication-2025)
- 問い合わせ: team411 運営チーム
