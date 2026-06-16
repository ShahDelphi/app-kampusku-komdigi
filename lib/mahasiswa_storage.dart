import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'mahasiswa_model.dart';

class MahasiswaStorage {
  static const String _key = 'mahasiswa_list';

  static Future<List<Mahasiswa>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_key);
    if (data == null) return [];
    final List<dynamic> jsonList = jsonDecode(data);
    return jsonList.map((e) => Mahasiswa.fromJson(e)).toList();
  }

  static Future<void> saveAll(List<Mahasiswa> list) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = list.map((e) => e.toJson()).toList();
    await prefs.setString(_key, jsonEncode(jsonList));
  }

  static Future<void> add(Mahasiswa mhs) async {
    final list = await getAll();
    list.add(mhs);
    await saveAll(list);
  }

  static Future<void> update(int index, Mahasiswa mhs) async {
    final list = await getAll();
    if (index >= 0 && index < list.length) {
      list[index] = mhs;
      await saveAll(list);
    }
  }

  static Future<void> delete(int index) async {
    final list = await getAll();
    if (index >= 0 && index < list.length) {
      list.removeAt(index);
      await saveAll(list);
    }
  }
}
