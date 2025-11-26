import 'package:config_box/src/core/interfaces/config_io_interface.dart';
import 'package:flutter/foundation.dart';

import 'config_io_stub.dart'
    if (dart.library.io) 'config_io_file.dart'
    if (dart.library.html) 'config_io_web.dart';

ConfigIoInterface getConfigIO({
  required String path,
  String storageKey = 'config-io',
}) {
  if (kIsWeb) {
    return ConfigIO(source: storageKey);
  }
  return ConfigIO(source: path);
}
