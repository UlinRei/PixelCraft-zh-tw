import 'package:flutter/material.dart';

import 'dart:async';

import '../editor_controller.dart';

void showExportOptions(BuildContext context, EditorController editor) {
  unawaited(editor.loadExportFolder());
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    constraints: const BoxConstraints(maxWidth: 640),
    builder: (_) => SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * .8,
        ),
        child: AnimatedBuilder(
          animation: editor,
          builder: (context, _) => ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            children: [
              Text(
                '匯出與分享',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  '匯出副本；目前可編輯的專案會保持開啟。精靈圖表請先儲存 PNG，再將 JSON 儲存到同一個資料夾；JSON 會使用實際的 PNG 檔名。',
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('匯出位置'),
                subtitle: Text(
                  editor.exportFolder ?? '每個檔案都詢問儲存位置',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: '選擇匯出資料夾',
                      onPressed: editor.busy ? null : editor.chooseExportFolder,
                      icon: const Icon(Icons.create_new_folder_outlined),
                    ),
                    if (editor.exportFolder != null)
                      IconButton(
                        tooltip: '忘記匯出資料夾',
                        onPressed: editor.busy
                            ? null
                            : editor.clearExportFolder,
                        icon: const Icon(Icons.close),
                      ),
                  ],
                ),
              ),
              for (final entry in [
                (1, 'PNG 圖片', '目前影格；保留完整透明度'),
                (
                  2,
                  'GIF 動畫',
                  '全部影格；GIF 使用 10 毫秒間隔並降低色彩數量',
                ),
                (
                  3,
                  'Aseprite 專案',
                  '可編輯支援的圖層、影格與標籤',
                ),
                (4, '精靈圖表 PNG', '全部影格，以固定格子排列'),
                (
                  5,
                  '精靈圖表 JSON',
                  '包含對應名稱、邊界、時間與標籤',
                ),
              ])
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(entry.$2),
                  subtitle: Text(entry.$3),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Save ${entry.$2}',
                        onPressed: editor.busy || editor.drawing
                            ? null
                            : () => editor.exportArtwork(entry.$1),
                        icon: const Icon(Icons.save_alt),
                      ),
                      IconButton(
                        tooltip: 'Share ${entry.$2}',
                        onPressed: editor.busy || editor.drawing
                            ? null
                            : () => editor.exportArtwork(entry.$1, share: true),
                        icon: const Icon(Icons.share_outlined),
                      ),
                    ],
                  ),
                ),
              if (editor.loadingFile) const LinearProgressIndicator(),
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  editor.error ?? editor.status,
                  style: TextStyle(
                    color: editor.error != null
                        ? Theme.of(context).colorScheme.error
                        : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
