# ADR-0001: Mac 専用アプリとして Swift（SwiftUI + AppKit）で作る

- ステータス: 採用
- 日付: 2026-12-02

## 背景

Skitch のような画像注釈アプリを作る。求めることは次のとおり。

- Web アプリではなく macOS ネイティブのクライアントアプリにする
- 高速に起動し、画像を扱っても重くならない
- macOS で動くバイナリを出力できる
- 堅牢に作れる

対象は Mac だけでよく、Windows や Linux 版は作らない。

当初は Rust を候補にしていた。速く起動すること、ネイティブのバイナリを出せること、所有権の仕組みで堅牢に作れることが理由だった。

## 決定

Swift 6 で作る。画面は SwiftUI を基本とし、注釈を描く部分など細かい制御が要るところは AppKit を使う。
ビルドは Swift Package Manager で行い、対象は macOS 14 以降とする。

## 検討した選択肢

| 選択肢 | 判断 | 理由 |
|---|---|---|
| **Swift（SwiftUI + AppKit）** | 採用 | ネイティブにコンパイルされ、起動が速い。画像処理は Core Image や Metal で GPU を使える。スクリーンショット（ScreenCaptureKit）、描画（Core Graphics）、クリップボード、ドラッグ&ドロップが標準 API で揃う。Swift 6 は同時並行処理のデータ競合をコンパイル時に検出でき、堅牢さの要件も満たす |
| Rust（objc2 / gpui / iced / egui / Slint） | 不採用 | 言語の性能と堅牢さは十分。ただし Mac ネイティブの GUI を作る手段が成熟していない。objc2 で AppKit を呼ぶと記述が重く `unsafe` も増える。gpui などは部品を自前で描くので、Mac らしい操作にならない。初めて触る言語で GUI の未成熟さにもぶつかると、二重に苦労する |
| 画面は Swift、処理は Rust（UniFFI などでつなぐ） | 今は不採用 | 注釈アプリの処理は Core Image で足りる見込み。Swift だけで性能が足りなくなったら、その処理だけ Rust に移すことを検討する |
| C++（Qt） | 不採用 | 他の OS にも対応したいときの候補。Mac 専用なので利点がない。ライセンスとビルドの手間がかかる |
| Dart（Flutter） | 不採用 | 部品を自前で描くので Mac らしくない。スクリーンショットなど Mac の API には結局 Swift のプラグインが要る |
| Kotlin（Compose Multiplatform） | 不採用 | JVM なので起動が遅く、「速く起動する」という要件に合わない |
| Electron / Tauri | 対象外 | 画面を Web 技術で作るので、ネイティブアプリという要件に合わない |

## 結果

- Mac 以外には移植できない。Mac 専用と決めたので受け入れる
- **開発には Xcode が必要。** macOS 27 の SDK では SwiftUI の `@State` や Swift Testing の `@Test` がマクロで実装されていて、その実装は Xcode にしか入っていない。Command Line Tools だけではアプリ本体とテストがビルドできない
- 性能の要件は Xcode の Instruments で計測して確かめる
- Xcode プロジェクトではなく Swift Package Manager で管理する。設定がテキストで差分を見やすく、Xcode でもそのまま開ける。`.app` にまとめる処理は `scripts/bundle-app.sh` で行う
- 注釈のモデルと描画ロジックは UI に依存しない `ScotchCore` に分け、テストはそこに書く
