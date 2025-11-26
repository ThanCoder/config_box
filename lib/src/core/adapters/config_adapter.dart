import 'package:config_box/src/core/interfaces/cf_adapter.dart';

class ConfigAdapter extends CFAdapter<Config> {
  @override
  Config fromMap(Map<String, dynamic> map) {
    return Config.fromMap(map);
  }

  @override
  int getUniqueFieldId() {
    return 0;
  }

  @override
  CFAdapterType get getType => CFAdapterType.object;

  @override
  Map<String, dynamic> toMap(Config value) {
    return value.toMap();
  }
}

class Config {
  final String key;
  final dynamic value;
  Config({required this.key, required this.value});

  Config copyWith({String? key, dynamic value}) {
    return Config(key: key ?? this.key, value: value ?? this.value);
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'value': value};
  }

  factory Config.fromMap(Map<String, dynamic> map) {
    return Config(key: map['key'] as String, value: map['value'] as dynamic);
  }
}
