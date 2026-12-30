import 'package:flutter/material.dart';
import '../state/settings_provider.dart';

class AppStrings {
  final AppLanguage language;
  final bool isEn;
  final bool isJa;

  AppStrings(this.language, BuildContext context)
      : isJa = language == AppLanguage.ja ||
            (language == AppLanguage.system &&
                View.of(context).platformDispatcher.locale.languageCode.toLowerCase() == 'ja'),
        isEn = language == AppLanguage.en ||
            (language == AppLanguage.system &&
                !['ru', 'ja'].contains(View.of(context).platformDispatcher.locale.languageCode.toLowerCase()));

  static AppStrings of(BuildContext context) => AppStrings(AppLanguage.system, context);

  // Navigation
  String get tabScreen => isJa ? '画面' : isEn ? 'Screen' : 'Экран';
  String get tabDevices => isJa ? 'デバイス' : isEn ? 'Devices' : 'Устройства';
  String get tabSettings => isJa ? '設定' : isEn ? 'Settings' : 'Настройки';

  // Display View
  String get waitingTitle => isJa ? 'キャスト信号を待機中' : isEn ? 'Waiting for Cast Signal' : 'Ожидание сигнала трансляции';
  String waitingSubtitle(String name, String ip) => isJa
      ? 'Androidの通知パネルを開き、「画面のキャスト」をタップしてください。\nデバイス一覧に「$name」が表示されます。\n受信機は $ip で接続を待機しています。'
      : isEn
          ? 'Pull down the notification shade on Android and tap "Cast".\n"$name" will appear in the device list.\nReceiver is listening on $ip.'
          : 'Потяните шторку вниз на телефоне Android и нажмите «Трансляция».\nВ списке устройств появится «$name».\nПриёмник ожидает подключение на $ip.';

  String get statReceiverName => isJa ? '受信機名（MDNS）' : isEn ? 'RECEIVER NAME (MDNS)' : 'ИМЯ ПРИЁМНИКА (MDNS)';
  String get statLanIp => isJa ? '接続用LAN IPアドレス' : isEn ? 'LAN IP FOR CONNECTION' : 'LAN IP ДЛЯ ПОДКЛЮЧЕНИЯ';
  String statPorts(int cast, int miracast) => isJa ? 'ポート：$cast（Google Cast）/ $miracast（RTSP）' : isEn ? 'Ports: $cast (Google Cast) / $miracast (RTSP)' : 'Порты: $cast (Google Cast) / $miracast (RTSP)';
  String get statDiscovery => isJa ? 'デバイス検出サービス' : isEn ? 'DISCOVERY SERVICE' : 'СЛУЖБА ОБНАРУЖЕНИЯ';
  String get statDiscoveryActive => isJa ? 'ブロードキャスト中（UDP 5353）' : isEn ? 'Broadcasting active (UDP 5353)' : 'Вещание активно (UDP 5353)';
  String get statDiscoveryStarting => isJa ? '起動中...' : isEn ? 'Starting...' : 'Запуск...';
  String get btnRestartReceiver => isJa ? '受信サービスを再起動' : isEn ? 'Restart Receiver Service' : 'Перезапустить службу приёмника';

  String get tooltipMute => isJa ? 'ミュート解除' : isEn ? 'Unmute' : 'Включить звук';
  String get tooltipUnmute => isJa ? 'ミュート' : isEn ? 'Mute' : 'Выключить звук';
  String tooltipRotate(int angle) => isJa ? '画面を回転（$angle°）' : isEn ? 'Rotate Screen ($angle°)' : 'Повернуть экран ($angle°)';
  String get tooltipHud => isJa ? '配信情報（HUD）' : isEn ? 'Stream Stats (HUD)' : 'Статистика стрима (HUD)';
  String get tooltipFullscreenEnter => isJa ? '全画面表示（F11）' : isEn ? 'Full Screen (F11)' : 'Во весь экран (F11)';
  String get tooltipFullscreenExit => isJa ? '全画面表示を終了（Esc）' : isEn ? 'Exit Full Screen (Esc)' : 'Выйти из полноэкранного режима (Esc)';
  String get btnDisconnect => isJa ? '切断' : isEn ? 'Disconnect' : 'Отключить';

