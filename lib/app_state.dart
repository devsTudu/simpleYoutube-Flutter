import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:csv/csv.dart';
import 'package:synchronized/synchronized.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    secureStorage = FlutterSecureStorage();
    await _safeInitAsync(() async {
      _hasStreak = await secureStorage.getBool('ff_hasStreak') ?? _hasStreak;
    });
    await _safeInitAsync(() async {
      if (await secureStorage.read(key: 'ff_lastLesson') != null) {
        try {
          final serializedData =
              await secureStorage.getString('ff_lastLesson') ?? '{}';
          _lastLesson = StartedCourseStruct.fromSerializableMap(
              jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    await _safeInitAsync(() async {
      _wishlistCourses =
          await secureStorage.getStringList('ff_wishlistCourses') ??
              _wishlistCourses;
    });
    await _safeInitAsync(() async {
      _registeredCourse =
          await secureStorage.getStringList('ff_registeredCourse') ??
              _registeredCourse;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late FlutterSecureStorage secureStorage;

  bool _hasStreak = false;
  bool get hasStreak => _hasStreak;
  set hasStreak(bool value) {
    _hasStreak = value;
    secureStorage.setBool('ff_hasStreak', value);
  }

  void deleteHasStreak() {
    secureStorage.delete(key: 'ff_hasStreak');
  }

  StartedCourseStruct _lastLesson = StartedCourseStruct.fromSerializableMap(
      jsonDecode(
          '{\"lessonName\":\"Python\",\"video_id\":\"huib\",\"course_name\":\"Lava\",\"course_id\":\"trdcfvgyuhi\",\"lesson_thumbnail\":\"https://images.unsplash.com/photo-1632932197818-6b131c21a961?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxzZWFyY2h8MjIyfHx1c2VyfGVufDB8fDB8fA%3D%3D&auto=format&fit=crop&w=800&q=60\"}'));
  StartedCourseStruct get lastLesson => _lastLesson;
  set lastLesson(StartedCourseStruct value) {
    _lastLesson = value;
    secureStorage.setString('ff_lastLesson', value.serialize());
  }

  void deleteLastLesson() {
    secureStorage.delete(key: 'ff_lastLesson');
  }

  void updateLastLessonStruct(Function(StartedCourseStruct) updateFn) {
    updateFn(_lastLesson);
    secureStorage.setString('ff_lastLesson', _lastLesson.serialize());
  }

  /// The list of course_id which the user has book marked
  List<String> _wishlistCourses = ['PLTWGH5orWwL1-W-t21jQOIWUO6GKsc0ir'];
  List<String> get wishlistCourses => _wishlistCourses;
  set wishlistCourses(List<String> value) {
    _wishlistCourses = value;
    secureStorage.setStringList('ff_wishlistCourses', value);
  }

  void deleteWishlistCourses() {
    secureStorage.delete(key: 'ff_wishlistCourses');
  }

  void addToWishlistCourses(String value) {
    wishlistCourses.add(value);
    secureStorage.setStringList('ff_wishlistCourses', _wishlistCourses);
  }

  void removeFromWishlistCourses(String value) {
    wishlistCourses.remove(value);
    secureStorage.setStringList('ff_wishlistCourses', _wishlistCourses);
  }

  void removeAtIndexFromWishlistCourses(int index) {
    wishlistCourses.removeAt(index);
    secureStorage.setStringList('ff_wishlistCourses', _wishlistCourses);
  }

  void updateWishlistCoursesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    wishlistCourses[index] = updateFn(_wishlistCourses[index]);
    secureStorage.setStringList('ff_wishlistCourses', _wishlistCourses);
  }

  void insertAtIndexInWishlistCourses(int index, String value) {
    wishlistCourses.insert(index, value);
    secureStorage.setStringList('ff_wishlistCourses', _wishlistCourses);
  }

  /// List of course id that the user has enrolled in
  List<String> _registeredCourse = ['PLsyeobzWxl7pe_IiTfNyr55kwJPWbgxB5'];
  List<String> get registeredCourse => _registeredCourse;
  set registeredCourse(List<String> value) {
    _registeredCourse = value;
    secureStorage.setStringList('ff_registeredCourse', value);
  }

  void deleteRegisteredCourse() {
    secureStorage.delete(key: 'ff_registeredCourse');
  }

  void addToRegisteredCourse(String value) {
    registeredCourse.add(value);
    secureStorage.setStringList('ff_registeredCourse', _registeredCourse);
  }

  void removeFromRegisteredCourse(String value) {
    registeredCourse.remove(value);
    secureStorage.setStringList('ff_registeredCourse', _registeredCourse);
  }

  void removeAtIndexFromRegisteredCourse(int index) {
    registeredCourse.removeAt(index);
    secureStorage.setStringList('ff_registeredCourse', _registeredCourse);
  }

  void updateRegisteredCourseAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    registeredCourse[index] = updateFn(_registeredCourse[index]);
    secureStorage.setStringList('ff_registeredCourse', _registeredCourse);
  }

  void insertAtIndexInRegisteredCourse(int index, String value) {
    registeredCourse.insert(index, value);
    secureStorage.setStringList('ff_registeredCourse', _registeredCourse);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

extension FlutterSecureStorageExtensions on FlutterSecureStorage {
  static final _lock = Lock();

  Future<void> writeSync({required String key, String? value}) async =>
      await _lock.synchronized(() async {
        await write(key: key, value: value);
      });

  void remove(String key) => delete(key: key);

  Future<String?> getString(String key) async => await read(key: key);
  Future<void> setString(String key, String value) async =>
      await writeSync(key: key, value: value);

  Future<bool?> getBool(String key) async => (await read(key: key)) == 'true';
  Future<void> setBool(String key, bool value) async =>
      await writeSync(key: key, value: value.toString());

  Future<int?> getInt(String key) async =>
      int.tryParse(await read(key: key) ?? '');
  Future<void> setInt(String key, int value) async =>
      await writeSync(key: key, value: value.toString());

  Future<double?> getDouble(String key) async =>
      double.tryParse(await read(key: key) ?? '');
  Future<void> setDouble(String key, double value) async =>
      await writeSync(key: key, value: value.toString());

  Future<List<String>?> getStringList(String key) async =>
      await read(key: key).then((result) {
        if (result == null || result.isEmpty) {
          return null;
        }
        return CsvToListConverter()
            .convert(result)
            .first
            .map((e) => e.toString())
            .toList();
      });
  Future<void> setStringList(String key, List<String> value) async =>
      await writeSync(key: key, value: ListToCsvConverter().convert([value]));
}
