# Android 繁體中文語言資源

目前專案原本沒有 ARB、`strings.xml` 或 Flutter locale 資源；介面文字散落在
`lib/` 的 Dart 檔案中。`lib/l10n/zh_tw.dart` 現在集中保存 Android 介面的繁體中文
文字與含動態值的格式化方法。

後續新增 UI 文字應先加入 `ZhTw`，再由元件引用。現有尚未遷移的舊元件文字仍需逐檔
替換；本檔案不會自動覆蓋 Dart 中的硬編碼字串。
