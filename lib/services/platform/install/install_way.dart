/// How the web app gets onto this device.
enum InstallWay {
  /// The browser has its own dialog ready.
  prompt,

  /// Safari and every other browser on iPhone and iPad: the share menu.
  iosShare,

  /// Safari on a Mac: the File menu.
  macSafari,

  /// The browser's menu on Android.
  androidMenu,

  /// Chrome, Edge and the like on a computer: the address bar or the menu.
  desktopMenu,

  /// The browser cannot install web apps.
  otherBrowser;

  /// Guesses the way from what the browser says about itself.
  ///
  /// Used while the browser has no dialog ready: some never have one, others
  /// not after the app was installed or the dialog was dismissed. An iPad
  /// poses as a Mac, only its [touchPoints] tell.
  static InstallWay guess({
    required String userAgent,
    required int touchPoints,
  }) {
    bool has(String part) => userAgent.contains(part);
    if (has('iPhone') || has('iPad') || (has('Macintosh') && touchPoints > 1)) {
      return iosShare;
    }
    if (has('Android')) return androidMenu;
    if (has('Chrome/')) return desktopMenu;
    if (has('Macintosh') && has('Safari/')) return macSafari;
    return otherBrowser;
  }
}
