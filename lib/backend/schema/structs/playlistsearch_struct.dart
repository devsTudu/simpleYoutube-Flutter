// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PlaylistsearchStruct extends BaseStruct {
  PlaylistsearchStruct({
    String? kind,
    String? etag,
    String? nextPageToken,
    String? regionCode,
    PageInfoStruct? pageInfo,
    List<ItemsStruct>? items,
  })  : _kind = kind,
        _etag = etag,
        _nextPageToken = nextPageToken,
        _regionCode = regionCode,
        _pageInfo = pageInfo,
        _items = items;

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

  // "nextPageToken" field.
  String? _nextPageToken;
  String get nextPageToken => _nextPageToken ?? '';
  set nextPageToken(String? val) => _nextPageToken = val;

  bool hasNextPageToken() => _nextPageToken != null;

  // "regionCode" field.
  String? _regionCode;
  String get regionCode => _regionCode ?? '';
  set regionCode(String? val) => _regionCode = val;

  bool hasRegionCode() => _regionCode != null;

  // "pageInfo" field.
  PageInfoStruct? _pageInfo;
  PageInfoStruct get pageInfo => _pageInfo ?? PageInfoStruct();
  set pageInfo(PageInfoStruct? val) => _pageInfo = val;

  void updatePageInfo(Function(PageInfoStruct) updateFn) {
    updateFn(_pageInfo ??= PageInfoStruct());
  }

  bool hasPageInfo() => _pageInfo != null;

  // "items" field.
  List<ItemsStruct>? _items;
  List<ItemsStruct> get items => _items ?? const [];
  set items(List<ItemsStruct>? val) => _items = val;

  void updateItems(Function(List<ItemsStruct>) updateFn) {
    updateFn(_items ??= []);
  }

  bool hasItems() => _items != null;

  static PlaylistsearchStruct fromMap(Map<String, dynamic> data) =>
      PlaylistsearchStruct(
        kind: data['kind'] as String?,
        etag: data['etag'] as String?,
        nextPageToken: data['nextPageToken'] as String?,
        regionCode: data['regionCode'] as String?,
        pageInfo: data['pageInfo'] is PageInfoStruct
            ? data['pageInfo']
            : PageInfoStruct.maybeFromMap(data['pageInfo']),
        items: getStructList(
          data['items'],
          ItemsStruct.fromMap,
        ),
      );

  static PlaylistsearchStruct? maybeFromMap(dynamic data) => data is Map
      ? PlaylistsearchStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'kind': _kind,
        'etag': _etag,
        'nextPageToken': _nextPageToken,
        'regionCode': _regionCode,
        'pageInfo': _pageInfo?.toMap(),
        'items': _items?.map((e) => e.toMap()).toList(),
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
        'nextPageToken': serializeParam(
          _nextPageToken,
          ParamType.String,
        ),
        'regionCode': serializeParam(
          _regionCode,
          ParamType.String,
        ),
        'pageInfo': serializeParam(
          _pageInfo,
          ParamType.DataStruct,
        ),
        'items': serializeParam(
          _items,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static PlaylistsearchStruct fromSerializableMap(Map<String, dynamic> data) =>
      PlaylistsearchStruct(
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
        nextPageToken: deserializeParam(
          data['nextPageToken'],
          ParamType.String,
          false,
        ),
        regionCode: deserializeParam(
          data['regionCode'],
          ParamType.String,
          false,
        ),
        pageInfo: deserializeStructParam(
          data['pageInfo'],
          ParamType.DataStruct,
          false,
          structBuilder: PageInfoStruct.fromSerializableMap,
        ),
        items: deserializeStructParam<ItemsStruct>(
          data['items'],
          ParamType.DataStruct,
          true,
          structBuilder: ItemsStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'PlaylistsearchStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PlaylistsearchStruct &&
        kind == other.kind &&
        etag == other.etag &&
        nextPageToken == other.nextPageToken &&
        regionCode == other.regionCode &&
        pageInfo == other.pageInfo &&
        listEquality.equals(items, other.items);
  }

  @override
  int get hashCode => const ListEquality()
      .hash([kind, etag, nextPageToken, regionCode, pageInfo, items]);
}

PlaylistsearchStruct createPlaylistsearchStruct({
  String? kind,
  String? etag,
  String? nextPageToken,
  String? regionCode,
  PageInfoStruct? pageInfo,
}) =>
    PlaylistsearchStruct(
      kind: kind,
      etag: etag,
      nextPageToken: nextPageToken,
      regionCode: regionCode,
      pageInfo: pageInfo ?? PageInfoStruct(),
    );
