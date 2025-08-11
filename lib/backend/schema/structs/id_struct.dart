// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IdStruct extends BaseStruct {
  IdStruct({
    String? kind,
    String? playlistId,
  })  : _kind = kind,
        _playlistId = playlistId;

  // "kind" field.
  String? _kind;
  String get kind => _kind ?? '';
  set kind(String? val) => _kind = val;

  bool hasKind() => _kind != null;

  // "playlistId" field.
  String? _playlistId;
  String get playlistId => _playlistId ?? '';
  set playlistId(String? val) => _playlistId = val;

  bool hasPlaylistId() => _playlistId != null;

  static IdStruct fromMap(Map<String, dynamic> data) => IdStruct(
        kind: data['kind'] as String?,
        playlistId: data['playlistId'] as String?,
      );

  static IdStruct? maybeFromMap(dynamic data) =>
      data is Map ? IdStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'kind': _kind,
        'playlistId': _playlistId,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'kind': serializeParam(
          _kind,
          ParamType.String,
        ),
        'playlistId': serializeParam(
          _playlistId,
          ParamType.String,
        ),
      }.withoutNulls;

  static IdStruct fromSerializableMap(Map<String, dynamic> data) => IdStruct(
        kind: deserializeParam(
          data['kind'],
          ParamType.String,
          false,
        ),
        playlistId: deserializeParam(
          data['playlistId'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'IdStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is IdStruct &&
        kind == other.kind &&
        playlistId == other.playlistId;
  }

  @override
  int get hashCode => const ListEquality().hash([kind, playlistId]);
}

IdStruct createIdStruct({
  String? kind,
  String? playlistId,
}) =>
    IdStruct(
      kind: kind,
      playlistId: playlistId,
    );
