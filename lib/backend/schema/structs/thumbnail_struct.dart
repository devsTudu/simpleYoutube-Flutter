// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ThumbnailStruct extends BaseStruct {
  ThumbnailStruct({
    ImageStruct? medium,
    ImageStruct? high,
    ImageStruct? standard,
    ImageStruct? maxres,
  })  : _medium = medium,
        _high = high,
        _standard = standard,
        _maxres = maxres;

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

  // "standard" field.
  ImageStruct? _standard;
  ImageStruct get standard => _standard ?? ImageStruct();
  set standard(ImageStruct? val) => _standard = val;

  void updateStandard(Function(ImageStruct) updateFn) {
    updateFn(_standard ??= ImageStruct());
  }

  bool hasStandard() => _standard != null;

  // "maxres" field.
  ImageStruct? _maxres;
  ImageStruct get maxres => _maxres ?? ImageStruct();
  set maxres(ImageStruct? val) => _maxres = val;

  void updateMaxres(Function(ImageStruct) updateFn) {
    updateFn(_maxres ??= ImageStruct());
  }

  bool hasMaxres() => _maxres != null;

  static ThumbnailStruct fromMap(Map<String, dynamic> data) => ThumbnailStruct(
        medium: data['medium'] is ImageStruct
            ? data['medium']
            : ImageStruct.maybeFromMap(data['medium']),
        high: data['high'] is ImageStruct
            ? data['high']
            : ImageStruct.maybeFromMap(data['high']),
        standard: data['standard'] is ImageStruct
            ? data['standard']
            : ImageStruct.maybeFromMap(data['standard']),
        maxres: data['maxres'] is ImageStruct
            ? data['maxres']
            : ImageStruct.maybeFromMap(data['maxres']),
      );

  static ThumbnailStruct? maybeFromMap(dynamic data) => data is Map
      ? ThumbnailStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'medium': _medium?.toMap(),
        'high': _high?.toMap(),
        'standard': _standard?.toMap(),
        'maxres': _maxres?.toMap(),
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
        'standard': serializeParam(
          _standard,
          ParamType.DataStruct,
        ),
        'maxres': serializeParam(
          _maxres,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static ThumbnailStruct fromSerializableMap(Map<String, dynamic> data) =>
      ThumbnailStruct(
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
        standard: deserializeStructParam(
          data['standard'],
          ParamType.DataStruct,
          false,
          structBuilder: ImageStruct.fromSerializableMap,
        ),
        maxres: deserializeStructParam(
          data['maxres'],
          ParamType.DataStruct,
          false,
          structBuilder: ImageStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'ThumbnailStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ThumbnailStruct &&
        medium == other.medium &&
        high == other.high &&
        standard == other.standard &&
        maxres == other.maxres;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([medium, high, standard, maxres]);
}

ThumbnailStruct createThumbnailStruct({
  ImageStruct? medium,
  ImageStruct? high,
  ImageStruct? standard,
  ImageStruct? maxres,
}) =>
    ThumbnailStruct(
      medium: medium ?? ImageStruct(),
      high: high ?? ImageStruct(),
      standard: standard ?? ImageStruct(),
      maxres: maxres ?? ImageStruct(),
    );
