import 'dart:convert';
import 'dart:developer';
import 'dart:js_interop';

import 'package:config_box/src/core/interfaces/config_io_interface.dart';

@JS('window.localStorage.getItem')
external JSString? _getItem(JSString key);

@JS('window.localStorage.setItem')
external void _setItem(JSString key, JSString value);

@JS('window.localStorage.removeItem')
external void _removeItem(JSString key);

class ConfigIoWeb extends ConfigIoInterface {
  final String stroageKey;
  ConfigIoWeb({required this.stroageKey});

  @override
  Future<Map<String, dynamic>> load() async {
    Map<String, dynamic> map = {};
    final res = _getItem(stroageKey.toJS);
    if (res == null) return map;
    try {
      map = jsonDecode(res.toDart);
    } catch (e) {
      debugger(message: '[ConfigIoWeb]: ${e.toString()}');
    }
    return map;
  }

  @override
  Future<void> save(Map<String, dynamic> map) async {
    final content = jsonEncode(map);
    _setItem(stroageKey.toJS, content.toJS);
  }

  @override
  Future<void> clear() async {
    _removeItem(stroageKey.toJS);
  }
}
