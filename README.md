# Scotch

Skitch へのオマージュとして作る、macOS ネイティブの画像注釈アプリ。
スクリーンショットや画像に矢印・枠・文字を貼り付けて、そのまま共有する。

名前は Skitch の響きと、画像に注釈を「貼る」テープ（Scotch tape）から。

## 要件（初期）

- Web アプリではなく macOS ネイティブのクライアントアプリ
- 高速に起動する（画像加工を扱うためパフォーマンス劣化しやすい）
- macOS で動くバイナリを出力できる
- 堅牢な作りにする

## 技術選定

- 言語: Swift 6（SwiftUI + AppKit）
- 対象: macOS 14 以降（Mac 専用）
- ビルド: Swift Package Manager

選定の経緯は [ADR-0001](docs/adr/0001-swift-for-macos-native-app.md) を参照。

## 開発

Xcode が必要。Command Line Tools だけでは SwiftUI と Swift Testing のマクロが使えず、アプリ本体とテストがビルドできない。

```sh
sudo xcode-select -s /Applications/Xcode.app
```

```sh
make run    # デバッグビルドして起動
make test   # ScotchCore のテスト（Swift Testing）
make app    # release ビルドを build/Scotch.app にまとめる
```

## 構成

- `Sources/ScotchCore` — UI を持たない注釈モデルと描画ロジック
- `Sources/Scotch` — SwiftUI / AppKit のアプリ本体
- `Tests/ScotchCoreTests` — ScotchCore のテスト
- `docs/adr` — 設計判断の記録（ADR）
