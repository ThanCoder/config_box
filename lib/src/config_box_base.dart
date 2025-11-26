import 'package:config_box/src/core/adapters/config_adapter.dart';
import 'package:config_box/src/core/interfaces/cf_adapter.dart';
import 'package:config_box/src/core/interfaces/cf_box.dart';
import 'package:config_box/src/core/io/config_io.dart';
import 'package:config_box/src/core/interfaces/config_io_interface.dart';

class ConfigBox {
  static ConfigBox? _instance;

  ///
  /// ### Singleton
  ///
  static ConfigBox get getInstance {
    _instance ??= ConfigBox();
    return _instance!;
  }

  late final ConfigIoInterface _io;
  final Map<String, dynamic> _map = {};
  final Map<Type, CFAdapter> _adapters = {};
  final Map<Type, CFBox> _boxs = {};

  Future<void> open({
    String path = 'config_box.json',
    String storageKey = 'config-io',
  }) async {
    _map.clear();
    _io = getConfigIO(path: path);
    final data = await _io.load();
    _map.addAll(data);
    // set default adapter
    setAdapter<Config>(ConfigAdapter());
    await Future.delayed(Duration.zero);
  }

  ///
  /// ### setAdapter`<T>`(CFAdapter`<T>` adapter)
  ///
  void setAdapter<T>(CFAdapter<T> adapter) {
    _adapters[T] = adapter;
    _boxs[T] = CFBox<T>(config: this);
  }

  CFAdapter<T> _getAdapter<T>() {
    final ad = _adapters[T];
    if (ad == null) {
      throw Exception('No Adapter Registerd for type `$T`');
    }
    return ad as CFAdapter<T>;
  }

  CFBox<T> getBox<T>() {
    final box = _boxs[T];
    return box as CFBox<T>;
  }

  List<T> getList<T>() {
    final adapter = _getAdapter<T>();
    if (adapter.getType == CFAdapterType.object) return [];

    List<dynamic> values = _map[adapter.getUniqueFieldId().toString()] ?? [];
    return values.map((map) => adapter.fromMap(map)).toList();
  }

  Future<void> deleteList<T>(T value) async {
    
  }
  Future<void> addList<T>(T value) async {
    final adapter = _getAdapter<T>();

    // add
    if (adapter.getType == CFAdapterType.object) {
      _map[adapter.getUniqueFieldId().toString()] = adapter.toMap(value);
    }
    if (adapter.getType == CFAdapterType.list) {
      List<dynamic> list = _map[adapter.getUniqueFieldId().toString()] ?? [];
      list.add(adapter.toMap(value));
      _map[adapter.getUniqueFieldId().toString()] = list;
    }
    // auto save
    await _io.save(_map);
  }

  Map<String, dynamic> get getSource => _map;
}
