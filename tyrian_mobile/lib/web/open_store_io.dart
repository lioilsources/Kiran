import 'dart:io';

/// The system's own opener. No plugin: these three are on every desktop, and
/// under Steam Linux Runtime xdg-open is Steam's bridge to the host.
(String, List<String>)? _opener(String url) => Platform.isWindows
    ? ('rundll32', ['url.dll,FileProtocolHandler', url])
    : Platform.isMacOS
    ? ('/usr/bin/open', [url])
    : Platform.isLinux
    ? ('xdg-open', [url])
    : null;

Future<bool> _open(String url) async {
  final o = _opener(url);
  if (o == null) return false;
  try {
    return (await Process.run(o.$1, o.$2)).exitCode == 0;
  } on ProcessException {
    return false;
  }
}

Future<void> openUrl(String url, {String? fallback}) async {
  if (!await _open(url) && fallback != null) await _open(fallback);
}

bool isAppleDevice() => false;
