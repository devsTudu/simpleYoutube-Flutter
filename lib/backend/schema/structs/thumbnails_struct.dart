// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ThumbnailsStruct extends BaseStruct {
  ThumbnailsStruct({
    ImageStruct? medium,
    ImageStruct? high,
  })  : _medium = medium,
        _high = high;

  // "medium" field.
  ImageStruct? _medium;
  ImageStruct get medium => _medium ?? ImageStruct();
  set medium(ImageStruct? val) => _medium = val;

  void updateMedium(Function(ImageStruct) updateFn) {
    updateFn(_medium ??= ImageStruct());
  }

  bool hasMedium() => _medium != null;

  // "high" field.
  ImageStruct? _high;
  ImageStruct get high => _high ?? ImageStruct();
  set high(ImageStruct? val) => _high = val;

  void updateHigh(Function(ImageStruct) updateFn) {
    updateFn(_high ??= ImageStruct());
  }

  bool hasHigh() => _high != null;

  static ThumbnailsStruct fromMap(Map<String, dynamic> data) =>
      ThumbnailsStruct(
        medium: data['medium'] is ImageStruct
            ? data['medium']
            : ImageStruct.maybeFromMap(data['medium']),
        high: data['high'] is ImageStruct
            ? data['high']
            : ImageStruct.maybeFromMap(data['high']),
      );

  static ThumbnailsStruct? maybeFromMap(dynamic data) => data is Map
      ? ThumbnailsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'medium': _medium?.toMap(),
        'high': _high?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'medium': serializeParam(
          _medium,
          ParamType.DataStruct,
        ),
        'high': serializeParam(
          _high,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static ThumbnailsStruct fromSerializableMap(Map<String, dynamic> data) =>
      ThumbnailsStruct(
        medium: deserializeStructParam(
          data['medium'],
          ParamType.DataStruct,
          false,
          structBuilder: ImageStruct.fromSerializableMap,
        ),
        high: deserializeStructParam(
          data['high'],
          ParamType.DataStruct,
          false,
          structBuilder: ImageStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'ThumbnailsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ThumbnailsStruct &&
        medium == other.medium &&
        high == other.high;
  }

  @override
  int get hashCode => const ListEquality().hash([medium, high]);
}

ThumbnailsStruct createThumbnailsStruct({
  ImageStruct? medium,
  ImageStruct? high,
}) =>
    ThumbnailsStruct(
      medium: medium ?? ImageStruct(),
      high: high ?? ImageStruct(),
    );