  // Devices View
  String get devicesTitle => isJa ? 'デバイスとアクティビティ' : isEn ? 'Devices & Activity' : 'Устройства и Активность';
  String get sectionActiveConnection => isJa ? '現在の接続' : isEn ? 'ACTIVE CONNECTION' : 'АКТИВНОЕ ПОДКЛЮЧЕНИЕ';
  String get noActiveConnections => isJa ? '接続中のデバイスはありません' : isEn ? 'No active connections' : 'Нет активных подключений';
  String get readyPrompt => isJa ? '受信機の準備ができました。スマートフォンでこのデバイスを選択してください。' : isEn ? 'Receiver is ready. Select this device on your phone.' : 'Приёмник готов к трансляции. Выберите устройство на телефоне.';
  String get sectionHistory => isJa ? '接続履歴' : isEn ? 'CONNECTION HISTORY' : 'ИСТОРИЯ ПОДКЛЮЧЕНИЙ';
  String get historyEmpty => isJa ? '履歴はありません' : isEn ? 'History is empty' : 'История пуста';
  String get liveProtocol => isJa ? '通信ログ（リアルタイム）' : isEn ? 'Protocol Journal (Live Protocol)' : 'Журнал обмена данными (Live Protocol)';
  String get btnCopy => isJa ? 'コピー' : isEn ? 'Copy' : 'Копировать';
  String get btnClear => isJa ? '消去' : isEn ? 'Clear' : 'Очистить';
  String get noProtocolEvents => isJa ? '通信イベントはありません。\nスマートフォンの接続を待機しています...' : isEn ? 'No protocol events.\nWaiting for mobile device connection...' : 'События протокола отсутствуют.\nОжидание подключения Android-устройства...';
  String get activeStatus => isJa ? '画面を配信中' : isEn ? 'Streaming active' : 'Идёт трансляция';

  // Settings View
  String get sectionGeneral => isJa ? '一般・デバイス検出' : isEn ? 'GENERAL & DISCOVERY' : 'ОБЩИЕ И СЕТЕВОЕ ОБНАРУЖЕНИЕ';
  String get receiverNameTitle => isJa ? 'ネットワーク上の受信機名' : isEn ? 'Receiver Name on Network' : 'Имя приёмника в сети';
  String get autoStartTitle => isJa ? 'アプリ起動時に受信機を自動起動' : isEn ? 'Autostart receiver on launch' : 'Автозапуск приёмника при старте приложения';
  String get autoStartSubtitle => isJa ? '起動時にCastサービスを自動的に開始します' : isEn ? 'Start Cast services automatically on startup' : 'Автоматически поднимать серверы Cast и RTSP';
  String get autoFullscreenTitle => isJa ? '接続時に全画面表示' : isEn ? 'Fullscreen on connect' : 'Полноэкранный режим при подключении';
  String get autoFullscreenSubtitle => isJa ? '配信開始時にウィンドウを全画面にします' : isEn ? 'Expand window to full screen when stream starts' : 'Разворачивать окно на весь экран при начале стрима';

  String get sectionVideo => isJa ? '映像・デコード' : isEn ? 'VIDEO & DECODING' : 'ВИДЕО И ДЕКОДИРОВАНИЕ';
  String get hwAccelTitle => isJa ? 'ハードウェアアクセラレーション（GPU）' : isEn ? 'Hardware Acceleration (GPU)' : 'Аппаратное ускорение (GPU)';
  String get hwAccelSubtitle => isJa ? 'H.264/HEVCのデコードにDirect3D 11 / DXVA2を使用します' : isEn ? 'Use Direct3D 11 / DXVA2 for H.264/HEVC decoding' : 'Использовать Direct3D 11 / DXVA2 для декодирования H.264/HEVC';
  String get resolutionTitle => isJa ? '配信解像度' : isEn ? 'Stream Resolution' : 'Разрешение трансляции';
  String get resolutionSubtitle => isJa ? '受信エンジンの目標解像度' : isEn ? 'Target resolution for stream receiver engine' : 'Целевое разрешение для движка приёма потока';
  String get fpsTitle => isJa ? '目標フレームレート（FPS）' : isEn ? 'Target Frame Rate (FPS)' : 'Частота кадров (FPS)';
  String get fpsSubtitle => isJa ? '目標画面リフレッシュレート' : isEn ? 'Target display refresh rate' : 'Целевая частота обновления экрана';
  String get showHudTitle => isJa ? '配信情報のオーバーレイ（HUD）' : isEn ? 'Stream Stats Overlay (HUD)' : 'Оверлей статистики потока (HUD)';
  String get showHudSubtitle => isJa ? '映像上にFPS・ビットレート・遅延をリアルタイム表示します' : isEn ? 'Show real-time FPS, bitrate, and latency on stream' : 'Отображать FPS, битрейт и задержку поверх видео';

