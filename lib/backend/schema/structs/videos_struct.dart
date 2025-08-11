// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VideosStruct extends BaseStruct {
  VideosStruct({
    String? videoId,
    String? title,
    String? description,
    String? channelName,
    String? channelId,
    ThumbnailStruct? thumbnail,
    String? dateUpload,
  })  : _videoId = videoId,
        _title = title,
        _description = description,
        _channelName = channelName,
        _channelId = channelId,
        _thumbnail = thumbnail,
        _dateUpload = dateUpload;

  // "video_id" field.
  String? _videoId;
  String get videoId => _videoId ?? '';
  set videoId(String? val) => _videoId = val;

  bool hasVideoId() => _videoId != null;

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

  // "channel_name" field.
  String? _channelName;
  String get channelName => _channelName ?? '';
  set channelName(String? val) => _channelName = val;

  bool hasChannelName() => _channelName != null;

  // "channel_id" field.
  String? _channelId;
  String get channelId => _channelId ?? '';
  set channelId(String? val) => _channelId = val;

  bool hasChannelId() => _channelId != null;

  // "thumbnail" field.
  ThumbnailStruct? _thumbnail;
  ThumbnailStruct get thumbnail => _thumbnail ?? ThumbnailStruct();
  set thumbnail(ThumbnailStruct? val) => _thumbnail = val;

  void updateThumbnail(Function(ThumbnailStruct) updateFn) {
    updateFn(_thumbnail ??= ThumbnailStruct());
  }

  bool hasThumbnail() => _thumbnail != null;

  // "date_upload" field.
  String? _dateUpload;
  String get dateUpload => _dateUpload ?? '';
  set dateUpload(String? val) => _dateUpload = val;

  bool hasDateUpload() => _dateUpload != null;

  static VideosStruct fromMap(Map<String, dynamic> data) => VideosStruct(
        videoId: data['video_id'] as String?,
        title: data['title'] as String?,
        description: data['description'] as String?,
        channelName: data['channel_name'] as String?,
        channelId: data['channel_id'] as String?,
        thumbnail: data['thumbnail'] is ThumbnailStruct
            ? data['thumbnail']
            : ThumbnailStruct.maybeFromMap(data['thumbnail']),
        dateUpload: data['date_upload'] as String?,
      );

  static VideosStruct? maybeFromMap(dynamic data) =>
      data is Map ? VideosStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'video_id': _videoId,
        'title': _title,
        'description': _description,
        'channel_name': _channelName,
        'channel_id': _channelId,
        'thumbnail': _thumbnail?.toMap(),
        'date_upload': _dateUpload,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'video_id': serializeParam(
          _videoId,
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
        'channel_name': serializeParam(
          _channelName,
          ParamType.String,
        ),
        'channel_id': serializeParam(
          _channelId,
          ParamType.String,
        ),
        'thumbnail': serializeParam(
          _thumbnail,
          ParamType.DataStruct,
        ),
        'date_upload': serializeParam(
          _dateUpload,
          ParamType.String,
        ),
      }.withoutNulls;

  static VideosStruct fromSerializableMap(Map<String, dynamic> data) =>
      VideosStruct(
        videoId: deserializeParam(
          data['video_id'],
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
        channelName: deserializeParam(
          data['channel_name'],
          ParamType.String,
          false,
        ),
        channelId: deserializeParam(
          data['channel_id'],
          ParamType.String,
          false,
        ),
        thumbnail: deserializeStructParam(
          data['thumbnail'],
          ParamType.DataStruct,
          false,
          structBuilder: ThumbnailStruct.fromSerializableMap,
        ),
        dateUpload: deserializeParam(
          data['date_upload'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'VideosStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is VideosStruct &&
        videoId == other.videoId &&
        title == other.title &&
        description == other.description &&
        channelName == other.channelName &&
        channelId == other.channelId &&
        thumbnail == other.thumbnail &&
        dateUpload == other.dateUpload;
  }

  @override
  int get hashCode => const ListEquality().hash([
        videoId,
        title,
        description,
        channelName,
        channelId,
        thumbnail,
        dateUpload
      ]);
}

VideosStruct createVideosStruct({
  String? videoId,
  String? title,
  String? description,
  String? channelName,
  String? channelId,
  ThumbnailStruct? thumbnail,
  String? dateUpload,
}) =>
    VideosStruct(
      videoId: videoId,
      title: title,
      description: description,
      channelName: channelName,
      channelId: channelId,
      thumbnail: thumbnail ?? ThumbnailStruct(),
      dateUpload: dateUpload,
    );
