/// PixelCraft Android Traditional Chinese (Taiwan) strings.
///
/// Keep user-facing text here instead of adding new English literals to
/// widgets. Strings with runtime values use small helper methods below so
/// interpolation remains type-safe without requiring a generated ARB file.
library;

abstract final class ZhTw {
  static const appName = 'PixelCraft 中文版';
  static const undo = '復原';
  static const redo = '重做';
  static const save = '儲存';
  static const cancel = '取消';
  static const apply = '套用';
  static const done = '完成';
  static const colors = '色彩';
  static const addColor = '新增色彩';
  static const savedColors = '已儲存色彩';
  static const brushOptions = '筆刷選項';
  static const brushAndShapes = '筆刷與形狀';
  static const brushShape = '筆刷形狀';
  static const stylusPressure = '觸控筆壓力';
  static const filledShapes = '填滿形狀';
  static const layers = '圖層';
  static const addLayer = '新增圖層';
  static const addGroup = '新增群組';
  static const preview = '預覽';
  static const frame = '影格';
  static const layer = '圖層';
  static const animationTags = '動畫標籤';
  static const playAnimation = '播放動畫';
  static const stopAnimation = '停止動畫';
  static const playbackSpeed = '播放速度';
  static const onionSkin = '洋蔥皮';
  static const pixelGrid = '像素格線';
  static const fitCanvas = '符合畫布';
  static const selectionOptions = '選取選項';
  static const layerOptions = '圖層選項';
  static const frameOptions = '影格選項';
  static const exportAndShare = '匯出與分享…';
  static const documentTools = '文件工具…';
  static const fileActions = '檔案操作';
  static const changeAppearance = '變更外觀';
  static const zenDrawingMode = '專注繪圖模式';
  static const openDemoArtwork = '開啟示範作品';
  static const openSpriteOrImage = '開啟精靈圖或影像…';
  static const newSprite = '新增 64 × 64 精靈圖';
  static const reopenProject = '重新開啟已儲存的專案';
  static const saveCopy = '另存副本…';
  static const privacyPolicy = '隱私權政策';
  static const moonlitGarden = '月光花園';
  static const untitled = '未命名';
  static const readyToDraw = '準備繪圖';
  static const drawing = '繪圖中';
  static const strokeComplete = '筆畫完成';
  static const editComplete = '編輯完成';
  static const newCanvasReady = '新畫布已準備完成';
  static const saving = '正在儲存…';
  static const opening = '正在開啟…';
  static const openCancelled = '已取消開啟';
  static const savedOnTablet = '已儲存至此平板';
  static const copySaved = '副本已儲存';
  static const recoveredArtwork = '已復原作品';
  static const discardChanges = '捨棄變更';
  static const keepEditing = '繼續編輯';
  static const keepChanges = '保留變更嗎？';
  static const pinchToZoom = '捏合縮放 • 兩指平移';

  static String brushSize(int pixels) => '筆刷大小：$pixels 像素';
  static String frameNumber(int number) => '影格 $number';
  static String frameRange(int from, int to) => '影格 $from–$to';
  static String opacity(int percent) => '不透明度 $percent%';
  static String pixels(int value) => '$value 像素';
  static String hide(String name) => '隱藏 $name';
  static String show(String name) => '顯示 $name';
  static String lock(String name) => '鎖定 $name';
  static String unlock(String name) => '解除鎖定 $name';
}
