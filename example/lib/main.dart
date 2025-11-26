// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:config_box/config_box.dart';

void main() async {
  final cfb = ConfigBox.getInstance;
  await cfb.open();

  cfb.setAdapter<Bookmark>(BookmarkAdapter());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    print(ConfigBox.getInstance.getList<Bookmark>());

    return MaterialApp(
      home: Scaffold(
        body: Placeholder(),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // ConfigBox.getInstance.add<Config>(
            //   Config(key: 'name', value: 'ThanCoder'),
            // );
            ConfigBox.getInstance.addList<Bookmark>(
              Bookmark(id: 1, title: 'title one'),
            );
          },
        ),
      ),
    );
  }
}

class BookmarkAdapter extends CFAdapter<Bookmark> {
  @override
  Bookmark fromMap(Map<String, dynamic> map) {
    return Bookmark.fromMap(map);
  }

  @override
  int getUniqueFieldId() {
    return 1;
  }

  @override
  Map<String, dynamic> toMap(Bookmark value) {
    return value.toMap();
  }

  @override
  CFAdapterType get getType => CFAdapterType.list;
}

class Bookmark {
  final int id;
  final String title;
  Bookmark({required this.id, required this.title});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'title': title};
  }

  factory Bookmark.fromMap(Map<String, dynamic> map) {
    return Bookmark(id: map['id'] as int, title: map['title'] as String);
  }
  @override
  String toString() {
    return 'title: $title';
  }

  String toJson() => json.encode(toMap());

  factory Bookmark.fromJson(String source) =>
      Bookmark.fromMap(json.decode(source) as Map<String, dynamic>);
}
