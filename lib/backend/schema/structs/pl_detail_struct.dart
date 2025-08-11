// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PlDetailStruct extends BaseStruct {
  PlDetailStruct({
    String? playlistId,
    String? title,
    String? description,
    List<VideosStruct>? videos,
  })  : _playlistId = playlistId,
        _title = title,
        _description = description,
        _videos = videos;

  // "playlist_id" field.
  String? _playlistId;
  String get playlistId => _playlistId ?? '';
  set playlistId(String? val) => _playlistId = val;

  bool hasPlaylistId() => _playlistId != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "videos" field.
  List<VideosStruct>? _videos;
  List<VideosStruct> get videos => _videos ?? const [];
  set videos(List<VideosStruct>? val) => _videos = val;

  void updateVideos(Function(List<VideosStruct>) updateFn) {
    updateFn(_videos ??= []);
  }

  bool hasVideos() => _videos != null;

  static PlDetailStruct fromMap(Map<String, dynamic> data) => PlDetailStruct(
        playlistId: data['playlist_id'] as String?,
        title: data['title'] as String?,
        description: data['description'] as String?,
        videos: getStructList(
          data['videos'],
          VideosStruct.fromMap,
        ),
      );

  static PlDetailStruct? maybeFromMap(dynamic data) =>
      data is Map ? PlDetailStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'playlist_id': _playlistId,
        'title': _title,
        'description': _description,
        'videos': _videos?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'playlist_id': serializeParam(
          _playlistId,
          ParamType.String,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'videos': serializeParam(
          _videos,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static PlDetailStruct fromSerializableMap(Map<String, dynamic> data) =>
      PlDetailStruct(
        playlistId: deserializeParam(
          data['playlist_id'],
          ParamType.String,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        videos: deserializeStructParam<VideosStruct>(
          data['videos'],
          ParamType.DataStruct,
          true,
          structBuilder: VideosStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'PlDetailStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PlDetailStruct &&
        playlistId == other.playlistId &&
        title == other.title &&
        description == other.description &&
        listEquality.equals(videos, other.videos);
  }

  @override
  int get hashCode =>
      const ListEquality().hash([playlistId, title, description, videos]);
}

PlDetailStruct createPlDetailStruct({
  String? playlistId,
  String? title,
  String? description,
}) =>
    PlDetailStruct(
      playlistId: playlistId,
      title: title,
      description: description,
    );
