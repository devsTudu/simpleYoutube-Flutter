// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SnippetStruct extends BaseStruct {
  SnippetStruct({
    String? publishedAt,
    String? channelId,
    String? title,
    String? description,
    ThumbnailsStruct? thumbnails,
    String? channelTitle,
    String? liveBroadcastContent,
    String? publishTime,
  })  : _publishedAt = publishedAt,
        _channelId = channelId,
        _title = title,
        _description = description,
        _thumbnails = thumbnails,
        _channelTitle = channelTitle,
        _liveBroadcastContent = liveBroadcastContent,
        _publishTime = publishTime;

  // "publishedAt" field.
  String? _publishedAt;
  String get publishedAt => _publishedAt ?? '';
  set publishedAt(String? val) => _publishedAt = val;

  bool hasPublishedAt() => _publishedAt != null;

  // "channelId" field.
  String? _channelId;
  String get channelId => _channelId ?? '';
  set channelId(String? val) => _channelId = val;

  bool hasChannelId() => _channelId != null;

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

  // "thumbnails" field.
  ThumbnailsStruct? _thumbnails;
  ThumbnailsStruct get thumbnails => _thumbnails ?? ThumbnailsStruct();
  set thumbnails(ThumbnailsStruct? val) => _thumbnails = val;

  void updateThumbnails(Function(ThumbnailsStruct) updateFn) {
    updateFn(_thumbnails ??= ThumbnailsStruct());
  }

  bool hasThumbnails() => _thumbnails != null;

  // "channelTitle" field.
  String? _channelTitle;
  String get channelTitle => _channelTitle ?? '';
  set channelTitle(String? val) => _channelTitle = val;

  bool hasChannelTitle() => _channelTitle != null;

  // "liveBroadcastContent" field.
  String? _liveBroadcastContent;
  String get liveBroadcastContent => _liveBroadcastContent ?? '';
  set liveBroadcastContent(String? val) => _liveBroadcastContent = val;

  bool hasLiveBroadcastContent() => _liveBroadcastContent != null;

  // "publishTime" field.
  String? _publishTime;
  String get publishTime => _publishTime ?? '';
  set publishTime(String? val) => _publishTime = val;

  bool hasPublishTime() => _publishTime != null;

  static SnippetStruct fromMap(Map<String, dynamic> data) => SnippetStruct(
        publishedAt: data['publishedAt'] as String?,
        channelId: data['channelId'] as String?,
        title: data['title'] as String?,
        description: data['description'] as String?,
        thumbnails: data['thumbnails'] is ThumbnailsStruct
            ? data['thumbnails']
            : ThumbnailsStruct.maybeFromMap(data['thumbnails']),
        channelTitle: data['channelTitle'] as String?,
        liveBroadcastContent: data['liveBroadcastContent'] as String?,
        publishTime: data['publishTime'] as String?,
      );

  static SnippetStruct? maybeFromMap(dynamic data) =>
      data is Map ? SnippetStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'publishedAt': _publishedAt,
        'channelId': _channelId,
        'title': _title,
        'description': _description,
        'thumbnails': _thumbnails?.toMap(),
        'channelTitle': _channelTitle,
        'liveBroadcastContent': _liveBroadcastContent,
        'publishTime': _publishTime,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'publishedAt': serializeParam(
          _publishedAt,
          ParamType.String,
        ),
        'channelId': serializeParam(
          _channelId,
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
        'thumbnails': serializeParam(
          _thumbnails,
          ParamType.DataStruct,
        ),
        'channelTitle': serializeParam(
          _channelTitle,
          ParamType.String,
        ),
        'liveBroadcastContent': serializeParam(
          _liveBroadcastContent,
          ParamType.String,
        ),
        'publishTime': serializeParam(
          _publishTime,
          ParamType.String,
        ),
      }.withoutNulls;

  static SnippetStruct fromSerializableMap(Map<String, dynamic> data) =>
      SnippetStruct(
        publishedAt: deserializeParam(
          data['publishedAt'],
          ParamType.String,
          false,
        ),
        channelId: deserializeParam(
          data['channelId'],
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
        thumbnails: deserializeStructParam(
          data['thumbnails'],
          ParamType.DataStruct,
          false,
          structBuilder: ThumbnailsStruct.fromSerializableMap,
        ),
        channelTitle: deserializeParam(
          data['channelTitle'],
          ParamType.String,
          false,
        ),
        liveBroadcastContent: deserializeParam(
          data['liveBroadcastContent'],
          ParamType.String,
          false,
        ),
        publishTime: deserializeParam(
          data['publishTime'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'SnippetStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SnippetStruct &&
        publishedAt == other.publishedAt &&
        channelId == other.channelId &&
        title == other.title &&
        description == other.description &&
        thumbnails == other.thumbnails &&
        channelTitle == other.channelTitle &&
        liveBroadcastContent == other.liveBroadcastContent &&
        publishTime == other.publishTime;
  }

  @override
  int get hashCode => const ListEquality().hash([
        publishedAt,
        channelId,
        title,
        description,
        thumbnails,
        channelTitle,
        liveBroadcastContent,
        publishTime
      ]);
}

SnippetStruct createSnippetStruct({
  String? publishedAt,
  String? channelId,
  String? title,
  String? description,
  ThumbnailsStruct? thumbnails,
  String? channelTitle,
  String? liveBroadcastContent,
  String? publishTime,
}) =>
    SnippetStruct(
      publishedAt: publishedAt,
      channelId: channelId,
      title: title,
      description: description,
      thumbnails: thumbnails ?? ThumbnailsStruct(),
      channelTitle: channelTitle,
      liveBroadcastContent: liveBroadcastContent,
      publishTime: publishTime,
    );
