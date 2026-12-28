import 'dart:js_interop';

@JS('window.open')
external JSObject? _open(JSString url, JSString target);

@JS('navigator.userAgent')
external JSString get _userAgent;

void openUrl(String url, {String? fallback}) =>
    _open(url.toJS, '_blank'.toJS);

bool isAppleDevice() =>
    RegExp('iPhone|iPad|iPod|Macintosh').hasMatch(_userAgent.toDart);
