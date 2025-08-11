// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ItemsStruct extends BaseStruct {
  ItemsStruct({
    String? kind,
    String? etag,
    IdStruct? id,
    SnippetStruct? snippet,
  })  : _kind = kind,
        _etag = etag,
        _id = id,
        _snippet = snippet;

  // "kind" field.
  String? _kind;
  String get kind => _kind ?? '';
  set kind(String? val) => _kind = val;

  bool hasKind() => _kind != null;

  // "etag" field.
  String? _etag;
  String get etag => _etag ?? '';
  set etag(String? val) => _etag = val;

  bool hasEtag() => _etag != null;

  // "id" field.
  IdStruct? _id;
  IdStruct get id => _id ?? IdStruct();
  set id(IdStruct? val) => _id = val;

  void updateId(Function(IdStruct) updateFn) {
    updateFn(_id ??= IdStruct());
  }

  bool hasId() => _id != null;

  // "snippet" field.
  SnippetStruct? _snippet;
  SnippetStruct get snippet => _snippet ?? SnippetStruct();
  set snippet(SnippetStruct? val) => _snippet = val;

  void updateSnippet(Function(SnippetStruct) updateFn) {
    updateFn(_snippet ??= SnippetStruct());
  }

  bool hasSnippet() => _snippet != null;

  static ItemsStruct fromMap(Map<String, dynamic> data) => ItemsStruct(
        kind: data['kind'] as String?,
        etag: data['etag'] as String?,
        id: data['id'] is IdStruct
            ? data['id']
            : IdStruct.maybeFromMap(data['id']),
        snippet: data['snippet'] is SnippetStruct
            ? data['snippet']
            : SnippetStruct.maybeFromMap(data['snippet']),
      );

  static ItemsStruct? maybeFromMap(dynamic data) =>
      data is Map ? ItemsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'kind': _kind,
        'etag': _etag,
        'id': _id?.toMap(),
        'snippet': _snippet?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'kind': serializeParam(
          _kind,
          ParamType.String,
        ),
        'etag': serializeParam(
          _etag,
          ParamType.String,
        ),
        'id': serializeParam(
          _id,
          ParamType.DataStruct,
        ),
        'snippet': serializeParam(
          _snippet,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static ItemsStruct fromSerializableMap(Map<String, dynamic> data) =>
      ItemsStruct(
        kind: deserializeParam(
          data['kind'],
          ParamType.String,
          false,
        ),
        etag: deserializeParam(
          data['etag'],
          ParamType.String,
          false,
        ),
        id: deserializeStructParam(
          data['id'],
          ParamType.DataStruct,
          false,
          structBuilder: IdStruct.fromSerializableMap,
        ),
        snippet: deserializeStructParam(
          data['snippet'],
          ParamType.DataStruct,
          false,
          structBuilder: SnippetStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'ItemsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ItemsStruct &&
        kind == other.kind &&
        etag == other.etag &&
        id == other.id &&
        snippet == other.snippet;
  }

  @override
  int get hashCode => const ListEquality().hash([kind, etag, id, snippet]);
}

ItemsStruct createItemsStruct({
  String? kind,
  String? etag,
  IdStruct? id,
  SnippetStruct? snippet,
}) =>
    ItemsStruct(
      kind: kind,
      etag: etag,
      id: id ?? IdStruct(),
      snippet: snippet ?? SnippetStruct(),
    );