  String get sectionAppearance => isJa ? '外観・言語' : isEn ? 'APPEARANCE & LANGUAGE' : 'ВНЕШНИЙ ВИД И ЯЗЫК';
  String get themeTitle => isJa ? 'カラーテーマ' : isEn ? 'Color Theme' : 'Тема оформления';
  String get themeDark => isJa ? 'ダーク' : isEn ? 'Dark' : 'Тёмная';
  String get themeLight => isJa ? 'ライト' : isEn ? 'Light' : 'Светлая';
  String get themeSystem => isJa ? 'システム' : isEn ? 'System' : 'Системная';
  String get languageTitle => isJa ? '表示言語' : isEn ? 'Language' : 'Язык интерфейса';
  String get langSystem => isJa ? 'システム' : isEn ? 'System' : 'Системный';
  String get langEn => 'English';
  String get langRu => 'Русский';
  String get langJa => '日本語';

  String get sectionPorts => isJa ? 'ネットワークポート・プロトコル' : isEn ? 'NETWORK PORTS & ENGINES' : 'СЕТЕВЫЕ ПОРТЫ И ПРОТОКОЛЫ';
  String get castPortTitle => isJa ? 'Google Cast V2 ポート' : isEn ? 'Google Cast V2 Port' : 'Порт Google Cast V2';
  String get airplayPortTitle => isJa ? 'Apple AirPlay RTSP ポート' : isEn ? 'Apple AirPlay RTSP Port' : 'Порт Apple AirPlay RTSP';
  String get miracastPortTitle => isJa ? 'Miracast RTSP ポート' : isEn ? 'Miracast RTSP Port' : 'Порт Miracast RTSP';

  // About
  String get sectionAbout => isJa ? 'アプリ情報・ソースコード' : isEn ? 'ABOUT & SOURCE CODE' : 'О ПРОГРАММЕ И ИСХОДНЫЙ КОД';
  String get repositorySubtitle => isJa ? 'GitHubリポジトリ' : isEn ? 'GitHub Repository' : 'Репозиторий на GitHub';

  // Dialogs
  String get editNameTitle => isJa ? '受信機名を編集' : isEn ? 'Edit Receiver Name' : 'Изменить имя приёмника';
  String get editNameHint => isJa ? '例：Living-Room-PC' : isEn ? 'e.g. Living-Room-PC' : 'например, Matcast-PC';
  String get renameDeviceTitle => isJa ? 'デバイス名を変更' : isEn ? 'Rename Device' : 'Переименовать устройство';
  String get renameDeviceHint => isJa ? '例：スマートフォン、リビングのタブレット' : isEn ? 'e.g. My Phone, Living Room Tablet' : 'например, Мой телефон, Планшет';
  String get durationLabel => isJa ? '接続時間' : isEn ? 'Duration' : 'Длительность';
  String get connectedLabel => isJa ? '接続済み' : isEn ? 'Connected' : 'Подключено';
  String get btnCancel => isJa ? 'キャンセル' : isEn ? 'Cancel' : 'Отмена';
  String get btnSave => isJa ? '保存' : isEn ? 'Save' : 'Сохранить';
  String get restartRequiredTitle => isJa ? '再起動が必要です' : isEn ? 'Restart Required' : 'Требуется перезапуск';
  String get restartRequiredMessage => isJa ? 'スマートフォンやAirPlayに新しい受信機名を通知するには、アプリを再起動する必要があります。' : isEn ? 'To broadcast the new receiver name to phones and AirPlay, the application needs to restart.' : 'Чтобы применить новое имя приёмника в сети для телефонов и AirPlay, приложению требуется перезапуск.';
  String get btnRestartNow => isJa ? '今すぐ再起動' : isEn ? 'Restart Now' : 'Перезапустить сейчас';
  String get btnLater => isJa ? '後で' : isEn ? 'Later' : 'Позже';
  String get copiedSnackbar => isJa ? 'ログをクリップボードにコピーしました' : isEn ? 'Logs copied to clipboard' : 'Журнал скопирован в буфер обмена';
}
