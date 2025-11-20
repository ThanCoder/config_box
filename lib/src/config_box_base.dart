import 'package:config_box/src/core/config_io_factory.dart';
import 'package:config_box/src/core/interfaces/config_io_interface.dart';

class ConfigBox {
  final ConfigIoInterface io = ConfigStub();

  static ConfigBox? _instance;

  ///
  /// ### Singleton
  ///
  static ConfigBox getInstance() {
    _instance ??= ConfigBox();
    return _instance!;
  }
}
